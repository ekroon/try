# try

Search your projects and change directories from the terminal. Type part of a name or date to narrow the list, then press Enter. Projects appear in order of directory modification time, newest first.

Inspired by [tobi/try](https://github.com/tobi/try). Written in [Blood](https://github.com/anomalyco/blood).

## Install

Download the [latest release](https://github.com/ekroon/try/releases/latest) for your OS and architecture. Extract the archive and put `try` on your `PATH`. The binary runs without a Blood installation. macOS builds require macOS 15 or newer.

Add this line to `~/.bashrc` or `~/.zshrc`, then open a new shell.

```sh
eval "$(try init)"
```

With [mise](https://mise.jdx.dev/), you can install and initialize in one line.

```sh
eval "$(mise x ubi:ekroon/try -- try init)"
```

After an upgrade, restart your shell to pick up the new function. It passes the selected path directly to `cd`.

### Windows (experimental)

In PowerShell, add `try.exe` to your `PATH` and run the following in a Windows console. The function uses a temporary file for the selected path so the console stays available to the picker.

```powershell
Invoke-Expression (try.exe init | Out-String)
Enter-TryProject
```

## Use

Run `try` in Bash or Zsh to open the picker.

| Key | Action |
| --- | --- |
| Type or paste | Search by case-insensitive substring |
| Ctrl-K / Ctrl-J or ↑ / ↓ | Move up or down |
| Enter | Open the selected directory |
| Ctrl-N | Create or reopen the typed project under today's local date |
| Ctrl-Q or Ctrl-C | Cancel |

The default projects directory is `~/projects`. Override it in your shell configuration with, for example, `export TRY_PROJECTS_DIR="$HOME/work"`. Missing directories are created automatically.

New projects use `YYYY-MM-DD/name`. Enter a single directory name, such as `demo app`. Existing top-level directories, including legacy names like `2025-01-03-demo`, remain selectable. A valid date directory is a container for its immediate subdirectories. Files and symbolic links are skipped.

## Build and test

Install [Blood 0.0.25](https://github.com/anomalyco/blood/releases/tag/v0.0.25) and Clang 16 or newer. From the repository root, run

```sh
blood pkg fetch
make test
blood check
blood lint
make build
eval "$(./bin/try init)"
```

The binary is in `bin/try`. To inspect the shell command for a selection, run `./bin/try cd` directly.
