import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Services.Mpris
import Quickshell.Services.UPower
import Quickshell.Services.Pipewire

Scope {
    id: root
    readonly property var player: Mpris.players.values.find(p => p.isPlaying) || null
    readonly property string username: Quickshell.env("USER")
        || Quickshell.env("LOGNAME") || (Quickshell.env("HOME") || "").split("/").pop()
    readonly property string track: player
        ? [player.trackTitle, player.trackArtist].filter(Boolean).join("  —  ")
        : "Hi, " + username
    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink, Pipewire.defaultAudioSource].filter(node => node != null)
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
    Variants {
        model: Quickshell.screens
        PanelWindow {
            id: panel
            required property var modelData
            readonly property real chipGap: Style.barChipGap
            readonly property var monitor: Hyprland.monitorFor(screen)
            screen: modelData
            WlrLayershell.namespace: "quickshell:topbar"
            WlrLayershell.layer: WlrLayer.Top
            anchors { top: true; left: true; right: true }
            implicitHeight: Style.barHeight
            exclusiveZone: Style.barHeight
            color: Style.transparentColor
            focusable: false
            mask: Region {}

            BarItem {
                id: dateItem
                anchors.left: parent.left
                anchors.top: parent.top
                width: dateText.implicitWidth + Style.barTextPadding
                flushLeft: true
                height: parent.height
                source: Style.panelBackground
                BarText {
                    id: dateText
                    anchors.centerIn: parent
                    anchors.horizontalCenterOffset: -Style.barEdgeTextOffset
                    text: Qt.formatDateTime(clock.date, "ddd, MMM d hh:mm")
                }
            }
            WorkspaceStrip {
                id: workspaceRow
                monitor: panel.monitor
                sideInset: dateItem.sideInset
                chipGap: panel.chipGap
                backgroundOffsetX: x - dateItem.x
                anchors.left: dateItem.right
                anchors.leftMargin: chipGap - dateItem.sideInset
                anchors.top: parent.top
                height: parent.height
            }

            MediaItem {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                readonly property real leftEnd: dateItem.width + workspaceRow.width
                maxWidth: Math.max(0, Math.min(
                    Style.mediaMaxWidth, parent.width * Style.mediaMaxWidthRatio,
                    parent.width - 2 * (leftEnd + 4), 2 * audioRow.x - parent.width - 8))
                height: parent.height
                playing: root.player !== null
                track: root.track
            }

            Row {
                id: audioRow
                readonly property real slope: batteryItem.effectiveSideInset
                anchors.right: batteryItem.left
                anchors.rightMargin: panel.chipGap - slope
                anchors.top: parent.top
                height: parent.height
                spacing: panel.chipGap - slope

                Repeater {
                    model: 2

                    delegate: BarItem {
                        id: audioItem
                        required property int index
                        readonly property var node: index === 1 ? Pipewire.defaultAudioSource : Pipewire.defaultAudioSink
                        readonly property var audio: node ? node.audio : null
                        parallelSides: true
                        reverseSlope: true
                        sideInset: audioRow.slope
                        width: batteryItem.width + audioRow.slope / 2
                        height: audioRow.height
                        source: Style.panelBackground
                        backgroundOffsetX: x

                        BarText {
                            anchors.centerIn: parent
                            text: audioItem.audio
                                ? Math.round(audioItem.audio.volume * 100) + "%"
                                : "—%"
                        }
                    }
                }
            }

            BarItem {
                id: batteryItem
                backgroundOffsetX: x - audioRow.x
                anchors.right: parent.right
                anchors.top: parent.top
                width: batteryText.implicitWidth + Style.barTextPadding
                flushRight: true
                height: parent.height
                source: Style.panelBackground
                BarText {
                    id: batteryText
                    anchors.centerIn: parent
                    anchors.horizontalCenterOffset: Style.barEdgeTextOffset
                    text: UPower.displayDevice && UPower.displayDevice.ready
                        ? Math.round(UPower.displayDevice.percentage * 100) + "%"
                        : "—%"
                }
            }
        }
    }
}
