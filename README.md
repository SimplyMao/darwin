# maoOS — darwin

My configuration for macOS using nix-darwin. Same layout as my [NixOS config](https://codeberg.org/simplymao/nix).

## Structure

Laid out like [sanguinix](https://git.vimjoyer.com/vimjoyer/sanguinix): no flake-parts,
no module frame. `flake.nix` calls `default.nix`, which builds the `apps` and turns each
machine in `fleet/` into a `darwinConfiguration` through `things/default.nix`.

Inputs are pinned with [tack](.tack/pins.toml), not flake inputs.

```
.tack/                  # pins.toml (inputs), pins.lock.json (written by tack), default.nix (tack's resolver)
flake.nix               # packages, darwinConfigurations
default.nix             # apps, machines
fleet/
└── darwin.nix          # this Mac: which things it gets, hostname, uid, stateVersion
things/                 # what a machine can have, one file each
├── default.nix         # finds every file here as my.<name> and calls darwinSystem
├── desktop.nix         # ghostty, obsidian, discord, mpv; imports the rest
├── mao.nix             # your user (zsh login shell), Touch ID + password feedback for sudo; imports zsh + tools
├── zsh.nix             # prompt, ~/.local/bin on PATH
├── tools.nix           # command line tools: jj, jjui, git, nh, claude-code, aria2, yazi, tack
├── neovim.nix          # neovim + EDITOR/VISUAL
├── nix.nix             # unfree, flakes, nix.enable = false
├── locale.nix          # time zone
├── helium.nix          # browser, from the helium flake
├── homebrew.nix        # casks nixpkgs lacks or lags on (tinycast, instant-space-switcher) + login items
└── macos-defaults.nix  # dock, finder, keyboard, trackpad, spotlight off
apps/                   # wrapped programs, one file each: packages.aarch64-darwin.<name>
├── default.nix         # builds every file here; each gets pkgs, lib, inputs, apps, wrap
├── neovim.nix          # nvf, configured in Nix
└── jj.nix, jjui.nix, git.nix, nh.nix, nib.nix
walls/                  # wallpapers
```

### Things

A thing is a plain nix-darwin module. A thing that needs another one imports it through
`my` (`my.<name>` is `things/<name>.nix`, so two files can't share a name). A machine in
`fleet/` imports the things it wants; a file nobody imports does nothing. Every thing gets
`my`, `inputs` (the tack pins) and `apps` as arguments. An overlay goes in the thing that
needs it (`nixpkgs.overlays`, see `helium.nix`).

### Apps

A program with its config baked in is a file in `apps/`, built with
[nix-wrapper-modules](https://github.com/nix-community/nix-wrapper-modules) (neovim with
[nvf](https://github.com/NotAShelf/nvf)). It shows up as `apps.<name>` in every thing and
as `packages.aarch64-darwin.<name>`, e.g. `nix run .#neovim`. Install it by adding it to
`things/tools.nix`.

## First-time setup

Your user is `things/mao.nix` (and its uid in `fleet/darwin.nix`). Your name and email
for commits are in `apps/jj.nix`.

The first time, from this directory:

```bash
sudo nix run nix-darwin -- switch --flake .#darwin
```

After that, `nh darwin switch` works from anywhere. nh's wrapper points it at `~/darwin`;
set `NH_FLAKE` to use a checkout somewhere else.

## Updating

```bash
tack update        # bump all pins (or: tack update nixpkgs)
tack look          # see what's newer upstream without changing anything
nh darwin switch
```
