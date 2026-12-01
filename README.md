<h1 align="center">ParauPistes</h1>

<p align="center">
  <a href="https://addons.mozilla.org/firefox/addon/paraupistes/"><img src="https://img.shields.io/badge/Firefox_Add--ons-available-FF7139?logo=firefoxbrowser&logoColor=white" alt="Firefox Add-ons"></a>
  <a href="https://chromewebstore.google.com/detail/paraupistes/iepoodellomjlbmagbglfccjlajiaenn"><img src="https://img.shields.io/badge/Chrome_Web_Store-available-4285F4?logo=googlechrome&logoColor=white" alt="Chrome Web Store"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/Seifer23/paraupistes" alt="License"></a>
</p>

<p align="center"> Extensió per a Firefox i Chrome que afegeix pistes dinàmiques al <a href="https://vilaweb.cat/paraulogic/">Paraulògic</a> de VilaWeb. </p>
<p align="center"> <img src="icons/icon-128.png" alt="ParauPistes" width="96"> </p>

Amb ParauPistes, les pistes del Paraulògic s'actualitzen soles a mesura que trobes paraules. D'un cop d'ull veus què has descobert i què et falta, sense haver de comptar res a mà. ✨

També fa el seguiment de prefixos, sufixos, tutis, palíndroms, mots quadrats i combinacions, i ho recalcula tot automàticament cada vegada que encertes una paraula nova. Així pots concentrar-te a jugar mentre l'extensió porta el compte per tu.

<p align="center"> <img src="images/Preview.png" alt="Captura de pantalla de la matriu en acció"> </p>

## Instal·lació

<p align="center">
  <a href="https://addons.mozilla.org/firefox/addon/paraupistes/"><img src="images/get-firefox.svg" alt="Get the add-on for Firefox" height="40"></a>
  <a href="https://chromewebstore.google.com/detail/paraupistes/iepoodellomjlbmagbglfccjlajiaenn"><img src="images/get-chrome.svg" alt="Available in the Chrome Web Store" height="40"></a>
</p>

## Com funciona

L'extensió reemplaça tot el contingut del quadre de pistes (la matriu, els prefixos i sufixos, els tutis, els palíndroms, els mots quadrats i les combinacions) per una versió dinàmica que es recalcula cada vegada que trobes una paraula.

## Desenvolupament

Cal `bash` i `zip`. Cada navegador té el seu `manifest.json` a la seva carpeta (`firefox/`, `chrome/`, `edge/`), i `build.sh` hi afegeix el codi comú (`content.js`, `page.js`, `icons/`).

1. Clona el repositori i construeix l'extensió:
   ```bash
   git clone https://github.com/Seifer23/paraupistes.git
   cd paraupistes
   ./build.sh --keep
   ```
   Això crea els zips per pujar a les botigues (`dist/paraupistes-<navegador>-<versió>.zip`) i deixa les carpetes sense comprimir a `dist/`. Per construir només un navegador: `./build.sh --keep chrome`.
2. Carrega la carpeta del teu navegador:

### Firefox

1. Vés a `about:debugging#/runtime/this-firefox`.
2. Clica **Carrega un complement temporal** i selecciona `dist/firefox/manifest.json`.

L'extensió queda activa fins que tanquis Firefox.

### Chrome

1. Vés a `chrome://extensions`.
2. Activa el **Mode per a desenvolupadors** (a dalt a la dreta).
3. Clica **Carrega una extensió sense empaquetar** i selecciona la carpeta `dist/chrome/`.

### Edge

1. Vés a `edge://extensions`.
2. Activa el **Mode de desenvolupador** (a baix a l'esquerra).
3. Clica **Carrega la descompresa** i selecciona la carpeta `dist/edge/`.

Després de cada canvi, torna a executar `./build.sh --keep` i recarrega l'extensió.

## Problemes i suggeriments

Obre una [issue](https://github.com/Seifer23/paraupistes/issues) al repositori.

## Llicència

[MPL-2.0](LICENSE)
