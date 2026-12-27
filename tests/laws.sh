#!/usr/bin/env bash
# The laws of the readings: laws.sh [REV]. Give REV when a change must leave the
# CV as it was: the last law compares the paper with the paper of REV.
# Needs typst, poppler and perl, and typst-design where typst finds local packages.
set -euo pipefail
cd "$(dirname "$0")/.."
out=$(mktemp -d); trap 'rm -rf "$out"' EXIT
export SOURCE_DATE_EPOCH=0
html=(typst compile --root . --features html --format html)

echo "1. Every section compiles under every kit, in full and in brief, and select and brief keep their laws."
for kit in resume paper; do typst compile --root . --features html --input kit=$kit tests/both.typ "$out/$kit.pdf" 2>/dev/null; done
"${html[@]}" --input kit=page tests/both.typ "$out/both.html" 2>/dev/null

echo "2. A name that does not exist stops the compile."
for name in eka nobody; do
  echo "#import \"/tests/both.typ\": *; #only(sections.work_experience, \"$name\")(kits.page)"
done > "$out/names"
sed -n 1p "$out/names" | "${html[@]}" --input kit=page - "$out/name.html" 2>/dev/null
{ sed -n 2p "$out/names" | "${html[@]}" --input kit=page - "$out/name.html" 2>&1 || true; } | grep -q 'does not contain key "nobody"'

echo "3. The page's words are the brief reading's words, and both kits read the same words."
words() { perl -CSD -0777 -pe 's/[\x{2060}\x{ad},]//g; $_ = join "\n", split " ", lc'; echo; }
text() { perl -CSD -0777 -pe 's/<head>.*?<\/head>|<script.*?<\/script>//gs; s/<\/?(a|b|em|i|span|strong)\b[^>]*>//g; s/<[^>]*>/ /g; s/&lt;/</g; s/&gt;/>/g; s/&amp;/&/g'; }
pdftotext -raw "$out/paper.pdf" - | words > "$out/paper.words"
text < "$out/both.html" | words > "$out/both.words"
diff "$out/paper.words" "$out/both.words"
"${html[@]}" --input photo=photo.jpg --input favicons=favicons page.typ "$out/page.html" 2>/dev/null
perl -0777 -ne 'print "$& \@\@ " while /<(article|p|dl)\b.*?<\/\1>/gs' "$out/page.html" | text | words > "$out/shown.words"
perl -CSD -0777 -e '
  my ($paper, $shown) = map { s/\s+/ /g; $_ } <>;
  $paper =~ s/.*?(?=\@\@brief)//;
  for (split / ?\@\@ ?/, $shown) { index($paper, $_) >= 0 or die "not in the brief reading: $_\n"; $n += split " " }
  print "   the page shows $n words\n"' "$out/paper.words" "$out/shown.words"

echo "4. The page is text with headings and links, and needs no script to read and no other host."
perl -0777 -ne 's/<script.*?<\/script>/$& =~ m{https?:} ? die "the script names a host\n" : ""/gse; printf "   headings: %d, links: %d, pictures: %d\n", scalar(() = /<h[1-6]/g), scalar(() = /<a href="[^"]+"/g), scalar(() = /<img/g); exit(/<h1>/ && !/<svg|<canvas|<(link|img)[^>]*"https?:/ ? 0 : 1)' "$out/page.html"

echo "5. No color is written by hand in the page's files."
if grep -nE '#[0-9a-fA-F]{3,8}\b|(rgb|hsl|oklch|oklab|luma|hwb|lch|lab)a?\([^)]*[0-9]' page.typ src/design/page.typ src/design/page.css src/design/birds.js; then exit 1; fi

echo "6. The phone number stays on paper."
phone=$(sed -n 's/^#let phone = "\(.*\)"/\1/p' src/person.typ); [ -n "$phone" ]
digits() { tr -dc 0-9; }
if digits < "$out/page.html" | grep "$(echo "$phone" | digits | tail -c 7)" > /dev/null; then exit 1; fi

if [ $# = 1 ]; then
  echo "7. The paper is the paper of $1: the same text, the same pictures."
  mkdir "$out/old"; git archive "$1" | tar x -C "$out/old"
  for at in "$out/old" .; do
    typst compile "$at/cv.typ" "$out/cv.pdf"
    { pdftotext -layout "$out/cv.pdf" -; pdftoppm -r 100 -png "$out/cv.pdf"; } | sha256sum
  done | uniq | wc -l | grep -qx 1
fi
echo "All hold."
