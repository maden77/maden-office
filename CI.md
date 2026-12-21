# CI / GitHub Actions notes

This repository mirrors [ONLYOFFICE/DesktopEditors](https://github.com/ONLYOFFICE/DesktopEditors)
(branch `master` mirrored as `main`) and adds a GitHub Actions pipeline in
`.github/workflows/ci.yml`.

## Jobs

| Job | Runner | Purpose |
| --- | --- | --- |
| `quality` | `ubuntu-latest` | markdownlint + aspell spell check of `CHANGELOG.md` |
| `sources` | `ubuntu-latest` | Shallow-checkout of all submodules and verify toolchain availability |
| `package` | **`self-hosted, Linux`** | Native Desktop Editors build with upstream `build_tools` |

`quality` and `sources` run automatically on every push to `main` and on
manual `workflow_dispatch`. `package` only runs when the manual dispatch
input **`build_native`** is enabled.

## Why the native build needs a self-hosted runner

The official build (see
[build_tools](https://github.com/ONLYOFFICE/build_tools#how-do-i-use-it-on-linux))
is validated on:

- Ubuntu 24.04 amd64
- 4 CPU cores
- 8 GB RAM + 4 GB swap
- ~100 GB SSD free space

GitHub-hosted runners (2 vCPU / ~7 GB RAM / ~14 GB disk) cannot compile the
C++ core (`core`), `desktop-sdk`, and `desktop-apps` within job limits.
Therefore the `package` job targets `[self-hosted, Linux]`.

### Enabling the native build

1. Add a self-hosted Linux runner to this repo (Settings → Actions → Runners)
   that meets the hardware requirements above.
2. Actions → CI → **Run workflow** → enable **`build_native`**.
3. Artifacts are uploaded as `desktopeditors-package` from `build_tools/out`.

### Building locally instead

```bash
git clone https://github.com/ONLYOFFICE/build_tools.git
cd build_tools/tools/linux
python3 ./automate.py desktop
# output: ../../out/linux_64/onlyoffice/desktopeditors
```

## Submodules

Declared in `.gitmodules`:

| Path | Upstream repo |
| --- | --- |
| `desktop-apps` | ONLYOFFICE/desktop-apps |
| `desktop-sdk` | ONLYOFFICE/desktop-sdk |
| `core` | ONLYOFFICE/core |
| `sdkjs` | ONLYOFFICE/sdkjs |
| `dictionaries` | ONLYOFFICE/dictionaries |
| `web-apps` | ONLYOFFICE/web-apps (renamed upstream from `web-apps-pro`) |
