// SPDX-FileCopyrightText: 2026 ARVV-source
// SPDX-License-Identifier: GPL-3.0-or-later
// List of components. Whatever your computer does not have is not shown.
// To see your sensor names: kstatsviewer --list
import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

ColumnLayout {
    id: list
    required property var base
    spacing: Kirigami.Units.largeSpacing

    SensorRow { base: list.base; title: "CPU"; usage: "cpu/all/usage"; temp: "cpu/all/averageTemperature" }
    SensorRow { base: list.base; title: "RAM"; usage: "memory/physical/usedPercent" }
    SensorRow { base: list.base; title: "GPU"; nameSensor: "gpu/gpu0/name"; usage: "gpu/gpu0/usage"; temp: "gpu/gpu0/temperature" }
    SensorRow { base: list.base; title: "GPU"; nameSensor: "gpu/gpu1/name"; usage: "gpu/gpu1/usage"; temp: "gpu/gpu1/temperature" }
    SensorRow { base: list.base; title: i18n("Disk"); usage: "disk/all/usedPercent" }
    SensorRow { base: list.base; title: i18n("CPU fan"); rpm: "lmsensors/asus-isa-0000/fan1" }
    SensorRow { base: list.base; title: i18n("GPU fan"); rpm: "lmsensors/asus-isa-0000/fan2" }
    Item { Layout.fillHeight: true }
}
