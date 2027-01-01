# OmaMenu

**Omarchy's own menu, with one habit fixed: when a highlighted row's name is
too long and ends in "…", it scrolls so you can read the rest.**

![OmaMenu on Hackerman: a highlighted app name partway through scrolling](preview.png)

## Install

If you came here from the plugin marketplace, its install button does it in
one click. Or paste this into a terminal:

```bash
omarchy plugin add https://github.com/AlxWolfenstein97/omamenu.git --enable
```

It takes the stock menu's place straight away. Nothing else is installed.

OmaMenu doesn't bind any keys. It answers whatever opens the Omarchy menu:
`Super + Space` by default, and the other keys that open part of it, like
`Super + Escape` for the System menu. So if you change those keys, OmaMenu
follows. Keys live in `~/.config/hypr/bindings.lua`. For example, to also
open it with `Super + M`, add:

```lua
o.bind("SUPER + M", "Omarchy menu", { menu = "root" })
```

To give `Super + Space` to something else, use `o.rebind("SUPER + SPACE", …)`
there instead. Omarchy's own notes at the top of that file explain both.

## Use it

Use the menu as you always do. Arrow onto or hover a row whose name is cut
off, like `Heroic (Epic Games)`, `RetroArch Game Launcher` or a long plugin
id, and after a short pause the name scrolls once to its end, pauses, and
jumps back. Rows that fit stay still, and rows you aren't on keep their "…".

It works in Apps, Fonts, Gaming, the plugin lists (enable, disable, clone,
remove, including the id line under each name) and search results.

## Turn it off or remove it

| You want to | Do this |
|-------------|---------|
| Go back to the stock menu, keep OmaMenu | `~/.config/omarchy/plugins/io.github.alxwolfenstein97.omamenu/uninstall.sh` |
| Remove OmaMenu completely | Run the line above, then `omarchy plugin remove io.github.alxwolfenstein97.omamenu` |

The uninstaller switches OmaMenu off and the stock menu back on.

## Good to know

- **It's the stock menu, kept current.** OmaMenu is a small copy of
  Omarchy's menu (currently 4.6.1's) with only the scrolling and a paste
  guard added. When Omarchy's menu changes (a weekly job compares it with
  the newest stable release and says so), this repo catches up, and
  `omarchy plugin update` brings it to you. There's nothing to merge
  yourself.
- **Pasting into the search line is turned off.** A launcher never needs a
  pasted document, and a huge clipboard can stall it. Type instead; the line
  holds up to 1024 characters.
- **The app grid still cuts long names off.** The grid of big icons looks
  like part of the menu, but it belongs to Omarchy's dock, which OmaMenu
  can't change. Nothing is broken on your side. To read a long name in full,
  look the app up in the normal menu instead, and it scrolls there.
- **If you made your own copy of the menu** too, switch that one off
  yourself: only one menu can be active.

## Siblings

The theming plugins, one per part of the desktop:
[Chroma](https://github.com/AlxWolfenstein97/chroma) (GTK apps, matched to
Qt), [OmaBoot](https://github.com/AlxWolfenstein97/omaboot) (the Limine boot
menu), [OmaVT](https://github.com/AlxWolfenstein97/omavt) (the text console),
[OmaOBS](https://github.com/AlxWolfenstein97/omaobs) (OBS Studio),
[OmaOffice](https://github.com/AlxWolfenstein97/omaoffice) (LibreOffice),
[OmaHud](https://github.com/AlxWolfenstein97/omahud) (MangoHud),
[OmaCursor](https://github.com/AlxWolfenstein97/omacursor) (the mouse
pointer), [OmaWeb](https://github.com/AlxWolfenstein97/omaweb) (websites),
[OmaSteam](https://github.com/AlxWolfenstein97/omasteam) (Steam) and
[OmaChat](https://github.com/AlxWolfenstein97/omachat) (Discord). None of them
needs another. [Chroma's
README](https://github.com/AlxWolfenstein97/chroma#why-these-plugins-exist-no-reason-left-for-gray)
tells the longer story.

<details>
<summary><strong>How it works</strong> (for marketplace review and the curious)</summary>

### What it is

A menu-kind shell plugin whose manifest says `"clonedFrom": "omarchy.menu"`,
the same routing Omarchy's own "clone a plugin" uses. While it's enabled the
stock `omarchy.menu` is off, and calls to
`omarchy.menu`, from the bar or anywhere else, reach OmaMenu instead. `Menu.qml`, `BarWidget.qml` and
`MenuModel.js` are copies of Omarchy 4.6.1's, plus:

- **the marquee:** a highlighted row whose label or detail line overflows
  waits, scrolls once through the hidden part, waits, then resets. No
  bouncing back and forth, no endless loop;
- **a paste guard:** the search line ignores `Ctrl + V` and
  `Shift + Insert`, a transparent layer eats middle-clicks (some Qt/Wayland
  builds paste the primary selection on middle-click before the length limit
  applies), input-method commits are refused, and the text is capped at 1024
  characters.

App search, hidden entries (`launcher.hides`, `NoDisplay`, `OnlyShowIn`),
icons and launching all come from the shell's shared `AppLibrary`, which
Omarchy 4.6 hands to menu plugins, so OmaMenu keeps no copies of those.

### What it writes

Nothing outside the shell's plugin settings. `install.sh` enables OmaMenu
(which turns the stock menu off) and refreshes the shell; `uninstall.sh`
disables OmaMenu and enables `omarchy.menu` again. The files stay until
`omarchy plugin remove`. No packages, hooks or menu entries.

```bash
bash ~/.config/omarchy/plugins/io.github.alxwolfenstein97.omamenu/check.sh
```

### Credits

- [Omarchy](https://omarchy.org/): the menu this copies.

</details>

## License

MIT, see [LICENSE](LICENSE). Built on Omarchy's own menu.
