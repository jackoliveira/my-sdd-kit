#!/usr/bin/env bash
# Copia o kit SDD para um projeto existente. Nunca sobrescreve nem apaga arquivos.
#
# Uso: ./install.sh /caminho/do/projeto

set -euo pipefail

fail() { echo "ERRO: $1" >&2; exit 1; }

[[ $# -eq 1 && "$1" != -* ]] || fail "uso: ./install.sh /caminho/do/projeto"
KIT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
[[ -d "$1" ]] || fail "pasta não encontrada: $1"
TARGET="$(cd "$1" && pwd -P)"
[[ "$TARGET" != "$KIT" ]] || fail "o destino é o próprio kit."
ROOT="$(git -C "$TARGET" rev-parse --show-toplevel 2>/dev/null)" || fail "$TARGET não é um repositório git. Rode 'git init' nele primeiro."
[[ "$(cd "$ROOT" && pwd -P)" == "$TARGET" ]] || fail "aponte para a raiz do repositório: $ROOT"

COPIED=0
SAME=0
KEPT=()

# install_file <origem no kit> <destino no projeto>
install_file() {
    local src="$KIT/$1" dest="$TARGET/$2"
    if [[ -e "$dest" || -L "$dest" ]]; then
        if cmp -s "$src" "$dest"; then SAME=$((SAME + 1)); else KEPT+=("$2"); fi
        return
    fi
    mkdir -p "$(dirname "$dest")"
    cp -p "$src" "$dest"
    COPIED=$((COPIED + 1))
}

while IFS= read -r -d '' file; do
    rel="${file#"$KIT"/}"
    install_file "$rel" "$rel"
done < <(find "$KIT/.claude" "$KIT/.specify" "$KIT/specs/.gitkeep" -type f \
    ! -name 'settings.local.json' ! -name 'local-dev.md' ! -name 'architecture.md' -print0)

install_file .gitattributes .gitattributes
install_file .specify/templates/agent-file-template.md CLAUDE.md
# A licença MIT pede que os avisos acompanhem as cópias.
install_file LICENSE .specify/LICENSE
install_file NOTICE.md .specify/NOTICE.md

echo "Copiados: $COPIED | já iguais: $SAME | mantidos sem alteração: ${#KEPT[@]}"

if [[ ${#KEPT[@]} -gt 0 ]]; then
    echo
    echo "Estes arquivos já existiam e são diferentes dos do kit. Nada foi alterado neles:"
    for rel in "${KEPT[@]}"; do
        echo "  - $rel"
        case "$rel" in
            .claude/settings.json) echo "      Junte à mão a chave enabledPlugins de $KIT/$rel" ;;
            .gitattributes) echo "      Acrescente: .specify/scripts/bash/*.sh text eol=lf" ;;
            CLAUDE.md) echo "      Opcional: junte o que quiser de $KIT/.specify/templates/agent-file-template.md" ;;
        esac
    done
fi

echo
echo "Próximo passo: abra o Claude Code em $TARGET e rode /sdd-constitution"
