# ADD Fig app icon

The ADD brand mark for ADD Fig, made by ADD Individual Solutions Ltd: the letters "ADD" in white
over a gold bar, on a rounded navy tile, in the ADD brand colours (navy `#0504AA`, gold `#E8A731`
fading to `#C48A18`), with the app's own label, **FIG**, in gold capitals under the bar so the ADD
apps can be told apart in ADD Launcher. Every ADD app uses the same mark with its own label. It
replaces FigCraft's chameleon icon, which is not part of this fork.

The letters ("ADD" and the label) are outlines of glyphs from **Fraunces** ExtraBold (800),
converted to paths so no font is embedded or needed at runtime. Fraunces is Copyright 2020 The
Fraunces Project Authors (github.com/undercasetype/Fraunces) and licensed under the SIL Open Font
License 1.1, which allows its glyphs to be used in artwork such as logos and icons. The icon itself
is covered by the repository's MIT OR Apache-2.0 license; the ADD name and mark are ADD Individual
Solutions Ltd's.

## Label

The label is drawn from Fraunces ExtraBold outlines (overlaps removed with fontTools), cap height
46 units, letter spacing 0.14 em, baseline at y = 374, fill `#E8A731`, centred on the glyphs'
advance widths (a label whose advance width is over 300 units is scaled down to 300; FIG is not).
The mark ("ADD" and the bar) is moved up 44 units so the whole group stays centred on the tile. At
16–24 px a label is unreadable, so those sizes use the plain mark. The 128 px render is
pixel-identical to ADD Launcher's copy (`crates/core/assets/app-icons/add-fig.png` in
DanielPierre2023/craft-launcher).

## Files

- `add-fig.svg`: the master SVG with the FIG label (512 grid, corner radius 110), also the hicolor
  scalable icon.
- `add-fig-small.svg`: the plain ADD mark without a label, rendered for 16 px.
- `add-fig-<size>.png` (16–1024): renders on Apple's icon grid (tile body 824 of 1024 px), used as
  the window, Dock and in-app icons.
- `hicolor/<size>/apps/com.addindividualsolutions.add-fig.png`: Linux theme icons, 16–512 px, full
  tile.
- `add-fig.ico`: the Windows icon, 16–256 px, full tile.
- `add-fig-nightly*`: the Nightly channel's variant, the same mark on a darker navy tile
  (`#02015C`): `add-fig-nightly-<size>.png`, `add-fig-nightly.png` (512 px, the Linux packages'
  icon), `add-fig-nightly.ico`, `add-fig-nightly.icns`.

All renders come from the two SVGs: `cargo xtask icon` runs `packaging/icons.sh` (librsvg's
`rsvg-convert`).
