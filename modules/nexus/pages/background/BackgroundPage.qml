import QtQuick.Layouts
import Caelestia.Config
import qs.modules.nexus.common

PageBase {
    id: root

    title: qsTr("Background elements")

    ColumnLayout {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        width: root.cappedWidth
        spacing: Tokens.spacing.extraSmall / 2

        NavRow {
            first: true
            icon: "schedule"
            text: qsTr("Desktop clock")
            subtext: Config.background.desktopClock.enabled ? qsTr("Enabled") : qsTr("Disabled")
            onClicked: root.nState.openSubPage(1)
        }

        NavRow {
            icon: "lyrics"
            text: qsTr("Desktop lyrics")
            subtext: Config.background.desktopLyrics.enabled ? qsTr("Enabled") : qsTr("Disabled")
            onClicked: root.nState.openSubPage(2)
        }

        NavRow {
            icon: "music_note"
            text: qsTr("Desktop media")
            subtext: Config.background.desktopMedia.enabled ? qsTr("Enabled") : qsTr("Disabled")
            onClicked: root.nState.openSubPage(3)
        }

        NavRow {
            icon: "partly_cloudy_day"
            text: qsTr("Desktop weather")
            subtext: Config.background.desktopWeather.enabled ? qsTr("Enabled") : qsTr("Disabled")
            onClicked: root.nState.openSubPage(4)
        }

        NavRow {
            icon: "equalizer"
            text: qsTr("Background visualiser")
            subtext: Config.background.visualiser.enabled ? qsTr("Enabled") : qsTr("Disabled")
            onClicked: root.nState.openSubPage(5)
        }

        NavRow {
            last: true
            icon: "pets"
            text: qsTr("Shimeji characters")
            subtext: Config.shimeji.enabled ? qsTr("Enabled") : qsTr("Disabled")
            onClicked: root.nState.openSubPage(6)
        }
    }
}
