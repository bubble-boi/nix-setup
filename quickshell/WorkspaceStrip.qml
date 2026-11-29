import QtQuick
import QtQml.Models
import Quickshell.Hyprland

Row {
    id: root
    required property var monitor
    property real sideInset: 20
    property real chipGap: Style.barChipGap
    property real backgroundOffsetX: 0
    readonly property var numerals: ["I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X"]

    readonly property var workspaces: Hyprland.workspaces.values
        .filter(ws => ws.id > 0 && root.monitor !== null && ws.monitor === root.monitor)
        .sort((a, b) => a.id - b.id)
    readonly property var workspaceStates: workspaces.map(ws => ({
        workspaceId: ws.id,
        current: ws.active
    }))

    ListModel {
        id: workspaceModel
    }

    function syncWorkspaces() {
        if (!workspaceModel)
            return

        const states = workspaceStates
        for (let i = 0; i < workspaceModel.count; ++i) {
            const id = workspaceModel.get(i).workspaceId
            const state = states.find(ws => ws.workspaceId === id)
            if (state) {
                workspaceModel.setProperty(i, "current", state.current)
                workspaceModel.setProperty(i, "present", true)
            } else {
                workspaceModel.setProperty(i, "present", false)
            }
        }

        for (const state of states) {
            let i = 0
            while (i < workspaceModel.count &&
                   workspaceModel.get(i).workspaceId < state.workspaceId)
                ++i
            if (i === workspaceModel.count ||
                workspaceModel.get(i).workspaceId !== state.workspaceId) {
                workspaceModel.insert(i, {
                    workspaceId: state.workspaceId,
                    current: state.current,
                    present: true
                })
            }
        }
    }

    function removeWorkspace(id) {
        for (let i = 0; i < workspaceModel.count; ++i) {
            const entry = workspaceModel.get(i)
            if (entry.workspaceId === id && !entry.present) {
                workspaceModel.remove(i)
                return
            }
        }
    }

    onWorkspaceStatesChanged: syncWorkspaces()
    Component.onCompleted: syncWorkspaces()

    Repeater {
        model: workspaceModel

        delegate: Item {
            id: tile
            required property int workspaceId
            required property bool current
            required property bool present

            property bool initialized: false
            property real presence: initialized && present ? 1 : 0
            property real numberWidth: current ? Style.activeWorkspaceWidth : Style.workspaceWidth

            width: (numberWidth + root.chipGap) * presence
            height: root.height

            Component.onCompleted: initialized = true

            Behavior on presence {
                NumberAnimation {
                    duration: Style.fastAnimationDuration
                    easing.type: Easing.OutCubic
                }
            }

            Behavior on numberWidth {
                NumberAnimation {
                    duration: Style.fastAnimationDuration
                    easing.type: Easing.OutCubic
                }
            }

            Timer {
                interval: Style.fastAnimationDuration + Style.workspaceRemovalDelay
                running: !tile.present
                onTriggered: root.removeWorkspace(tile.workspaceId)
            }

            BarItem {
                id: workspaceItem
                parallelSides: true
                sideInset: root.sideInset
                width: sideInset + tile.numberWidth * tile.presence
                height: tile.height
                opacity: tile.presence
                visible: opacity > 0
                source: Style.panelBackground
                backgroundOffsetX: root.backgroundOffsetX + tile.x

                BarText {
                    anchors.centerIn: parent
                    text: root.numerals[tile.workspaceId - 1] ?? String(tile.workspaceId)
                    font.italic: true
                    opacity: tile.current ? 1 : 0.72

                    Behavior on opacity {
                        NumberAnimation {
                            duration: Style.fastAnimationDuration
                            easing.type: Easing.OutCubic
                        }
                    }
                }
            }
        }
    }
}
