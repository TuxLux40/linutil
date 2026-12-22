# Linutil (TuxLux40 fork)

This is a personal fork of [ChrisTitusTech/linutil](https://github.com/ChrisTitusTech/linutil), adapted for local scripts, hardware, and dotfiles. Credit for the original project belongs upstream. Report upstream bugs on the [ChrisTitusTech/linutil issue tracker](https://github.com/ChrisTitusTech/linutil/issues).

The fork keeps the Rust TUI and catalog layout from upstream, and adds fork-specific utilities such as Pi/aarch64 install helpers, extra application setup scripts, security hardening, and hardware fixes.

## Install

### Raspberry Pi / aarch64 (precompiled)

```sh
curl -fsSL https://raw.githubusercontent.com/TuxLux40/linutil/main/install-pi.sh | sh
```

This downloads `linutil-aarch64` from the latest GitHub release of this fork and installs it to `/usr/local/bin/linutil`. It works on 64-bit Raspberry Pi OS, Ubuntu ARM64, and other glibc-based aarch64 distributions.

The same installer also fetches the `linutil` asset on x86_64 when that release artifact is present.

### Upstream installer (x86_64 / aarch64)

The upstream live installer still runs the ChrisTitusTech build, not this fork:

```sh
curl -fsSL https://christitus.com/linux | sh
```

Use that only when you want the upstream catalog. For this fork, build locally or use `install-pi.sh`.

### Build locally

From a checkout of this repository:

```sh
cargo run --package linutil_tui --bin linutil
```

Cross-compile an aarch64 binary from an x86_64 development machine:

```sh
# Arch / CachyOS
sudo pacman -S aarch64-linux-gnu-gcc cmake ninja

# Debian / Ubuntu
sudo apt install gcc-aarch64-linux-gnu cmake ninja-build

./build-pi.sh                 # writes dist/linutil-aarch64
./build-pi.sh --release       # build and upload to a GitHub release
```

`start.sh` builds from source when `Cargo.toml` and `cargo` are present. Otherwise it downloads the latest upstream release binary.

## Usage

```bash
linutil --help
```

Do not run Linutil as root. Individual scripts request privilege escalation only for the steps that need it.

### CLI arguments

Useful flags include `--config` / `-c`, `--skip-confirmation`, and `--size-bypass`. Run `linutil --help` for the full list.

## Configuration

Linutil reads an optional TOML config file. Pass the path with `--config` (or `-c`).

Available options:

- `auto_execute` - command display names to run automatically (can be combined with `--skip-confirmation`)
- `skip_confirmation` - boolean, equivalent to `--skip-confirmation`
- `size_bypass` - boolean, equivalent to `--size-bypass`

Example config:

```toml
# example_config.toml

auto_execute = [
    "Fastfetch",
    "Alacritty",
    "Kitty"
]

skip_confirmation = true
size_bypass = true
```

```bash
linutil --config /path/to/example_config.toml
```

Command names in `auto_execute` must match the catalog display names.

## Catalog

Top-level tabs are defined in `core/tabs/tabs.toml`:

- Applications Setup
- Gaming
- Security
- System Setup
- Utils

Each tab's `tab_data.toml` lists the menu tree. Scripts live under `core/tabs/` and are embedded in the binary at compile time.

Fork-specific notes:

- `ROADMAP.md` tracks deferred work.
- `SPEC.md` describes architecture and catalog rules.
- `AGENTS.md` is the contributor/agent guide for this repository.

## Documentation

- This README covers install and usage for the fork.
- The [wiki](https://github.com/TuxLux40/linutil/wiki) holds extra notes and homelab documentation.
- `docs/` still contains the upstream Hugo documentation set. The Pages workflow deploys only on `ChrisTitusTech/linutil`.
- Generated command walkthrough: `docs/content/userguide/walkthrough.md` (`cargo xtask docgen`).

## Development checks

```bash
cargo fmt --all --check
cargo test --no-fail-fast --package linutil_core
cargo clippy -- -Dwarnings
shellcheck path/to/script.sh
```

POSIX scripts (`#!/bin/sh`) should also pass `checkbashisms`.
