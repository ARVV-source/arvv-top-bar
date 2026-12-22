// SPDX-FileCopyrightText: 2026 ARVV-source
// SPDX-License-Identifier: GPL-3.0-or-later
// In the bar: CPU and RAM. Click: all components.
// GPUs are read only while the details are open: polling an NVIDIA GPU
// all the time keeps it from powering off and drains the battery.
import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.ksysguard.sensors as Sensors
import org.kde.plasma.components as PC
import org.kde.plasma.plasmoid

PlasmoidItem {
    id: root

    readonly property int barInterval: 3000 // ms between readings in the bar
    readonly property int warmTemp: 80     // °C: warning color
    readonly property int dangerTemp: 92   // °C: alert color

    function has(v) { return v !== undefined && v !== null && !isNaN(v); }
    function pct(v) { return has(v) ? Math.round(v) + "%" : "–"; }
    function degrees(v) { return has(v) && v > 0 ? Math.round(v) + "°" : "–"; }
    function tempColor(t) {
        if (!has(t) || t < warmTemp) return Kirigami.Theme.textColor;
        return t < dangerTemp ? Kirigami.Theme.neutralTextColor : Kirigami.Theme.negativeTextColor;
    }

    Sensors.Sensor { id: cpuUsage; sensorId: "cpu/all/usage"; updateRateLimit: root.barInterval }
    Sensors.Sensor { id: cpuTemp; sensorId: "cpu/all/averageTemperature"; updateRateLimit: root.barInterval }
    Sensors.Sensor { id: ramUsage; sensorId: "memory/physical/usedPercent"; updateRateLimit: root.barInterval }

    toolTipMainText: i18n("Components")
    toolTipSubText: i18n("Click to see the details")

    compactRepresentation: MouseArea {
        Layout.minimumWidth: row.implicitWidth + Kirigami.Units.largeSpacing * 2
        Layout.preferredWidth: Layout.minimumWidth
        onClicked: root.expanded = !root.expanded

        // Fixed width so the bar does not jump when the numbers change
        TextMetrics { id: pctWidth; font: Kirigami.Theme.defaultFont; text: "100%" }
        TextMetrics { id: tempWidth; font: Kirigami.Theme.defaultFont; text: "100°" }

        component Value: PC.Label {
            horizontalAlignment: Text.AlignRight
            font.features: { "tnum": 1 }
        }

        Row {
            id: row
            anchors.centerIn: parent
            spacing: Kirigami.Units.smallSpacing
            PC.Label { text: "CPU"; opacity: 0.6 }
            Value { width: Math.ceil(pctWidth.advanceWidth); text: root.pct(cpuUsage.value) }
            Value { width: Math.ceil(tempWidth.advanceWidth); text: root.degrees(cpuTemp.value); color: root.tempColor(cpuTemp.value) }
            Item { width: Kirigami.Units.smallSpacing; height: 1 }
            PC.Label { text: "RAM"; opacity: 0.6 }
            Value { width: Math.ceil(pctWidth.advanceWidth); text: root.pct(ramUsage.value) }
        }
    }

    fullRepresentation: Item {
        Layout.minimumWidth: Kirigami.Units.gridUnit * 18
        Layout.preferredWidth: Layout.minimumWidth
        Layout.maximumWidth: Layout.minimumWidth
        Layout.minimumHeight: (details.item ? details.item.implicitHeight : Kirigami.Units.gridUnit * 10) + Kirigami.Units.largeSpacing * 2
        Layout.preferredHeight: Layout.minimumHeight
        Layout.maximumHeight: Layout.minimumHeight

        // Created on open and destroyed on close: closed, it reads nothing
        Loader {
            id: details
            anchors.fill: parent
            anchors.margins: Kirigami.Units.largeSpacing
            active: root.expanded
            sourceComponent: Details { base: root }
        }
    }
}
