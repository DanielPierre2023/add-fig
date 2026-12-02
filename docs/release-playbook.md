# Release playbook

> **ADD Fig:** this page describes upstream FigCraft's release process. ADD Fig's own CI is
> `.github/workflows/build.yml`: it builds the Windows x64 MSI and portable zip, runs
> `cargo xtask ci`, and publishes a GitHub Release on `main` when the version changes.

ADD Fig copies PhotoCraft's reference implementation (`.github/workflows/release.yml`,
`packaging/`, the `xtask version` command) with ADD Fig's names. ADD Fig-specific details are in
[releasing.md](releasing.md).
