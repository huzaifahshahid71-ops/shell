import QtQuick
import QtQuick.Layouts
import Caelestia.Config
import qs.components.controls
import qs.modules.nexus.common

PageBase {
    id: root

    title: qsTr("Desktop weather")
    isSubPage: true

    readonly property list<string> positionValues: [
        "top-left", "top-center", "top-right",
        "middle-left", "middle-center", "middle-right",
        "bottom-left", "bottom-center", "bottom-right"
    ]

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

        SectionHeader {
            first: true
            text: qsTr("General")
        }

        ToggleRow {
            first: true
            Layout.fillWidth: true
            text: qsTr("Enable desktop weather")
            checked: Config.background.desktopWeather.enabled
            onToggled: GlobalConfig.background.desktopWeather.enabled = checked
        }

        ToggleRow {
            Layout.topMargin: Tokens.spacing.extraSmall / 2 - parent.spacing
            Layout.fillWidth: true
            text: qsTr("Show weather details")
            subtext: qsTr("Feels-like temperature, humidity and wind")
            checked: Config.background.desktopWeather.showDetails
            onToggled: GlobalConfig.background.desktopWeather.showDetails = checked
            enabled: Config.background.desktopWeather.enabled
        }

        ToggleRow {
            Layout.topMargin: Tokens.spacing.extraSmall / 2 - parent.spacing
            last: true
            Layout.fillWidth: true
            text: qsTr("Show forecast")
            subtext: qsTr("Display a compact 3-day forecast")
            checked: Config.background.desktopWeather.showForecast
            onToggled: GlobalConfig.background.desktopWeather.showForecast = checked
            enabled: Config.background.desktopWeather.enabled
        }

        SectionHeader {
            text: qsTr("Appearance")
        }

        SelectRow {
            first: true
            Layout.fillWidth: true
            label: qsTr("Position")
            menuItems: root.positionItems
            active: root.positionItems[root.positionValues.indexOf(Config.background.desktopWeather.position)] ?? root.positionItems[0]

            onSelected: item => {
                const idx = root.positionItems.indexOf(item);
                if (idx !== -1)
                    GlobalConfig.background.desktopWeather.position = root.positionValues[idx];
            }
        }

        SliderRow {
            Layout.topMargin: Tokens.spacing.extraSmall / 2 - parent.spacing
            last: true
            Layout.fillWidth: true
            label: qsTr("Scale")
            value: (Config.background.desktopWeather.scale - 0.5) / 2.5
            valueLabel: (0.5 + value * 2.5).toFixed(1) + "x"
            onMoved: v => GlobalConfig.background.desktopWeather.scale = 0.5 + v * 2.5
        }

        SectionHeader {
            text: qsTr("Background")
        }

        ToggleRow {
            first: true
            Layout.fillWidth: true
            text: qsTr("Enable background")
            checked: Config.background.desktopWeather.background.enabled
            onToggled: GlobalConfig.background.desktopWeather.background.enabled = checked
        }

        SliderRow {
            Layout.topMargin: Tokens.spacing.extraSmall / 2 - parent.spacing
            Layout.fillWidth: true
            label: qsTr("Opacity")
            value: Config.background.desktopWeather.background.opacity
            valueLabel: Math.round(value * 100) + "%"
            onMoved: v => GlobalConfig.background.desktopWeather.background.opacity = v
            enabled: Config.background.desktopWeather.background.enabled
        }

        ToggleRow {
            Layout.topMargin: Tokens.spacing.extraSmall / 2 - parent.spacing
            last: true
            Layout.fillWidth: true
            text: qsTr("Blur")
            checked: Config.background.desktopWeather.background.blur
            onToggled: GlobalConfig.background.desktopWeather.background.blur = checked
            enabled: Config.background.desktopWeather.background.enabled
        }

        SectionHeader {
            text: qsTr("Shadow")
        }

        ToggleRow {
            first: true
            Layout.fillWidth: true
            text: qsTr("Enable shadow")
            checked: Config.background.desktopWeather.shadow.enabled
            onToggled: GlobalConfig.background.desktopWeather.shadow.enabled = checked
        }

        SliderRow {
            Layout.topMargin: Tokens.spacing.extraSmall / 2 - parent.spacing
            Layout.fillWidth: true
            label: qsTr("Opacity")
            value: Config.background.desktopWeather.shadow.opacity
            valueLabel: Math.round(value * 100) + "%"
            onMoved: v => GlobalConfig.background.desktopWeather.shadow.opacity = v
            enabled: Config.background.desktopWeather.shadow.enabled
        }

        SliderRow {
            Layout.topMargin: Tokens.spacing.extraSmall / 2 - parent.spacing
            last: true
            Layout.fillWidth: true
            label: qsTr("Blur strength")
            value: Config.background.desktopWeather.shadow.blur / 2.0
            valueLabel: (value * 2.0).toFixed(1)
            onMoved: v => GlobalConfig.background.desktopWeather.shadow.blur = v * 2.0
            enabled: Config.background.desktopWeather.shadow.enabled
        }
    }
}
