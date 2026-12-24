# lyne-sddm

An SDDM theme for [lyne-dots](https://github.com/caioax/lyne-dots): the login
screen as a sibling of the Quickshell lock screen, with the same clock, fonts,
password pill and animations.

![The center layout with the Tokyo Night palette](https://raw.githubusercontent.com/caioax/lyne-sddm/media/readme/layouts/center.webp)

## Features

- Eight layouts: three from the lock screen's templates, `center` (clock
  and password in the middle), `cards` (users, clock and session as glass
  cards) and `wallpaper` (sharp wallpaper, the password bar rises as you
  type), and five of its own: `split` (a side panel), `focus` (only a big
  clock until you type), `corner` (clock and login card in opposite
  corners), `stacked` (huge hours over minutes) and `panel` (a top bar)
- Clock and date over the blurred wallpaper
- Avatar, user switcher and session picker
- Password field with animated error and a Caps Lock warning
- Suspend, reboot and shut down, with a cancellable countdown and a
  tooltip naming each button and its key
- On-screen keyboard (button or F3), for a broken key or a layout that
  doesn't match the keys
- Optional face login with Howdy
- Light and dark palettes
- Works standalone (Tokyo Night by default) and follows the lyne-dots theme
  once synced

## Screenshots

Each layout with one of the presets (`lyne-sddm --preset`) and a wallpaper
of its own:

<table>
  <tr>
    <td width="25%"><img src="https://raw.githubusercontent.com/caioax/lyne-sddm/media/readme/layouts/center.webp" alt="The center layout, Tokyo Night"><br><sub><code>center</code> · Tokyo Night</sub></td>
    <td width="25%"><img src="https://raw.githubusercontent.com/caioax/lyne-sddm/media/readme/layouts/cards.webp" alt="The cards layout, Catppuccin Mocha"><br><sub><code>cards</code> · Catppuccin Mocha</sub></td>
    <td width="25%"><img src="https://raw.githubusercontent.com/caioax/lyne-sddm/media/readme/layouts/wallpaper.webp" alt="The wallpaper layout, Nord"><br><sub><code>wallpaper</code> · Nord</sub></td>
    <td width="25%"><img src="https://raw.githubusercontent.com/caioax/lyne-sddm/media/readme/layouts/split.webp" alt="The split layout, Rosé Pine"><br><sub><code>split</code> · Rosé Pine</sub></td>
  </tr>
  <tr>
    <td width="25%"><img src="https://raw.githubusercontent.com/caioax/lyne-sddm/media/readme/layouts/focus.webp" alt="The focus layout, Mono"><br><sub><code>focus</code> · Mono</sub></td>
    <td width="25%"><img src="https://raw.githubusercontent.com/caioax/lyne-sddm/media/readme/layouts/corner.webp" alt="The corner layout, Dracula"><br><sub><code>corner</code> · Dracula</sub></td>
    <td width="25%"><img src="https://raw.githubusercontent.com/caioax/lyne-sddm/media/readme/layouts/stacked.webp" alt="The stacked layout, Catppuccin Latte"><br><sub><code>stacked</code> · Catppuccin Latte</sub></td>
    <td width="25%"><img src="https://raw.githubusercontent.com/caioax/lyne-sddm/media/readme/layouts/panel.webp" alt="The panel layout, Gruvbox Light"><br><sub><code>panel</code> · Gruvbox Light</sub></td>
  </tr>
</table>

## Requirements

- SDDM 0.21+ built with Qt6 (`sddm` on Arch)
- `ttf-cascadia-code-nerd` (the greeter only sees fonts in `/usr/share/fonts`)

## Install

### Script

```sh
git clone https://github.com/caioax/lyne-sddm && cd lyne-sddm
./install.sh --dry-run    # see every step first
./install.sh              # install or update (asks for sudo)
```

It copies `theme/` to `/usr/share/sddm/themes/lyne`, creates
`/var/lib/lyne-sddm` owned by you (see below) and selects the theme in
`/etc/sddm.conf.d/lyne.conf`. A `Current=` in a config file read after that
one (or in `/etc/sddm.conf`) still wins: the installer warns about it. SDDM is
never restarted; the theme shows on the next login screen.

The installed theme is a copy: after `git pull` or any change to `theme/`,
run `./install.sh` again (no commit needed; `./test.sh` previews it first).

```sh
./install.sh --uninstall --dry-run
./install.sh --uninstall  # SDDM goes back to the theme the other files select
```

### Package (Arch)

`lyne-sddm-git` is not on the AUR yet; until it is, build it from a clone:

```sh
git clone https://github.com/caioax/lyne-sddm && cd lyne-sddm
makepkg -si               # builds lyne-sddm-git from GitHub
lyne-sddm --dry-run       # then, as your user: see the setup steps
lyne-sddm                 # create your synced dir and select the theme (asks for sudo)
```

pacman owns the theme files; `lyne-sddm` (this repo's `install.sh`) only adds
what a package can't know: `/var/lib/lyne-sddm` owned by you and
`/etc/sddm.conf.d/lyne.conf`. `lyne-sddm --uninstall` undoes that, and
removing the package cleans both up too. Updates: see [Updating](#updating).

Use one or the other: `install.sh` refuses to touch a theme pacman owns. To
switch to the script, `sudo pacman -R lyne-sddm-git` first (it removes
`/var/lib/lyne-sddm` too), then `./install.sh` and `lyne sddm apply`.

### Updating

| Installed with | Update |
| --- | --- |
| the script | `git pull && ./install.sh` in the clone |
| the package, built from a clone | `git pull && makepkg -si` in the clone |
| lyne-dots (`lyne sddm install`) | `lyne update` rebuilds it when there is a new version |

The package builds from GitHub, so `makepkg -si` alone already takes the
latest commit; `git pull` matters when the PKGBUILD itself changed. pacman
can't tell you about new versions until the package is on the AUR (then
`yay -Syu --devel` covers it). An update keeps `/var/lib/lyne-sddm` and
your choices: no need to run `lyne-sddm` again.

### Syncing with lyne-dots

To follow the lyne-dots palette, wallpaper and avatar, lyne-dots writes into
`/var/lib/lyne-sddm`, owned by you: `lyne sddm apply` (run by the shell on
every theme, wallpaper or avatar change) and `lyne sddm status`, or
Settings › Theme › Login screen. These need no reinstall. See
[docs/sync.md](docs/sync.md).

Coming from a version that kept the synced files in the theme's `user/`
dir: run the installer again (it removes that dir), then `lyne sddm apply` in
lyne-dots. Until then the theme shows its defaults.

## Several users

A machine has one login screen, so one look: the owner of
`/var/lib/lyne-sddm` (whoever ran `install.sh` or `lyne-sddm` last) sets it
for everyone, through their lyne-dots. Only that user's avatar is synced; the others show
their account icon (AccountsService) or a silhouette. Running the installer as
another user hands the dir, and the look, over to them.

## Testing

Run the greeter in test mode without touching the system; it takes a
screenshot of each monitor with `grim` (needs Hyprland, `jq` and `grim`):

```sh
./test.sh             # screenshots go to screenshots/
./test.sh -k          # keep it open after the shots
./test.sh -c my.conf  # try a theme.conf.user (palette, light mode...)
./test.sh -a face.png # with this avatar
./test.sh -D dir      # with a synced dir (its theme.conf.user and avatars)
./test.sh -t /usr/share/sddm/themes/lyne   # the installed theme
./test.sh -s keys:a,b,Return -s wait:1 -s shot:failed   # scripted keys
./test.sh -h
```

`test.sh` turns on `testMode`: every power button shows and does nothing,
and logins fail unless the password is `test`.

## Keys

| Key | Action |
| --- | --- |
| Enter | Log in (or pick the highlighted session) |
| Esc | Close the session list, cancel a power action, clear the password |
| F1 | Session list (↑ ↓ to move) |
| F2 | Next user |
| F3 | On-screen keyboard |
| F10 / F11 / F12 | Suspend / reboot / shut down (press again to run) |

## Configuration

Every color and size comes from `theme/theme.conf` (see the comments
there); light and dark are just palettes, with no separate mode switch.
Overrides go in `/var/lib/lyne-sddm/theme.conf.user`: SDDM reads it on top
of `theme.conf` (through a symlink in the theme dir), and it is the file
lyne-dots writes when syncing.

The layout is the `layout` key (`center`, `cards`, `wallpaper`, `split`,
`focus`, `corner`, `stacked` or `panel`; anything else shows `center`):

```ini
[General]
layout=cards
```

### On-screen keyboard

The keyboard button (bottom right) and F3 need Qt Virtual Keyboard
(`qt6-virtualkeyboard` on Arch, `qt6-qtvirtualkeyboard` on Fedora) and two
lines in an SDDM config file such as `/etc/sddm.conf.d/10-keyboard.conf`:

```ini
[General]
InputMethod=qtvirtualkeyboard
GreeterEnvironment=QT_VIRTUALKEYBOARD_DESKTOP_DISABLE=1
```

`InputMethod=qtvirtualkeyboard` is SDDM's default. Without the
`GreeterEnvironment` line, Qt also opens its own full-screen keyboard
window on top of the theme. With `InputMethod=` empty the button stays
hidden.

### Face login (Howdy)

`howdy=true` in `theme.conf.user` shows a "Log in with Howdy" pill under the
password. It logs in with an empty password, so the sddm PAM stack must run
`pam_howdy.so` for an empty password and skip it for a typed one (or every
password login turns the camera on first). Leave it off otherwise: the pill
would only fail.

For example, at the top of the `auth` lines in `/etc/pam.d/sddm`, with the
file's own `auth include ...` line turned into the `substack` below
(`system-login` on Arch, `password-auth` on Fedora):

```
auth [success=ignore default=1] pam_exec.so quiet expose_authtok /usr/bin/cmp -s /dev/null -
auth [success=1 default=ignore] pam_howdy.so
auth substack system-login
```

The first line skips Howdy when a password was typed; a recognized face
skips the password stack. It must be `substack`, not `include`: the skip
counts PAM lines, and an included file counts line by line.

A face that isn't recognized reaches the password stack with an empty
password, so it counts as a failed login for `pam_faillock` (by default,
3 in a row lock the account for a while, password included).

### Without lyne-dots

`lyne-sddm` (or `./install.sh` from a clone) sets the look for you, no
sudo needed. Options combine and keep the earlier choices:

```sh
lyne-sddm --list-presets                # nord, gruvbox, rose-pine... (the lyne-dots palettes)
lyne-sddm --list-layouts
lyne-sddm --preset nord --layout cards
lyne-sddm --wallpaper ~/Pictures/pic.jpg  # copied in: the greeter can't read your home
lyne-sddm --opacity 0.8                 # cards and pills
lyne-sddm --wallpaper default            # back to the theme's wallpaper
lyne-sddm --reset                       # back to every default
```

They write `/var/lib/lyne-sddm/theme.conf.user`, so the install must have
run once. While the lyne-dots sync is on, lyne-dots owns that file and these
options refuse to touch it; with the sync off, lyne-dots leaves your choices
alone. `./test.sh -c theme/presets/nord.conf` previews a preset without
changing anything.

## Support

If lyne-sddm is useful to you, you can support it on [GitHub Sponsors](https://github.com/sponsors/caioax) or [Ko-fi](https://ko-fi.com/caioax).

## License

[GPL-3.0](LICENSE), same as lyne-dots.
