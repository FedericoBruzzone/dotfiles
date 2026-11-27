# dotfiles

This repository contains my personal dotfiles and a helper script to link them into place with optional dry-run and re-link support.

## Setup

Run the setup script from the repo root:

- `./setup.sh` — link all managed items into `$HOME`
- `DRY_RUN=1 ./setup.sh` — show what would happen without making changes (prints planned backups and symlinks)
- `RELINK=1 ./setup.sh` — remove and re-create all existing correct symlinks
- `DRY_RUN=1 RELINK=1 ./setup.sh` — preview a full re-link without making changes

The flags can be combined freely.

The script backs up pre-existing files into `.backup/<timestamp>` before replacing them with symlinks. Managed items are listed inside `setup.sh` in the `ITEMS` array.

## Submodules

Some items live in their own repositories and are tracked as git submodules (see `.gitmodules`):

| Path                       | Repository                                                                          |
|----------------------------|-------------------------------------------------------------------------------------|
| `.ai/skills/llvm-project`  | [llvm-project-skill](https://github.com/FedericoBruzzone/llvm-project-skill)        |

`setup.sh` runs `git submodule update --init` before linking, so a plain `git clone` followed by `./setup.sh` is enough. Alternatively, clone with `git clone --recurse-submodules`.

The submodule URLs use SSH, so cloning them requires a GitHub SSH key.

To change a submodule, commit and push inside its directory, then commit the updated pointer here. After `git submodule update` the submodule is on a detached HEAD, so switch to `main` first:

```
git -C .ai/skills/llvm-project switch main
git -C .ai/skills/llvm-project commit -am "..." && git -C .ai/skills/llvm-project push
git add .ai/skills/llvm-project && git commit -m "Bump llvm-project skill"
```

To pull upstream changes of all submodules: `git submodule update --remote`.

## VS Code

VS Code settings and keybindings are handled separately from the main `ITEMS` array because the target path differs by OS:

| OS    | Target directory                                   |
|-------|----------------------------------------------------|
| macOS | `~/Library/Application Support/Code/User/`         |
| Linux | `~/.config/Code/User/`                             |

The source files live in `.config/Code/` inside this repo and are symlinked automatically by `setup.sh` alongside the rest of the dotfiles.

## Contact

If you have any questions, suggestions, or feedback, do not hesitate to [contact me](https://federicobruzzone.github.io/).
