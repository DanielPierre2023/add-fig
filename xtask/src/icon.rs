//! The app icon: the ADD brand mark with the FIG label (`assets/app-icon/add-fig.svg`, see
//! `assets/app-icon/README.md`). `cargo xtask icon` runs `packaging/icons.sh`, which renders every
//! committed size with `rsvg-convert`, the renderer of the other ADD apps' icons and ADD Launcher's
//! copies. The outputs are committed, so building and packaging never need it.
use std::path::Path;
use std::process::Command;

pub fn generate(root: &Path) -> bool {
    let script = root.join("packaging/icons.sh");
    let ok = Command::new("bash").arg(&script).status().is_ok_and(|st| st.success());
    if !ok {
        eprintln!("icon: {} failed (is rsvg-convert installed?)", script.display());
    }
    ok
}
