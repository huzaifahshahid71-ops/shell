pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import Caelestia.Components
import Caelestia.Config
import qs.components
import qs.components.controls
import qs.components.widgets
import qs.services

Item {
    id: root

    required property Item wallpaper
    required property real absX
    required property real absY

    property real mediaScale: Config.background.desktopMedia.scale
    readonly property bool bgEnabled: Config.background.desktopMedia.background.enabled
    readonly property bool blurEnabled: bgEnabled && Config.background.desktopMedia.background.blur && !GameMode.enabled

    property real playerProgress: {
        const active = Players.active;
        if (!active || !active.length || active.length <= 0)
            return 0;
        return Math.max(0, Math.min(1, active.position / active.length));
    }

    implicitWidth: 430 * mediaScale
    implicitHeight: 150 * mediaScale

    Timer {
        running: Players.active?.isPlaying ?? false
        interval: GlobalConfig.dashboard.mediaUpdateInterval
        triggeredOnStart: true
        repeat: true
        onTriggered: Players.active?.positionChanged()
    }

    Item {
        anchors.fill: parent

        layer.enabled: Config.background.desktopMedia.shadow.enabled
        layer.effect: MultiEffect {
            shadowEnabled: true
            shadowColor: Colours.palette.m3shadow
            shadowOpacity: Config.background.desktopMedia.shadow.opacity
            shadowBlur: Config.background.desktopMedia.shadow.blur
        }

        Loader {
            anchors.fill: parent
            asynchronous: true
            active: root.blurEnabled

            sourceComponent: MultiEffect {
                source: ShaderEffectSource {
                    sourceItem: root.wallpaper
                    sourceRect: Qt.rect(root.absX, root.absY, root.width, root.height)
                }
                maskSource: backgroundPlate
                maskEnabled: true
                blurEnabled: true
                blur: 1
                blurMax: 64
                autoPaddingEnabled: false
            }
        }

        StyledRect {
            id: backgroundPlate
            anchors.fill: parent
            visible: root.bgEnabled
            radius: Tokens.rounding.extraLarge * root.mediaScale
            opacity: Config.background.desktopMedia.background.opacity
            color: Colours.palette.m3surface
            layer.enabled: root.blurEnabled
        }

        RowLayout {
            anchors.fill: parent
            anchors.margins: Tokens.padding.large * root.mediaScale
            spacing: Tokens.spacing.large * root.mediaScale

            CoverArt {
                Layout.preferredWidth: 112 * root.mediaScale
                Layout.preferredHeight: 112 * root.mediaScale
                Layout.alignment: Qt.AlignVCenter
            }

            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: Tokens.spacing.extraSmall * root.mediaScale

                StyledText {
                    Layout.fillWidth: true
                    text: (Players.active?.trackTitle ?? qsTr("Nothing playing")) || qsTr("Unknown title")
                    color: Colours.palette.m3primary
                    font: Tokens.font.title.medium
                    elide: Text.ElideRight
                    maximumLineCount: 1
                }

                StyledText {
                    Layout.fillWidth: true
                    text: (Players.active?.trackArtist ?? "") || qsTr("Unknown artist")
                    color: Colours.palette.m3onSurfaceVariant
                    font: Tokens.font.body.medium
                    elide: Text.ElideRight
                    maximumLineCount: 1
                }

                Item {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 5 * root.mediaScale

                    StyledRect {
                        anchors.fill: parent
                        radius: Tokens.rounding.full
                        color: Colours.palette.m3surfaceContainerHighest
                    }

                    StyledRect {
                        width: parent.width * root.playerProgress
                        height: parent.height
                        radius: Tokens.rounding.full
                        color: Colours.palette.m3primary

                        Behavior on width {
                            Anim { type: Anim.StandardSmall }
                        }
                    }
                }

                Item { Layout.fillHeight: true }

                ButtonRow {
                    Layout.fillWidth: true
                    spacing: Tokens.spacing.extraSmall

                    IconButton {
                        type: IconButton.Tonal
                        icon: "skip_previous"
                        isRound: true
                        shapeMorph: true
                        disabled: !Players.active?.canGoPrevious
                        onClicked: Players.active?.previous()
                    }

                    IconButton {
                        fillWidth: true
                        icon: Players.active?.isPlaying ? "pause" : "play_arrow"
                        isRound: true
                        shapeMorph: true
                        checked: Players.active?.isPlaying ?? false
                        disabled: !Players.active?.canTogglePlaying
                        onClicked: Players.active?.togglePlaying()
                    }

                    IconButton {
                        type: IconButton.Tonal
                        icon: "skip_next"
                        isRound: true
                        shapeMorph: true
                        disabled: !Players.active?.canGoNext
                        onClicked: Players.active?.next()
                    }
                }
            }
        }
    }

    Behavior on mediaScale { Anim {} }
    Behavior on implicitWidth { Anim { type: Anim.StandardSmall } }
    Behavior on implicitHeight { Anim { type: Anim.StandardSmall } }
}
