<div align="center">

<br/>

<a href="https://mozole.studio">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="documentation/assets/mozole-studio-paper.svg">
    <source media="(prefers-color-scheme: light)" srcset="documentation/assets/mozole-studio-ink.svg">
    <img alt="Mozole Studio" src="documentation/assets/mozole-studio-ink.svg" height="28">
  </picture>
</a>

<h1>Mozole Grotesk</h1>

<p>
  Variable neo-grotesk typeface<br/>
  Designed in Istanbul by Fatih Alper Karaduman and <a href="https://mozole.studio">Mozole Studio</a>
</p>

<p>
  <a href="documentation/specimen.html">Interactive specimen</a>
  &nbsp;&middot;&nbsp;
  <a href="#specimen-plates">Specimen plates</a>
  &nbsp;&middot;&nbsp;
  <a href="#opentype-features">OpenType</a>
  &nbsp;&middot;&nbsp;
  <a href="#web-usage">Web usage</a>
  &nbsp;&middot;&nbsp;
  <a href="#changelog">Changelog</a>
  &nbsp;&middot;&nbsp;
  <a href="OFL.txt">SIL OFL 1.1</a>
</p>

<br/>

<img src="documentation/images/01-cover.png" alt="Mozole Grotesk cover specimen" width="100%"/>

</div>

<br/>

<table>
  <tr>
    <td align="center" width="20%"><strong>Variable pair</strong><br/><code>wght</code> Upright &amp; Italic</td>
    <td align="center" width="20%"><strong>16 styles</strong><br/><code>200 to 900, 0° &amp; -12°</code></td>
    <td align="center" width="20%"><strong>528 glyphs</strong><br/>Latin Core + Ext-A</td>
    <td align="center" width="20%"><strong>24 currencies</strong><br/><code>₺ € £ $ ¥ ₽ ₼ ₿</code></td>
    <td align="center" width="20%"><strong>Open source</strong><br/>SIL OFL 1.1</td>
  </tr>
</table>

<br/>

Mozole Grotesk is a variable neo-grotesk typeface drawn in Istanbul for user interfaces, print layouts, and display headlines. Built from eight UFO v3 masters (`200 / 400 / 580 / 900` across upright `0°` and optically adjusted oblique italic `-12°`), it pairs clean grotesk proportions with native Turkish and pan-European diacritics.

Open the horizontal interactive specimen in any browser: [documentation/specimen.html](documentation/specimen.html)

## Specimen plates

<p>
  <img src="documentation/images/02-axes.png" alt="Mozole Grotesk upright and italic weight progression" width="100%"/>
</p>

<p>
  <img src="documentation/images/03-diacritics-wall.png" alt="Mozole Grotesk pan-European and Istanbul diacritics wall" width="100%"/>
</p>

<table>
  <tr>
    <td width="50%">
      <img src="documentation/images/04-poster-akustik.png" alt="Exhibition poster set in Mozole Grotesk" width="100%"/>
    </td>
    <td width="50%">
      <img src="documentation/images/05-opentype.png" alt="Mozole Grotesk OpenType features" width="100%"/>
    </td>
  </tr>
</table>

<p>
  <img src="documentation/images/06-character-set.png" alt="Mozole Grotesk character set" width="100%"/>
</p>

<p>
  <img src="documentation/images/07-signature.png" alt="Mozole and Fatih Alper Karaduman signature plate" width="100%"/>
</p>

## OpenType features

| Tag | Feature | Details |
| :--- | :--- | :--- |
| `wght` | Weight axis | Continuous `200` (ExtraLight) to `900` (Black), default `400`, across paired Upright and Italic variable fonts |
| `ital` | Upright and Italic pair | Optically corrected `-12°` oblique italic with identical advance widths to upright masters |
| `ss01` | Spurless alternates | Spurless forms for `l, m, n, r, eng, lslash, longs` and their accented variants |
| `ss02` | Alternate ampersand | Closed double-loop `&` |
| `tnum` / `pnum` | Tabular and proportional figures | Uniform fixed-width numerals (`684` units across all weights and styles) for financial tables, ledgers, and indices |
| `liga` | Standard ligatures | `ff`, `fi`, `fl`, `ffi`, `ffl` with optical `GDEF` caret positions |
| `ccmp` / `mark` / `kern` | Marks and kerning | Stacked combining diacritics and variable class kerning across all weights |

### Language coverage and metrics

| Specification | Detail |
| :--- | :--- |
| Languages | Turkish (`tr_Latn`), Romanian (`Ș/ș/Ț/ț/Ă/Â/Î`), Polish, Czech, Slovak, Hungarian, German (`ẞ/ß`), French, Danish, Norwegian, Icelandic, Faroese, Latvian, Lithuanian, Estonian, Maltese, Croatian, Azerbaijani |
| Vertical metrics | `1000` UPM, `capHeight 708`, `xHeight 512 to 520`, `ascender 744`, `descender -212`, line box `950 / -250 / 0` |
| Formats | Paired Variable TTF and WOFF2 (`MozoleGrotesk[wght]` and `MozoleGrotesk-Italic[wght]`), plus 16 static TTF and 16 static WOFF2 files |

## Web usage

```css
@font-face {
  font-family: "Mozole Grotesk";
  src: url("fonts/webfonts/MozoleGrotesk[wght].woff2") format("woff2");
  font-weight: 200 900;
  font-style: normal;
  font-display: swap;
}

@font-face {
  font-family: "Mozole Grotesk";
  src: url("fonts/webfonts/MozoleGrotesk-Italic[wght].woff2") format("woff2");
  font-weight: 200 900;
  font-style: italic;
  font-display: swap;
}

body {
  font-family: "Mozole Grotesk", sans-serif;
}

.tabular { font-variant-numeric: tabular-nums; }
.spurless { font-feature-settings: "ss01" 1; }
.alt-amp { font-feature-settings: "ss02" 1; }
```

## Repository and build

```text
MozoleGrotesk/
├── fonts/
│   ├── variable/          # MozoleGrotesk[wght].ttf & MozoleGrotesk-Italic[wght].ttf
│   ├── ttf/               # 16 static TTF styles (ExtraLight to Black, Upright and Italic)
│   └── webfonts/          # Variable and static WOFF2 webfonts
├── sources/
│   ├── build.sh           # Single-command reproducible build script
│   ├── config.yaml        # gftools builder configuration
│   ├── postprocess.py     # meta, WWS, STAT, overlap flags, and WOFF2 finalization
│   ├── MozoleGrotesk.designspace
│   ├── MozoleGrotesk-Italic.designspace
│   └── MozoleGrotesk-*.ufo (8 UFO v3 masters)
├── documentation/
│   ├── specimen.html      # Horizontal interactive slide specimen
│   ├── images/            # 7 high-resolution specimen plates (1800×1125 PNG)
│   ├── images-license.txt # CC BY-SA 4.0 license for specimen images
│   ├── assets/            # Mozole Studio vector lockups and signature SVG
│   └── article/           # Google Fonts catalog article and 1600×1000 JPG plates
├── AUTHORS.txt
├── CONTRIBUTORS.txt
├── OFL.txt
└── requirements.txt
```

<details>
<summary>Build from source and run checks</summary>

<br/>

Requires Python 3.12+ with the packages in `requirements.txt`, plus the standalone [Fontspector](https://github.com/fonttools/fontspector) binary for Google Fonts QA:

```bash
# Install Python build dependencies
pip install -r requirements.txt

# Validate UFO v3 masters
ufolint sources/*.ufo

# Build variable TTFs, 16 static TTFs, and WOFF2 webfonts
bash sources/build.sh

# Run Google Fonts quality checks with Fontspector
fontspector --profile googlefonts fonts/variable/*.ttf
fontspector --profile googlefonts -x googlefonts/repo/dirname_matches_nameid_1 fonts/ttf/*.ttf
```

</details>

## Changelog

### v1.0.0 (2026-12-30)
- Initial release of Mozole Grotesk built from 8 UFO v3 masters (`200 / 400 / 580 / 900`, upright and `-12°` oblique italic) with 528 glyphs per master.
- Paired Upright (`MozoleGrotesk[wght]`) and Italic (`MozoleGrotesk-Italic[wght]`) variable fonts spanning `wght` 200 to 900, 16 static TTF styles, and 18 WOFF2 webfonts.
- Turkish and pan-European Extended Latin coverage, 24 currency symbols, fixed `684`-unit tabular figures (`tnum`/`pnum`), spurless alternates (`ss01`), alternate ampersand (`ss02`), standard ligatures (`liga`), and variable class kerning.
- Reproducible single-command build script (`sources/build.sh`) verified with `ufolint`, `ots-sanitize`, and Fontspector (`--profile googlefonts`).

<br/>

<div align="center">

<a href="https://mozole.studio">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="documentation/assets/mozole-studio-paper.svg">
    <source media="(prefers-color-scheme: light)" srcset="documentation/assets/mozole-studio-ink.svg">
    <img alt="Mozole Studio" src="documentation/assets/mozole-studio-ink.svg" height="22">
  </picture>
</a>

<br/><br/>

<sub>
  Copyright 2026 The Mozole Grotesk Project Authors &middot;
  <a href="https://mozole.studio">Mozole Studio</a> and Fatih Alper Karaduman &middot;
  Licensed under <a href="OFL.txt">SIL Open Font License 1.1</a>
</sub>

</div>
