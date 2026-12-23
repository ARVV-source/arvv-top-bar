# Terreverte Top Bar

A thin bar for KDE Plasma 6. It floats on the desktop and sticks to the top when a window touches it or is maximized. It is light and has no fixed theme: it uses the system colors.

- **Active app:** the name of the app you are using.
- **Clock:** date and time; click for a calendar.
- **Monitor:** CPU usage and temperature, and RAM; click to also see GPU, disk and fans.

The system tray and the panel that holds everything come from KDE.

## Usage

    ./install.sh      # install, or update if you changed something
    ./uninstall.sh    # remove the bar and its packages

To try one package without adding it to the bar: `plasmawindowed terreverte.topbar.clock`

The interface is in English, with a Spanish translation. To add a language, copy `po/<package>/es.po` to `po/<package>/<code>.po` and translate it.

## Resource use

- Clock: one update per minute.
- CPU and RAM: every 3 seconds.
- GPU, disk and fans: only while the details are open. Polling an NVIDIA GPU all the time keeps it from powering off.

## Settings

- Temperature warning (80° and 92°): `packages/monitor/contents/ui/main.qml`
- Sensors in the details: `packages/monitor/contents/ui/Details.qml`. The fans are the ones on ASUS laptops; list yours with `kstatsviewer --list`.

License: GPL-3.0-or-later
