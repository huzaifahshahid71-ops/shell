import QtQuick
import QtQuick.Layouts
import Caelestia.Config
import qs.components.controls
import qs.modules.nexus.common

PageBase {
    id: root
    title: qsTr("Desktop media")
    isSubPage: true

    readonly property list<string> positionValues: ["top-left", "top-center", "top-right", "middle-left", "middle-center", "middle-right", "bottom-left", "bottom-center", "bottom-right"]
    readonly property list<MenuItem> positionItems: [
        MenuItem { text: qsTr("Top Left") },
        MenuItem { text: qsTr("Top Center") },
        MenuItem { text: qsTr("Top Right") },
        MenuItem { text: qsTr("Middle Left") },
        MenuItem { text: qsTr("Middle Center") },
        MenuItem { text: qsTr("Middle Right") },
        MenuItem { text: qsTr("Bottom Left") },
        MenuItem { text: qsTr("Bottom Center") },
        MenuItem { text: qsTr("Bottom Right") }
    ]

    ColumnLayout {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        width: root.cappedWidth
        spacing: Tokens.spacing.extraSmall / 2

        SectionHeader { first: true; text: qsTr("General") }

        ToggleRow {
            first: true
            last: true
            Layout.fillWidth: true
            text: qsTr("Enable desktop media")
            checked: Config.background.desktopMedia.enabled
            onToggled: GlobalConfig.background.desktopMedia.enabled = checked
        }

        SectionHeader { text: qsTr("Appearance") }

        SelectRow {
            first: true
            Layout.fillWidth: true
            label: qsTr("Position")
            menuItems: root.positionItems
            active: root.positionItems[root.positionValues.indexOf(Config.background.desktopMedia.position)] ?? root.positionItems[6]
            onSelected: item => {
                let idx = root.positionItems.indexOf(item);
                if (idx !== -1)
                    GlobalConfig.background.desktopMedia.position = root.positionValues[idx];
            }
        }

        SliderRow {
            Layout.topMargin: Tokens.spacing.extraSmall / 2 - parent.spacing
            last: true
            Layout.fillWidth: true
            label: qsTr("Scale")
            value: (Config.background.desktopMedia.scale - 0.5) / 2.5
            valueLabel: (0.5 + value * 2.5).toFixed(1) + "x"
            onMoved: v => GlobalConfig.background.desktopMedia.scale = 0.5 + v * 2.5
        }

        SectionHeader { text: qsTr("Background") }

        ToggleRow {
            first: true
            Layout.fillWidth: true
            text: qsTr("Enable background")
            checked: Config.background.desktopMedia.background.enabled
            onToggled: GlobalConfig.background.desktopMedia.background.enabled = checked
        }

        SliderRow {
            Layout.topMargin: Tokens.spacing.extraSmall / 2 - parent.spacing
            Layout.fillWidth: true
            label: qsTr("Opacity")
            value: Config.background.desktopMedia.background.opacity
            valueLabel: Math.round(value * 100) + "%"
            onMoved: v => GlobalConfig.background.desktopMedia.background.opacity = v
            enabled: Config.background.desktopMedia.background.enabled
        }

        ToggleRow {
            Layout.topMargin: Tokens.spacing.extraSmall / 2 - parent.spacing
            last: true
            Layout.fillWidth: true
            text: qsTr("Blur")
            checked: Config.background.desktopMedia.background.blur
            onToggled: GlobalConfig.background.desktopMedia.background.blur = checked
            enabled: Config.background.desktopMedia.background.enabled
        }

        SectionHeader { text: qsTr("Shadow") }

        ToggleRow {
            first: true
            Layout.fillWidth: true
            text: qsTr("Enable shadow")
            checked: Config.background.desktopMedia.shadow.enabled
            onToggled: GlobalConfig.background.desktopMedia.shadow.enabled = checked
        }

        SliderRow {
            Layout.topMargin: Tokens.spacing.extraSmall / 2 - parent.spacing
            Layout.fillWidth: true
            label: qsTr("Opacity")
            value: Config.background.desktopMedia.shadow.opacity
            valueLabel: Math.round(value * 100) + "%"
            onMoved: v => GlobalConfig.background.desktopMedia.shadow.opacity = v
            enabled: Config.background.desktopMedia.shadow.enabled
        }

        SliderRow {
            Layout.topMargin: Tokens.spacing.extraSmall / 2 - parent.spacing
            last: true
            Layout.fillWidth: true
            label: qsTr("Blur strength")
            value: Config.background.desktopMedia.shadow.blur / 2.0
            valueLabel: (value * 2.0).toFixed(1)
            onMoved: v => GlobalConfig.background.desktopMedia.shadow.blur = v * 2.0
            enabled: Config.background.desktopMedia.shadow.enabled
        }
    }
}
