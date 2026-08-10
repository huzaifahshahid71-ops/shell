pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import Caelestia.Config
import qs.components
import qs.services

Item {
    id: root

    required property Item wallpaper
    required property real absX
    required property real absY

    property real weatherScale: Config.background.desktopWeather.scale

    readonly property bool bgEnabled: Config.background.desktopWeather.background.enabled
    readonly property bool blurEnabled: bgEnabled
        && Config.background.desktopWeather.background.blur
        && !GameMode.enabled

    readonly property var todayForecast:
        Weather.forecast && Weather.forecast.length > 0
            ? Weather.forecast[0]
            : null

    // IMPORTANT: the widget is designed at a fixed logical size and then
    // uniformly scaled. This keeps fonts/icons/spacing proportional at 0.5x,
    // 1x, 1.5x, etc instead of only shrinking the outer box.
    readonly property real designWidth: 382
    readonly property real designHeight:
        Config.background.desktopWeather.showForecast ? 238 : 132

    implicitWidth: designWidth * weatherScale
    implicitHeight: designHeight * weatherScale

    Component.onCompleted: Weather.reload()

    Item {
        id: scaler

        width: root.designWidth
        height: root.designHeight
        scale: root.weatherScale
        transformOrigin: Item.TopLeft

        layer.enabled: Config.background.desktopWeather.shadow.enabled
        layer.effect: MultiEffect {
            shadowEnabled: true
            shadowColor: Colours.palette.m3shadow
            shadowOpacity: Config.background.desktopWeather.shadow.opacity
            shadowBlur: Config.background.desktopWeather.shadow.blur
        }

        Loader {
            anchors.fill: card
            asynchronous: true
            active: root.blurEnabled

            sourceComponent: MultiEffect {
                source: ShaderEffectSource {
                    sourceItem: root.wallpaper
                    sourceRect: Qt.rect(root.absX, root.absY, root.width, root.height)
                }

                maskSource: card
                maskEnabled: true
                blurEnabled: true
                blur: 1
                blurMax: 64
                autoPaddingEnabled: false
            }
        }

        StyledRect {
            id: card

            anchors.fill: parent
            radius: Tokens.rounding.extraLarge
            visible: root.bgEnabled
            color: Colours.tPalette.m3surfaceContainer
            opacity: Config.background.desktopWeather.background.opacity
        }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 18
            spacing: 12

            RowLayout {
                Layout.fillWidth: true
                Layout.preferredHeight: 92
                spacing: 14

                Item {
                    Layout.preferredWidth: 76
                    Layout.preferredHeight: 76
                    Layout.alignment: Qt.AlignVCenter

                    StyledRect {
                        anchors.fill: parent
                        radius: width / 2
                        color: Colours.palette.m3secondaryContainer
                        opacity: root.bgEnabled ? 0.82 : 0.25
                    }

                    MaterialIcon {
                        anchors.centerIn: parent
                        text: Weather.icon
                        color: Colours.palette.m3secondary
                        fontStyle: Tokens.font.icon.builders.extraLarge.scale(2.15).build()
                        animate: true
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignVCenter
                    spacing: 2

                    StyledText {
                        Layout.fillWidth: true
                        text: Weather.city || qsTr("Loading...")
                        color: Colours.palette.m3onSurface
                        font: Tokens.font.title.builders.medium.weight(Font.DemiBold).build()
                        elide: Text.ElideRight
                    }

                    StyledText {
                        Layout.fillWidth: true
                        text: Weather.description
                        color: Colours.palette.m3onSurfaceVariant
                        font: Tokens.font.body.medium
                        elide: Text.ElideRight
                    }

                    StyledText {
                        Layout.fillWidth: true
                        visible: !Config.background.desktopWeather.showDetails
                        text: {
                            if (!root.todayForecast)
                                return qsTr("Feels like %1").arg(Weather.feelsLike);

                            return qsTr("Feels %1  •  %2 / %3")
                                .arg(Weather.feelsLike)
                                .arg(Weather.formatTemp(root.todayForecast.minTempC))
                                .arg(Weather.formatTemp(root.todayForecast.maxTempC));
                        }
                        color: Colours.palette.m3outline
                        font: Tokens.font.body.small
                        elide: Text.ElideRight
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        visible: Config.background.desktopWeather.showDetails
                        spacing: 10

                        TinyStat {
                            icon: "thermostat"
                            value: Weather.feelsLike
                        }

                        TinyStat {
                            icon: "water_drop"
                            value: Weather.humidity + "%"
                        }

                        TinyStat {
                            icon: "air"
                            value: Weather.windSpeed
                                ? Math.round(Weather.windSpeed) + " km/h"
                                : "--"
                        }
                    }
                }

                ColumnLayout {
                    Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                    spacing: 0

                    StyledText {
                        Layout.alignment: Qt.AlignRight
                        text: Weather.temp
                        color: Colours.palette.m3primary
                        font: Tokens.font.headline.builders.large.size(42).weight(Font.DemiBold).build()
                    }

                    StyledText {
                        Layout.alignment: Qt.AlignRight
                        visible: root.todayForecast !== null
                        text: root.todayForecast
                            ? qsTr("H %1  L %2")
                                .arg(Weather.formatTemp(root.todayForecast.maxTempC))
                                .arg(Weather.formatTemp(root.todayForecast.minTempC))
                            : ""
                        color: Colours.palette.m3tertiary
                        font: Tokens.font.body.small
                    }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                visible: Config.background.desktopWeather.showForecast
                spacing: 8

                StyledRect {
                    Layout.fillWidth: true
                    implicitHeight: 1
                    color: Colours.palette.m3outlineVariant
                    opacity: 0.55
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    Repeater {
                        model: Math.min(3, Weather.forecast?.length ?? 0)

                        delegate: StyledRect {
                            id: forecastCard

                            required property int index
                            readonly property var day: Weather.forecast[index]

                            Layout.fillWidth: true
                            implicitHeight: 76
                            radius: Tokens.rounding.large
                            color: Colours.tPalette.m3surfaceContainerHigh

                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                spacing: 8

                                MaterialIcon {
                                    Layout.alignment: Qt.AlignVCenter
                                    text: forecastCard.day.icon
                                    color: Colours.palette.m3secondary
                                    fontStyle: Tokens.font.icon.large
                                }

                                ColumnLayout {
                                    Layout.fillWidth: true
                                    spacing: 0

                                    StyledText {
                                        text: forecastCard.index === 0
                                            ? qsTr("Today")
                                            : new Date(forecastCard.day.date)
                                                .toLocaleDateString(Qt.locale(), "ddd")
                                        color: Colours.palette.m3onSurface
                                        font: Tokens.font.body.builders.small.weight(Font.DemiBold).build()
                                    }

                                    StyledText {
                                        text: Weather.formatTemp(forecastCard.day.maxTempC)
                                            + "  "
                                            + Weather.formatTemp(forecastCard.day.minTempC)
                                        color: Colours.palette.m3onSurfaceVariant
                                        font: Tokens.font.body.small
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    component TinyStat: RowLayout {
        id: stat

        property string icon
        property string value

        spacing: 3

        MaterialIcon {
            text: stat.icon
            color: Colours.palette.m3secondary
            fontStyle: Tokens.font.icon.small
        }

        StyledText {
            text: stat.value
            color: Colours.palette.m3onSurfaceVariant
            font: Tokens.font.body.small
        }
    }

    Behavior on weatherScale {
        Anim {}
    }

    Behavior on implicitWidth {
        Anim { type: Anim.StandardSmall }
    }

    Behavior on implicitHeight {
        Anim { type: Anim.StandardSmall }
    }
}
