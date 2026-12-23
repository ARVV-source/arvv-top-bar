// SPDX-License-Identifier: GPL-3.0-or-later
// Creates the top bar. If it already exists, only applies the settings.
var p = panels().find(p => p.widgets("terreverte.topbar.clock").length > 0);
var isNew = !p;
if (isNew) {
    p = new Panel;
    ["terreverte.topbar.activeapp", "org.kde.plasma.panelspacer",
     "terreverte.topbar.clock", "org.kde.plasma.panelspacer",
     "terreverte.topbar.monitor", "org.kde.plasma.systemtray"].forEach(w => p.addWidget(w));
}
p.location = "top";
p.height = 30;
p.lengthMode = "fill";
p.opacity = "translucent";
p.floating = true; // floats on the desktop; sticks when a window touches it or is maximized
print(isNew ? "created" : "updated");
