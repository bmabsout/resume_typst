#!/usr/bin/env bash
# The laws of the two readings: laws.sh [REV], where REV is the paper to compare with.
# Needs typst, poppler and perl, and typst-design where typst finds local packages.
set -euo pipefail
cd "$(dirname "$0")/.."
out=$(mktemp -d); trap 'rm -rf "$out"' EXIT
export SOURCE_DATE_EPOCH=0
before=${1:-origin/main}
html=(typst compile --root . --features html --format html)

echo "1. Every section compiles under both kits, and the kits have the same names."
typst compile --root . --features html --input kit=paper tests/both.typ "$out/paper.pdf" 2>/dev/null
"${html[@]}" --input kit=page tests/both.typ "$out/both.html" 2>/dev/null

echo "2. The paper is the paper of $before: the same text, the same pictures."
mkdir "$out/old"; git archive "$before" | tar x -C "$out/old"
for at in "$out/old" .; do
  typst compile "$at/cv.typ" "$out/cv.pdf"
  { pdftotext -layout "$out/cv.pdf" -; pdftoppm -r 100 -png "$out/cv.pdf"; } | sha256sum
done | uniq | wc -l | grep -qx 1

echo "3. Both readings say the same words in the same order."
words() { perl -CSD -0777 -pe 's/[\x{2060}\x{ad},]//g; $_ = join "\n", split " ", lc'; echo; }
text() { perl -CSD -0777 -pe 's/<head>.*?<\/head>|<script.*?<\/script>//gs; s/<\/?(a|b|em|i|span|strong)\b[^>]*>//g; s/<[^>]*>/ /g; s/&lt;/</g; s/&gt;/>/g; s/&amp;/&/g'; }
pdftotext -raw "$out/paper.pdf" - | words > "$out/paper.words"
text < "$out/both.html" | words > "$out/page.words"
diff "$out/paper.words" "$out/page.words"
echo "   $(grep -vc '^@@' "$out/page.words") words in $(grep -c '^@@' "$out/page.words") sections"

echo "4. The page is text with headings and links, and needs no script to read."
"${html[@]}" page.typ "$out/page.html" 2>/dev/null
perl -0777 -ne 's/<script.*?<\/script>//gs; printf "   headings: %d, links: %d, pictures: %d\n", scalar(() = /<h[1-6]/g), scalar(() = /<a href="[^"]+"/g), scalar(() = /<img/g); exit(/<h1>/ && !/<svg|<canvas/ ? 0 : 1)' "$out/page.html"

echo "5. No color is written by hand in the page's files."
if grep -nE '#[0-9a-fA-F]{3,8}\b|(rgb|hsl|oklch|oklab|luma|hwb|lch|lab)a?\([^)]*[0-9]' page.typ src/design/page.typ src/design/page.css src/design/boids.js; then exit 1; fi

echo "6. The phone number stays on paper."
phone=$(perl -ne 'print $1 if /icon: "phone", text: "([^"]+)"/' cv.typ); [ -n "$phone" ]
digits() { tr -dc 0-9; }
if digits < "$out/page.html" | grep "$(echo "$phone" | digits | tail -c 7)" > /dev/null; then exit 1; fi
echo "All hold."
