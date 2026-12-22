// SPDX-FileCopyrightText: 2026 ARVV-source
// SPDX-License-Identifier: GPL-3.0-or-later
// One component: name, small usage bar, percentage and temperature (or rpm).
import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.ksysguard.sensors as Sensors
import org.kde.plasma.components as PC

RowLayout {
    id: row
    required property var base
    required property string title
    property string nameSensor: ""
    property string usage: ""
    property string temp: ""
    property string rpm: ""

    readonly property int interval: 2000
    readonly property string vendor: {
        const n = String(sName.value || "");
        if (/nvidia|geforce|rtx|gtx/i.test(n)) return "NVIDIA";
        if (/intel|uhd|iris|arc/i.test(n)) return "Intel";
        if (/amd|radeon/i.test(n)) return "AMD";
        return "";
    }

    visible: base.has(sUsage.value) || base.has(sRpm.value)
    spacing: Kirigami.Units.largeSpacing

    Sensors.Sensor { id: sName; sensorId: row.nameSensor }
    Sensors.Sensor { id: sUsage; sensorId: row.usage; updateRateLimit: row.interval }
    Sensors.Sensor { id: sTemp; sensorId: row.temp; updateRateLimit: row.interval }
    Sensors.Sensor { id: sRpm; sensorId: row.rpm; updateRateLimit: row.interval }

    PC.Label {
        text: row.vendor ? row.title + " " + row.vendor : row.title
        Layout.preferredWidth: Kirigami.Units.gridUnit * 6.5
        elide: Text.ElideRight
    }
    Rectangle {
        visible: row.usage !== ""
        Layout.fillWidth: true
        implicitHeight: 4
        radius: 2
        color: Qt.alpha(Kirigami.Theme.textColor, 0.15)
        Rectangle {
            height: parent.height
            radius: 2
            width: parent.width * Math.max(0, Math.min(100, sUsage.value || 0)) / 100
            color: Kirigami.Theme.highlightColor
        }
    }
    PC.Label {
        visible: row.usage !== ""
        text: row.base.pct(sUsage.value)
        horizontalAlignment: Text.AlignRight
        font.features: { "tnum": 1 }
        Layout.preferredWidth: Kirigami.Units.gridUnit * 2.2
    }
    PC.Label {
        visible: row.usage !== ""
        text: row.temp && sTemp.value > 0 ? row.base.degrees(sTemp.value) : ""
        color: row.base.tempColor(sTemp.value)
        horizontalAlignment: Text.AlignRight
        font.features: { "tnum": 1 }
        Layout.preferredWidth: Kirigami.Units.gridUnit * 2
    }
    PC.Label {
        visible: row.rpm !== ""
        text: i18n("%1 rpm", Math.round(sRpm.value || 0))
        horizontalAlignment: Text.AlignRight
        font.features: { "tnum": 1 }
        Layout.fillWidth: true
    }
}
