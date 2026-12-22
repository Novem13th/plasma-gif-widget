# plasma-gif-widget

A KDE Plasma 6 desktop widget that plays an animated GIF or WebP image.

The built-in Media Frame widget shows only the first frame of a GIF ([bug 488075](https://bugs.kde.org/show_bug.cgi?id=488075)). This widget plays the whole animation.

![The widget playing GIFs on the desktop](docs/demonstration.gif)

## Features

- GIF and WebP support; pick a file from a dialog or type its path
- Scaling: fit, fill with cropping, or stretch
- Playback speed from 0.25× to 4×
- Opacity from 0 to 100%
- Optional Plasma widget background
- Several widgets with different animations can run at once
- English interface with a Russian translation

## Requirements

KDE Plasma 6.0 or later.

## Installation

```sh
git clone https://github.com/<your-username>/plasma-gif-widget.git
cd plasma-gif-widget
kpackagetool6 -t Plasma/Applet -i .
```

Then right-click the desktop → **Add Widgets…** → search for **GIF** and drag it onto the desktop. Click **Configure…** and choose a file.

## Updating

```sh
cd plasma-gif-widget
git pull
kpackagetool6 -t Plasma/Applet -u .
```

If the changes don't show up, restart Plasma:

```sh
systemctl --user restart plasma-plasmashell
```

## Uninstalling

```sh
kpackagetool6 -t Plasma/Applet -r org.novem.gif
```

## Settings

| Setting     | What it does                                  | Default |
|-------------|-----------------------------------------------|---------|
| File        | Path to a `.gif` or `.webp` file              | not set |
| Scaling     | Fit, fill with cropping, or stretch           | Fit     |
| Speed       | Animation speed, from 0.25× to 4×             | 1×      |
| Opacity     | Image opacity, from 0 to 100%                 | 100%    |
| Background  | Show the standard Plasma widget background    | off     |

## Development

The code lives in `contents/`:

- `ui/main.qml`: the widget itself (`AnimatedImage`)
- `ui/configGeneral.qml`: the settings page
- `config/main.xml`: the settings schema
- `locale/`: compiled translations

To test the widget without installing it (`plasmoidviewer` is part of the `plasma-sdk` package):

```sh
plasmoidviewer -a .
```

## Translations

Translation sources live in `po/`. After changing strings in the QML files, update the template and the translations:

```sh
xgettext --from-code=UTF-8 -C -kde -ki18n:1 -ki18nc:1c,2 -ki18np:1,2 -ki18ncp:1c,2,3 \
  -o po/plasma_applet_org.novem.gif.pot contents/ui/*.qml contents/config/*.qml
msgmerge -U --backup=none po/ru.po po/plasma_applet_org.novem.gif.pot
```

Then compile the translation into the widget:

```sh
msgfmt -o contents/locale/ru/LC_MESSAGES/plasma_applet_org.novem.gif.mo po/ru.po
```

To add a new language, copy `po/plasma_applet_org.novem.gif.pot` to `po/<lang>.po`, translate it, and compile it into `contents/locale/<lang>/LC_MESSAGES/`.

## License

[GPL-2.0-or-later](LICENSE)
