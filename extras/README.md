# Optional desktop setup

The [theme](../README.md) works on its own. These extras are separate copies in your user configuration. Read the files before enabling them. The instructions below target Omarchy 4.6.1 and a fresh setup. If a destination already exists, compare it with the supplied version before making changes.

## Bar and text monogram

The [theme hook](50-horology) remembers a glassy or transparent bar and restores it when you leave Horology. It switches Omarchy’s default text logo to the monogram while this theme is active and preserves custom artwork.

The graphs in the [desktop screenshot](../previews/working.png) come from [OmaStats](https://plugins.omarchy.org/plugin.html?id=crmne.omastats) by Carmine Paolino. To add them, [install the plugin](https://github.com/crmne/omastats#install) before applying the hook. The hook sets the graphs to scarlet below 85% and gold at 85% and above. It preserves any colors you’ve already configured.

With Horology selected, run

```sh
cd "$HOME/.config/omarchy/themes/horology"
omarchy hook install theme-set extras/50-horology
omarchy theme refresh
```

For automatic restoration, install this hook while your usual bar style is still selected.

To match the screenshot, open OmaStats and press `s` for [settings](https://github.com/crmne/omastats#configuring). Under **Bar**, choose graphs for CPU, memory and GPU. Use space-used rings for disks. Available devices vary by machine.

## Screensaver dial

The [dial plugin](mike.horology/) draws the monogram on outputs where Omarchy’s screensaver is running. Omarchy handles keyboard input, dismissal and idle timers. The dial also supplies the artwork for the lock view below.

```sh
cd "$HOME/.config/omarchy/themes/horology"
omarchy plugin validate extras/mike.horology
mkdir -p "$HOME/.config/omarchy/plugins"
cp -R extras/mike.horology "$HOME/.config/omarchy/plugins/"
omarchy-shell shell rescanPlugins
omarchy plugin enable mike.horology
```

## Lock screen

Install the dial first. The [view](LockView.qml) extends Omarchy's installed lock view and adds the dial above the password field. The package contains no authentication service.

Omarchy creates an active local clone when you run `omarchy plugin clone`. These commands disable the new clone while copying the view, then validate and enable it. Use them in an unlocked session. If you already maintain a lock clone, review the view separately and keep your changes.

```sh
(
  set -e
  cd "$HOME/.config/omarchy/themes/horology"
  clone="$HOME/.config/omarchy/plugins/$USER.lock"
  omarchy plugin clone omarchy.lock
  omarchy plugin disable "$USER.lock"
  install -m 644 extras/LockView.qml "$clone/LockView.qml"
  omarchy plugin validate "$clone"
  omarchy plugin enable "$USER.lock"
  omarchy-shell lock status
)
```

Review your clone after Omarchy upgrades. When the stock service changes, return to the packaged lock and refresh the clone before reapplying the view. Omarchy theme updates do not replace separately installed plugin or hook files.

## Return to stock

Switch to another theme first, so the hook can restore the original bar and screensaver settings. Disable the lock clone before the dial. Run only the commands for the extras you installed.

```sh
omarchy plugin disable "$USER.lock"
omarchy plugin disable mike.horology
```

Remove `~/.config/omarchy/hooks/theme-set.d/50-horology` to stop running the theme hook.
