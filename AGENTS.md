# Agent Instructions

Before starting any task in this repository:

1. Run `make agents/sync`. It writes the shared Plus3 IT instructions for this repository's tardigrade-ci version to `.agents/plus3it/AGENTS.md`.
2. Read `.agents/plus3it/AGENTS.md` and follow it together with this file. If the sync fails, tell the user, and don't guess the conventions.

These rules always apply, even without the shared instructions:

- Don't push, open pull requests, publish releases, or apply infrastructure changes unless the user asks. List those steps for a person in your final report.
- Don't edit files under `.agents/plus3it/`; they are generated and overwritten by the sync.

@.agents/plus3it/AGENTS.md


## Repository-specific

### Purpose

This formula installs Google Chrome and its enterprise policy files. On Linux (`grains.kernel == "Linux"`) it sets up the `google-chrome` yum repository (or writes the repo definition from `pkg:private_repo_def`), installs the package named by `pkg:name`, and manages `/etc/profile.d/chrome_flags.sh` and a copy of the `google-chrome.desktop` file in `/usr/local/share/applications`. On Windows (`grains.kernel == "Windows"`) it downloads the installer from `pkg:installer_uri`, runs it, copies the Chrome ADMX policy files, and sets registry values from `policy_extras:settings`. The main states are `chrome-browser` (includes `package` and `config`) and `chrome-browser.clean` (includes `config.clean` and `package.clean`). The sub-states `chrome-browser.package` and `chrome-browser.config` also exist, each with a `.clean` state. `config.file` includes `package.install`. Pillar and lookup keys go under `chrome-browser:lookup`, as in `pillar.example`; the main ones are `pkg:installer_uri`, `pkg:private_repo_def`, `pkg:name`, `policy_extras:settings`, `policy_extras:registry_keys`, and `policy_extras:policy_files`. `test.yml` renders the `chrome-browser` state on AlmaLinux 8 and 9, and on the `windows-2019`, `windows-2022`, and `windows-2025` runners, all with `tests/pillar/test-chrome-browser`.

### Formula-specific files

- `chrome-browser/files/uninstall_chrome.ps1`: Windows uninstall script. `package/win_clean.sls` runs it with `cmd.script`. It exits with code 100 when Chrome is already absent, and the state accepts 0 and 100.
- `chrome-browser/package/win_pre-install.sls` and `win_post-install.sls`: turn off Internet Explorer Enhanced Security Configuration before the Windows install, and restore it afterward.
- `chrome-browser/parameters/`: only `defaults.yaml`, `os_family/RedHat.yaml`, and `os_family/Windows.yaml.jinja` exist. `Windows.yaml.jinja` contains Jinja, so it keeps the `.jinja` suffix.
- `tests/pillar/test-chrome-browser/`: `top.sls` plus `main.sls`, which sets `chrome-browser:lookup:pkg:installer_uri`.
- `docs/CONTRIBUTING.rst`: contribution guidelines.
