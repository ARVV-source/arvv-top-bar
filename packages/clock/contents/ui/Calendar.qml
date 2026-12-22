// SPDX-FileCopyrightText: 2026 ARVV-source
// SPDX-License-Identifier: GPL-3.0-or-later
// One month calendar. The week starts on Monday.
import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.plasma.components as PC

Item {
    id: calendar

    required property date today
    required property var appLocale
    property bool isOpen: false
    property int offset: 0 // months from the current one

    readonly property date firstDay: new Date(today.getFullYear(), today.getMonth() + offset, 1)
    readonly property int blanks: (firstDay.getDay() + 6) % 7
    readonly property int cellSize: Kirigami.Units.gridUnit * 2

    onIsOpenChanged: if (isOpen) offset = 0

    Layout.minimumWidth: column.implicitWidth + Kirigami.Units.largeSpacing * 2
    Layout.minimumHeight: column.implicitHeight + Kirigami.Units.largeSpacing * 2
    Layout.preferredWidth: Layout.minimumWidth
    Layout.preferredHeight: Layout.minimumHeight
    Layout.maximumWidth: Layout.minimumWidth
    Layout.maximumHeight: Layout.minimumHeight

    ColumnLayout {
        id: column
        anchors.centerIn: parent
        spacing: Kirigami.Units.smallSpacing

        RowLayout {
            Layout.fillWidth: true
            PC.ToolButton {
                icon.name: "go-previous-symbolic"
                Accessible.name: i18n("Previous month")
                onClicked: calendar.offset--
            }
            PC.Label {
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignHCenter
                font.weight: Font.DemiBold
                text: calendar.appLocale.toString(calendar.firstDay, "MMMM yyyy")
            }
            PC.ToolButton {
                icon.name: "go-next-symbolic"
                Accessible.name: i18n("Next month")
                onClicked: calendar.offset++
            }
        }

        Grid {
            columns: 7
            Repeater {
                model: [i18nc("Monday, one letter", "M"), i18nc("Tuesday, one letter", "T"),
                        i18nc("Wednesday, one letter", "W"), i18nc("Thursday, one letter", "T"),
                        i18nc("Friday, one letter", "F"), i18nc("Saturday, one letter", "S"),
                        i18nc("Sunday, one letter", "S")]
                PC.Label {
                    required property string modelData
                    width: calendar.cellSize
                    height: calendar.cellSize
                    text: modelData
                    opacity: 0.6
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
            }
            Repeater {
                model: 42
                Rectangle {
                    id: day
                    required property int index
                    readonly property date cellDate: new Date(calendar.firstDay.getFullYear(), calendar.firstDay.getMonth(), index - calendar.blanks + 1)
                    readonly property bool isToday: cellDate.toDateString() === calendar.today.toDateString()
                    width: calendar.cellSize
                    height: calendar.cellSize
                    radius: Kirigami.Units.cornerRadius
                    color: isToday ? Kirigami.Theme.highlightColor : "transparent"
                    PC.Label {
                        anchors.centerIn: parent
                        text: day.cellDate.getDate()
                        opacity: day.cellDate.getMonth() === calendar.firstDay.getMonth() ? 1 : 0.35
                        color: day.isToday ? Kirigami.Theme.highlightedTextColor : Kirigami.Theme.textColor
                        font.weight: day.isToday ? Font.Bold : Font.Normal
                    }
                }
            }
        }
    }
}
