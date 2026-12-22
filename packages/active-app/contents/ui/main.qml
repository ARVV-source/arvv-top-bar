// SPDX-FileCopyrightText: 2026 ARVV-source
// SPDX-License-Identifier: GPL-3.0-or-later
// Shows the name of the active app. With no active window, shows nothing.
import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.plasma.components as PC
import org.kde.plasma.plasmoid
import org.kde.taskmanager as TaskManager

PlasmoidItem {
    id: root

    property string appName: ""

    function refresh() {
        const i = tasks.activeTask;
        appName = i.valid ? (tasks.data(i, TaskManager.AbstractTasksModel.AppName) || "") : "";
    }

    TaskManager.TasksModel {
        id: tasks
        groupMode: TaskManager.TasksModel.GroupDisabled
        onActiveTaskChanged: root.refresh()
        Component.onCompleted: root.refresh()
    }

    preferredRepresentation: fullRepresentation
    fullRepresentation: PC.Label {
        text: root.appName
        textFormat: Text.PlainText
        font.weight: Font.DemiBold
        elide: Text.ElideRight
        verticalAlignment: Text.AlignVCenter
        leftPadding: Kirigami.Units.smallSpacing
        Layout.minimumWidth: 0
        Layout.preferredWidth: implicitWidth
        Layout.maximumWidth: Kirigami.Units.gridUnit * 14
    }
}
