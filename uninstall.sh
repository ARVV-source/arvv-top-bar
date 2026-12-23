#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Removes the bar and its packages. Does not touch other panels.
set -euo pipefail
qdbus-qt6 org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript \
  'panels().filter(p => p.widgets("terreverte.topbar.clock").length > 0).forEach(p => p.remove());'
for id in terreverte.topbar.activeapp terreverte.topbar.clock terreverte.topbar.monitor; do
  kpackagetool6 -t Plasma/Applet -r "$id" || true
done
