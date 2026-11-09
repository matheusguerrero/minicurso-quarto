#!/bin/zsh
# Gera participantes/minicurso-quarto.zip: a pasta dos participantes,
# mais os slides e a apostila em material/. Rode depois de renderizar
# slides.qmd e apostila.qmd.
set -euo pipefail
cd "$(dirname "$0")"

tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT

ditto participantes/minicurso-quarto "$tmp/minicurso-quarto"
mkdir -p "$tmp/minicurso-quarto/material"
cp slides.html apostila.pdf "$tmp/minicurso-quarto/material/"

# sem arquivos do macOS nem saídas renderizadas dos checkpoints
find "$tmp/minicurso-quarto" \( -name ".DS_Store" -o -name "*.html" -path "*/checkpoints/*" \
  -o -name "*.pdf" -path "*/checkpoints/*" -o -name "*_files" -path "*/checkpoints/*" \
  -o -name ".Rhistory" -o -name ".Rproj.user" \) -prune -exec rm -rf -- {} +

saida="$PWD/participantes/minicurso-quarto.zip"
rm -f "$saida"
(cd "$tmp" && zip -rqX "$saida" minicurso-quarto)
echo "Criado: participantes/minicurso-quarto.zip"
unzip -l participantes/minicurso-quarto.zip
