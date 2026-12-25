#!/usr/bin/env bash
# Prepara Ubuntu (inclusive no WSL2 com systemd) para a stack Rust + React do kit.
# Pode ser rodado mais de uma vez: pula o que já está instalado.
#
# Uso: ./setup-machine.sh rust     # Rust e sqlx-cli, na sua pasta de usuário (sem sudo)
#      ./setup-machine.sh docker   # Docker Engine e Compose (pede a senha do sudo)
#      ./setup-machine.sh check    # mostra o que está pronto

set -euo pipefail

SQLX_VERSION="0.9.1"
DOCKER_KEY_FINGERPRINT="9DC858229FC7DD38854AE2D88D81803C0EBFCD88"
export PATH="$HOME/.cargo/bin:$PATH"

fail() { echo "ERRO: $1" >&2; exit 1; }
has() { command -v "$1" >/dev/null 2>&1; }

setup_rust() {
    has cc || fail "falta um compilador C. Rode: sudo apt install build-essential"
    if ! has rustup; then
        local target tmp
        target="$(uname -m)-unknown-linux-gnu"
        tmp="$(mktemp -d)"
        # shellcheck disable=SC2064
        trap "rm -rf '$tmp'" EXIT
        curl -fsSL -o "$tmp/rustup-init" "https://static.rust-lang.org/rustup/dist/$target/rustup-init"
        curl -fsSL -o "$tmp/sum" "https://static.rust-lang.org/rustup/dist/$target/rustup-init.sha256"
        echo "$(cut -d' ' -f1 "$tmp/sum")  $tmp/rustup-init" | sha256sum -c -
        chmod +x "$tmp/rustup-init"
        "$tmp/rustup-init" -y --default-toolchain stable --profile default
    fi
    rustup component add clippy rustfmt rust-analyzer
    if [[ "$(sqlx --version 2>/dev/null || true)" != *"$SQLX_VERSION"* ]]; then
        cargo install sqlx-cli --version "$SQLX_VERSION" --locked --no-default-features --features rustls,postgres
    fi
    echo "Rust pronto. Abra um novo terminal para atualizar o PATH."
}

setup_docker() {
    [[ $EUID -ne 0 ]] || fail "rode sem sudo; o script pede a senha quando precisa."
    # shellcheck disable=SC1091
    . /etc/os-release
    [[ "$ID" == ubuntu ]] || fail "esta parte só cobre Ubuntu (encontrado: $ID)."
    [[ "$(ps -p 1 -o comm=)" == systemd ]] || fail "systemd inativo. No WSL, ative-o em /etc/wsl.conf e rode 'wsl --shutdown' no Windows."

    if ! has docker; then
        local key
        key="$(mktemp)"
        curl -fsSL -o "$key" https://download.docker.com/linux/ubuntu/gpg
        if has gpg; then
            gpg --show-keys --with-colons "$key" 2>/dev/null | grep -q "^fpr:.*:$DOCKER_KEY_FINGERPRINT:" || fail "a chave do repositório do Docker não confere."
        fi
        sudo install -d -m 0755 /etc/apt/keyrings
        sudo install -m 0644 "$key" /etc/apt/keyrings/docker.asc
        rm -f "$key"
        echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $VERSION_CODENAME stable" \
            | sudo tee /etc/apt/sources.list.d/docker.list >/dev/null
        sudo apt-get update
        sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
    fi
    sudo systemctl enable --now docker
    # Quem está no grupo docker tem, na prática, poder de root nesta máquina.
    sudo usermod -aG docker "$USER"
    sudo docker run --rm hello-world >/dev/null
    echo "Docker pronto. Para usar sem sudo, abra uma nova sessão (no WSL: 'wsl --shutdown' no Windows)."
}

check() {
    local missing=0 name
    show() {
        name="$1"; shift
        local out
        if out="$("$@" 2>&1 | head -1)"; then echo "  ok     $name: $out"; else echo "  falta  $name"; missing=1; fi
    }
    show rust rustc --version
    show cargo cargo --version
    show clippy cargo clippy --version
    show sqlx-cli sqlx --version
    show docker docker --version
    show compose docker compose version
    show "acesso ao docker" docker info --format '{{.ServerVersion}}'
    show node node --version
    show npm npm --version
    return "$missing"
}

case "${1:-}" in
    rust) setup_rust ;;
    docker) setup_docker ;;
    check) check ;;
    *) fail "uso: ./setup-machine.sh rust|docker|check" ;;
esac
