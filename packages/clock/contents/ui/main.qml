// SPDX-FileCopyrightText: 2026 ARVV-source
// SPDX-License-Identifier: GPL-3.0-or-later
// Date and time. Changes once per minute. Click: calendar.
import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.plasma.clock as PlasmaClock
import org.kde.plasma.components as PC
import org.kde.plasma.plasmoid

PlasmoidItem {
    id: root

    readonly property var appLocale: Qt.locale()
    readonly property date now: clock.dateTime

    PlasmaClock.Clock {
        id: clock
        trackSeconds: false
    }

    toolTipMainText: appLocale.toString(now, i18nc("Qt date format for the tooltip", "dddd, MMMM d"))
    toolTipSubText: ""

    compactRepresentation: MouseArea {
        Layout.minimumWidth: row.implicitWidth + Kirigami.Units.largeSpacing * 2
        Layout.preferredWidth: Layout.minimumWidth
        onClicked: root.expanded = !root.expanded

        Row {
            id: row
            anchors.centerIn: parent
            spacing: Kirigami.Units.largeSpacing
            PC.Label {
                text: root.appLocale.toString(root.now, i18nc("Qt date format for the bar", "ddd MMM d")).replace(/\./g, "")
                opacity: 0.75
            }
            PC.Label {
                text: root.appLocale.toString(root.now, "HH:mm")
                font.weight: Font.DemiBold
                font.features: { "tnum": 1 }
            }
        }
    }

    fullRepresentation: Calendar {
        today: root.now
        appLocale: root.appLocale
        isOpen: root.expanded
    }
}
