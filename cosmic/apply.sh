#!/usr/bin/env bash
# Aplica o tema Orbita no desktop COSMIC.
# Atenção: a importação troca o tema escuro inteiro, inclusive fontes e ícones,
# que voltam ao padrão do COSMIC (Open Sans, Noto Sans Mono, ícones Cosmic).
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
THEME="$DIR/orbita-theme.ron"

if ! command -v cosmic-settings >/dev/null; then
    echo "cosmic-settings não encontrado. Instale o COSMIC primeiro." >&2
    exit 1
fi

if cosmic-settings appearance import "$THEME"; then
    echo "Tema Orbita aplicado."
else
    echo "Esta versão do cosmic-settings não importa pela linha de comando." >&2
    echo "Importe pela interface: Configurações > Desktop > Aparência > Importar" >&2
    echo "e escolha: $THEME" >&2
    exit 1
fi

echo
echo "Terminal: no COSMIC Terminal, abra Exibir > Esquemas de cores..., clique em Importar"
echo "e escolha: $DIR/orbita-term.ron"
