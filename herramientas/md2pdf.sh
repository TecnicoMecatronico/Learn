#!/usr/bin/env bash
# Convierte un manual en Markdown a PDF (A4) con pandoc y Chromium.
# Uso: herramientas/md2pdf.sh manual-mitcad/README.md manual-mitcad/manual-mitcad.pdf
set -euo pipefail
src="$(realpath "$1")"; out="$(realpath -m "$2")"; here="$(cd "$(dirname "$0")" && pwd)"
dir="$(dirname "$src")"; html="$dir/.manual-tmp.html"
title="$(grep -m1 '^# ' "$src" | sed 's/^# //')"
pandoc "$src" -f gfm -t html5 -s --metadata title="$title" --metadata lang=es \
  -c "$here/manual.css" -o "$html"
# pandoc repite el título como cabecera: se quita para no duplicarlo
sed -i '/<header id="title-block-header">/,/<\/header>/d' "$html"
node -e '
const { chromium } = require("playwright");
(async () => {
  const b = await chromium.launch();
  const p = await b.newPage();
  await p.goto("file://" + process.argv[1], { waitUntil: "load" });
  await p.pdf({ path: process.argv[2], format: "A4", printBackground: true,
    displayHeaderFooter: true, headerTemplate: "<span></span>",
    footerTemplate: "<div style=\"font-size:8px;width:100%;text-align:center;color:#666\"><span class=\"pageNumber\"></span> / <span class=\"totalPages\"></span></div>",
    margin: { top: "18mm", bottom: "18mm", left: "16mm", right: "16mm" } });
  await b.close();
})();' "$html" "$out"
rm -f "$html"
echo "PDF creado: $out"
