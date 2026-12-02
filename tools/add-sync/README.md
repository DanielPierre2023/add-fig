# Upstream sync

`UPSTREAM_COMMIT` is the commit of storytold/figcraft that ADD Fig was last taken from. The weekly
sync reads it, renames the newer upstream changes the same way and merges them, then moves it
forward.

## Renames

| Upstream | ADD Fig |
|---|---|
| FigCraft (display name) | ADD Fig |
| `figcraft` (binaries, packages, paths, kebab ids, the `figcraft://` invite-link scheme) | `add-fig` (`add-fig://`) |
| `figcraft_` / `_figcraft` (Rust crate names, snake ids) | `add_fig_` / `_add_fig` |
| `FigCraft<Name>`, `Figcraft<Name>`, `…::FigCraft` (identifiers) | `AddFig<Name>`, `…::AddFig` |
| `figcraft<Name>` (camelCase ids) | `addFig<Name>` |
| `window.figcraft` (the web build's page API) | `window.addFig` |
| `FIGCRAFT` (environment variables) | `ADD_FIG` |
| `ai.storyteller.figcraft` (bundle and app id) | `com.addindividualsolutions.add-fig` |
| storytold/figcraft, getartcraft.com/apps/figcraft | DanielPierre2023/add-fig |
| storytold/craft-libs (Cargo.toml, Cargo.lock, apps/add-fig-web/Cargo.toml) | DanielPierre2023/craft-libs, same revision |
| `CARGO_BIN_EXE_figcraft…` | `CARGO_BIN_EXE_add-fig…` (Cargo keeps the dash) |
| `Programs\ArtCraft\FigCraft`, MSI suite folder `ArtCraft` | `Programs\ADD\ADD Fig`, `ADD` |
| "ArtCraft Launcher" | "ADD Launcher" |
| Manufacturer/vendor Learning Machines LLC, CompanyName ArtCraft | ADD Individual Solutions Ltd |

"a ADD" in English text becomes "an ADD", in the code and in every catalog's keys. The WiX
UpgradeCode and component GUIDs are ADD Fig's own and must never take upstream's values.

## Kept as upstream wrote them

Files, plug-ins and other programs depend on these, or the shared craft-libs crates define them:

- the document format: extension `.figcraft` (any case), MIME `application/x-figcraft`,
  `{"format": "figcraft"}`, the `"figcraft"` extension literals, `craft-figcraft-format` /
  `craft_figcraft_format` and its error wording ("not a valid FigCraft file", "newer FigCraft");
- the plug-in ABI: the wasm import module `"figcraft"`, the export `figcraft_run`, the SDK's
  `wasm_import_module = "figcraft"`, and the example plug-in ids `org.figcraft.*`;
- the `("figcraft", "stroke")` stash written into exported `.fig` files;
- the server's join-code key derivation string `b"figcraft join code\0"`, so a data folder written by
  a FigCraft server stays readable by `add-fig-server`;
- the find/replace test data in `crates/engine/src/tests.rs` (case-only replacement of "figcraft");
- other storytold repositories (craft-fonts, egui and winit forks, corpora, craft-contrib) and links
  to numbered upstream issues;
- authorship: `contributors/`, ATTRIBUTION.md authors, test fixture paths of upstream's nightly
  launcher layout (`ArtCraftLauncher/nightly/profiles`).

## Not taken from upstream

- The ArtCraft brand: `docs/brand/`, the Discord, getartcraft.com and "ArtCraft Crafting Apps"
  wording in the About window and README, and their catalog rows.
- The chameleon app icon: `assets/app-icon/` is the ADD mark; `cargo xtask icon` runs
  `packaging/icons.sh` (rsvg-convert).
- Upstream's workflows, `.github/dependabot.yml`, the nightly-signing policy and public key, their
  contract tests (`packaging/nightly-release-tests.py`, `packaging/nightly-icon-tests.py`),
  `docs/nightly-release-preparation.md`, `sonar-project.properties` and
  `assets/app-icon/nightly-provenance.json`. CI is `.github/workflows/build.yml`.
- Upstream's public online-sharing server (`wss://collab.craftapps.dev/`, run by storytold, not by
  ADD): `add_fig_engine::live::DEFAULT_SERVER` is empty unless a build sets
  `ADD_FIG_DEFAULT_SERVER`, so online sharing stays off until the user enters a server. The
  Preferences Reset tooltip says "Back to the built-in setting" (upstream: "Back to the FigCraft
  server"), and `docs/online-sharing-terms.md` is a terms template for operators, not upstream's
  terms. Keep all three when upstream changes them.
- LICENSE-MIT, NOTICE, README.md, AGENTS.md's "This repository" section and ATTRIBUTION.md carry
  ADD's own text: merge upstream changes into them by hand.

## Romanian

ADD Fig adds a Romanian interface (`crates/ui-egui/locales/ro.toml`, and the Romanian plural rule
in `crates/ui-egui/src/i18n.rs`). New upstream strings need Romanian rows too.
