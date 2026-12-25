# Horology

A midnight [Omarchy](https://omarchy.org/) theme by [Mike Reese](https://mikereese.dev/). Scarlet marks the focused pane and active widgets. Rose and mint keep code changes legible against dark backgrounds.

[![Horology desktop with a scarlet border around Tono on the left, btop above Neovim notes on the right, and gold peaks in the midnight bar](previews/working.png)](previews/working.png)

**Tono with Rex** has focus on the left. On the right, **btop** shows a render in progress above workshop notes in **Neovim**. The screenshot uses sample data throughout.

The [OmaStats](https://plugins.omarchy.org/plugin.html?id=crmne.omastats) graphs in the top bar turn gold at 85% utilization. The CPU is at 94%, and the GPU has just come back down. [OmaStats source](https://github.com/crmne/omastats) · [Bar setup](extras/README.md#bar-and-text-monogram)

## Install

```sh
omarchy theme install https://github.com/mike-reese/omarchy-horology-theme.git
```

## Wallpapers

![Escapement, a scarlet mechanical portrait crossing from opaline paper onto a midnight panel with a monogram](backgrounds/1-escapement.png)

**Escapement** is the default wallpaper. Open **Super + Ctrl + Space** to choose another. Omarchy remembers your selection when you switch themes. Choosing Horology again while it is already active advances to the next wallpaper.

| Ideal Head | Orbit |
| :---: | :---: |
| [![Scarlet chalk profile beside a watch dial](backgrounds/2-ideal-head.png)](backgrounds/2-ideal-head.png) | [![Scarlet guilloché on midnight](backgrounds/3-orbit.png)](backgrounds/3-orbit.png) |
| **Disegno** | **Atlas** |
| [![Two studies in red and black chalk face one another on pale paper](backgrounds/4-disegno.png)](backgrounds/4-disegno.png) | [![A carved shoulder emerges from a block of rough marble against midnight](backgrounds/5-atlas.png)](backgrounds/5-atlas.png) |

**Disegno** pairs two of Michelangelo’s ideal heads from the Ashmolean and the British Museum. **Atlas** shows [a detail of one of his unfinished *Prisoners*](https://commons.wikimedia.org/wiki/File:Michelangelo,_schiavo_detto_atlante_%28dettaglio%29.jpg). The shoulder is smooth, but the head is still inside the block.

All five wallpapers are 2560 × 1440. To return directly to Escapement while Horology is active, run

```sh
omarchy theme bg set "$HOME/.local/state/omarchy/current/theme/backgrounds/1-escapement.png"
```

## Desktop details

| Surface | Palette |
| --- | --- |
| Background and text | Midnight `#12161D` and opaline `#F1F3F8` |
| Active border and bar icons | Scarlet `#C80828` |
| OmaStats at 85% and above | Gold `#E3B341` |
| Removals and additions | Rose `#FF94A2` and mint `#79DDBC` |
| Selection | Slate `#2A3242` |

Omarchy keeps the bar's opacity in your profile. Use `omarchy bar background opaque` for a solid midnight bar, or follow the [optional desktop setup](extras/README.md) to have it switch back with your theme. The extras also cover OmaStats graphs, the monogram screensaver and the native lock view.

[![Horology lock preview with the Sheared Didone monogram inside a watch dial](previews/lock-screen.png)](extras/README.md)

## Check a checkout

Tested on Omarchy 4.6.1. The offline tests use Python 3.11 or newer and Bash. The preview command leaves the active theme in place. It exits with a brightness warning for Disegno because the paper is intentionally light. Keep the bar opaque so its labels sit on midnight.

```sh
python3 -B -m unittest discover -s tests -v
omarchy agent look theme .
```
