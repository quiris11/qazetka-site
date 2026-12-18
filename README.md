# qazetka-site

Strona domowa wtyczki Qazetka (GitHub Pages pod adresem z pliku `CNAME`).

- `index.html` (EN), `pl/index.html` (PL), `style.css`, `img/` (zrzuty z repozytorium wtyczki, `store/screenshots/`).
- `fonts/` – czcionki Source Serif 4 i Playfair Display (licencja SIL OFL 1.1, teksty licencji obok),
  te same pliki co w paczce wtyczki (`extension/vendor/fonts/`); strona nie pobiera czcionek od Google.
- `privacy.html`, `pl/privacy.html` – robione przez `./privacy.sh [katalog repozytorium Qazetki]`
  z `PRIVACY.md` i `PRIVACY.pl.md` (główna wersja polityki jest w repozytorium wtyczki; po każdej
  jej zmianie uruchomić skrypt jeszcze raz). Potrzebny pandoc.
- Po publikacji w sklepach: w obu `index.html` wpisać adresy w przyciskach i usunąć `class="soon"`.
- `googlec3d5c12a4cec75ca.html` – potwierdzenie własności qazetka.blaut.biz w Google Search Console
  (potrzebne do „Oficjalnego URL” w Chrome Web Store). Nie usuwać.
