#!/bin/sh
# Robi privacy.html i pl/privacy.html z PRIVACY.md i PRIVACY.pl.md z repozytorium wtyczki
# (to one są główną wersją polityki). Użycie: ./privacy.sh [katalog repozytorium Qazetki]
# Potrzebny pandoc.
set -e
cd "$(dirname "$0")"
SRC=${1:-../Qazetka}

page() { # page <plik.md> <wynik.html> <lang> <css> <strona główna> <tytuł>
  body=$(sed -e 's/(PRIVACY\.pl\.md)/(pl\/privacy.html)/g' -e 's/(PRIVACY\.md)/(..\/privacy.html)/g' "$1" | pandoc -f gfm -t html)
  cat > "$2" <<EOF
<!DOCTYPE html>
<html lang="$3">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$6</title>
<link rel="icon" href="$4img/favicon-32.png" sizes="32x32" type="image/png">
<link rel="icon" href="$4img/icon-192.png" sizes="192x192" type="image/png">
<link rel="apple-touch-icon" href="$4img/apple-touch-icon.png" sizes="180x180">
<link rel="stylesheet" href="$4style.css">
</head>
<body>
<div class="wrap">
<header class="top"><a class="logo" href="$5">Qazetka</a></header>
<main class="doc">
$body
</main>
<footer><a href="$5">Qazetka</a></footer>
</div>
</body>
</html>
EOF
}
page "$SRC/PRIVACY.md" privacy.html en "" "./" "Qazetka – Privacy Policy"
page "$SRC/PRIVACY.pl.md" pl/privacy.html pl "../" "./" "Qazetka – polityka prywatności"
echo privacy.html pl/privacy.html
