import QtQuick
import QtQuick.Layouts

import org.kde.plasma.plasmoid
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: root

    preferredRepresentation: compactRepresentation

    readonly property color background: "#060F16"
    readonly property color surface: "#0B1920"
    readonly property color hover: "#123039"
    readonly property color outline: "#193A43"

    readonly property color cyan: "#25D8DF"
    readonly property color crimson: "#FF3344"
    readonly property color green: "#39E6A1"
    readonly property color amber: "#FFB773"

    readonly property color foreground: "#DCE6EA"
    readonly property color muted: "#829BA6"

    readonly property bool privacy:
        Plasmoid.configuration.privacyMode

    readonly property bool autoRefresh:
        Plasmoid.configuration.autoRefresh

    readonly property bool online:
        Plasmoid.configuration.onlineEnabled

    readonly property color statusColor:
        network.loading
            ? amber
            : network.failed
                ? crimson
                : network.available
                    ? green
                    : muted

    toolTipMainText: "IR-MB // NETWORK HUB"

    toolTipSubText: network.loading
        ? "Updating network information..."
        : network.failed
            ? "Update failed — information may be outdated"
            : network.available
                ? network.country + " (" +
                    network.countryCode + ")" +
                    (root.privacy ? "" : "\n" + network.ip)
                : "Click to open Network Hub"

    NetworkEngine {
        id: network

        enabledOnline: root.online
        automatic: root.autoRefresh
    }

    onExpandedChanged: {
        if (root.expanded &&
            root.online &&
            root.autoRefresh) {
            network.refreshOnOpen()
        }
    }


    function requestRefresh() {
        if (!root.online) {
            root.expanded = true
            return
        }

        network.refresh()
    }

    compactRepresentation: MouseArea {
        id: compact

        // IR-MB Terminal Hub Alignment
        readonly property bool showPanelText:
            network.available &&
            Plasmoid.configuration.showCountryCode

        implicitWidth: compact.showPanelText ? 76 : 36
        implicitHeight: 36

        Layout.minimumWidth: compact.showPanelText ? 66 : 24
        Layout.minimumHeight: 24
        Layout.preferredWidth: compact.showPanelText ? 76 : 36
        Layout.preferredHeight: 36

        hoverEnabled: true

        acceptedButtons:
            Qt.LeftButton | Qt.MiddleButton

        cursorShape: Qt.PointingHandCursor

        property bool wasExpanded: false

        onPressed: function(mouse) {
            wasExpanded = root.expanded
        }

        onClicked: function(mouse) {

            if (mouse.button === Qt.MiddleButton) {
                root.requestRefresh()
            } else {
                root.expanded = !wasExpanded
            }
        }

        Rectangle {
            anchors.fill: parent
            anchors.margins: 2

            radius: 9

            color: compact.containsMouse || root.expanded
                ? "#1425D8DF"
                : "transparent"

            border.width: 1

            border.color: network.failed
                ? "#45FF3344"
                : compact.containsMouse || root.expanded
                    ? "#3325D8DF"
                    : "transparent"

            Behavior on color {
                ColorAnimation {
                    duration: 150
                }
            }

            Behavior on border.color {
                ColorAnimation {
                    duration: 150
                }
            }

            Row {
                anchors.centerIn: parent

                spacing: 5

                Image {
                    anchors.verticalCenter:
                        parent.verticalCenter

                    width: Math.max(
                        0,
                        Math.min(
                            compact.height,
                            compact.width -
                                (compact.showPanelText
                                    ? countryLabel.implicitWidth + 5
                                    : 0)
                        ) * 0.86
                    )

                    height: width

                    source: "../images/network-globe.svg"

                    fillMode: Image.PreserveAspectFit

                    smooth: true
                    mipmap: true

                    scale: compact.pressed
                        ? 0.90
                        : compact.containsMouse
                            ? 1.08
                            : 1.0

                    opacity: network.loading ? 0.65 : 1.0

                    Behavior on scale {
                        NumberAnimation {
                            duration: 130
                            easing.type: Easing.OutCubic
                        }
                    }

                    Behavior on opacity {
                        NumberAnimation {
                            duration: 150
                        }
                    }
                }

                Text {
                    id: countryLabel

                    anchors.verticalCenter:
                        parent.verticalCenter

                    visible: compact.showPanelText

                    text: network.countryCode

                    textFormat: Text.PlainText

                    font.family: "Monospace"
                    font.pixelSize: 14
                    font.bold: true
                    font.letterSpacing: 0.7

                    color: network.failed
                        ? root.amber
                        : root.cyan

                    Behavior on color {
                        ColorAnimation {
                            duration: 140
                        }
                    }
                }
            }

            Rectangle {
                anchors.horizontalCenter:
                    parent.horizontalCenter

                anchors.bottom: parent.bottom
                anchors.bottomMargin: 1

                width: network.loading ? 25 : 0

                height: 2
                radius: 1

                color: root.statusColor

                Behavior on width {
                    NumberAnimation {
                        duration: 160
                    }
                }
            }
        }
    }

    fullRepresentation: Rectangle {
        id: popup

        // IR-MB Popup Alignment

        Layout.minimumWidth: 270
        Layout.preferredWidth: 290
        Layout.maximumWidth: 370

        Layout.minimumHeight: 418
        Layout.preferredHeight: 428
        Layout.maximumHeight: 500

        radius: 14

        color: root.background

        border.width: 1
        border.color: root.outline

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 14

            spacing: 6

            RowLayout {
                Layout.fillWidth: true
                Layout.preferredHeight: 46

                spacing: 11

                Image {
                    Layout.preferredWidth: 40
                    Layout.preferredHeight: 40

                    source: "../images/network-hub.svg"

                    fillMode: Image.PreserveAspectFit

                    smooth: true
                    mipmap: true
                }

                ColumnLayout {
                    Layout.fillWidth: true

                    spacing: 3

                    Text {
                        text: "NETWORK HUB"

                        color: root.foreground

                        font.family: "Google Sans"
                        font.pixelSize: 17
                        font.bold: true
                        font.letterSpacing: 1
                    }

                    Text {
                        text: "IR-MB // RED PROTOCOL"

                        color: root.crimson

                        font.family: "Monospace"
                        font.pixelSize: 10
                    }
                }

                Rectangle {
                    Layout.preferredWidth: 9
                    Layout.preferredHeight: 9

                    radius: 5

                    color: root.statusColor

                    Behavior on color {
                        ColorAnimation {
                            duration: 180
                        }
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 1

                color: root.outline
            }

            // First-use consent

            ColumnLayout {
                visible: !root.online

                Layout.fillWidth: true
                Layout.fillHeight: true

                spacing: 16

                Item {
                    Layout.fillHeight: true
                }

                Image {
                    Layout.alignment: Qt.AlignHCenter

                    Layout.preferredWidth: 75
                    Layout.preferredHeight: 75

                    source: "../images/network-hub.svg"

                    fillMode: Image.PreserveAspectFit
                }

                Text {
                    Layout.fillWidth: true

                    text: "IP GEOLOCATION"

                    horizontalAlignment:
                        Text.AlignHCenter

                    color: root.cyan

                    font.pixelSize: 17
                    font.bold: true
                }

                Text {
                    Layout.fillWidth: true

                    text:
                        "Network Hub uses ipwho.is to retrieve " +
                        "your public IP and approximate location.\n\n" +
                        "The service will receive your public IP. " +
                        "Automatic refresh is optional."

                    wrapMode: Text.WordWrap

                    horizontalAlignment:
                        Text.AlignHCenter

                    color: root.muted

                    font.pixelSize: 13
                }

                HubButton {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 42

                    label: "Enable IP Geolocation"

                    selected: true

                    onClicked: {
                        Plasmoid.configuration.onlineEnabled = true

                        Qt.callLater(function() {
                            network.refresh()
                        })
                    }
                }

                Item {
                    Layout.fillHeight: true
                }
            }

            // Country card

            Rectangle {
                visible: root.online

                Layout.fillWidth: true
                Layout.preferredHeight: 126

                color: root.surface

                radius: 12

                border.width: 1
                border.color: "#1D434D"

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 4

                    RowLayout {
                        Layout.fillWidth: true

                        spacing: 13

                        Text {
                            text: network.available
                                ? network.flag
                                : "🌐"

                            font.family: "Noto Color Emoji"
                            font.pixelSize: 39
                        }

                        ColumnLayout {
                            Layout.fillWidth: true

                            spacing: 3

                            Text {
                                Layout.fillWidth: true

                                text: network.available
                                    ? network.country
                                    : network.loading
                                        ? "Updating..."
                                        : "No data"

                                textFormat: Text.PlainText

                                elide: Text.ElideRight

                                color: root.foreground

                                font.family: "Google Sans"
                                font.pixelSize: 19
                                font.bold: true
                            }

                            Text {
                                Layout.fillWidth: true

                                text: !network.available
                                    ? "Waiting for information"
                                    : root.privacy
                                        ? "Location hidden"
                                        : network.city

                                textFormat: Text.PlainText

                                elide: Text.ElideRight

                                color: root.muted

                                font.pixelSize: 12
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 1

                        color: root.outline
                    }

                    Text {
                        text: "PUBLIC IP"

                        color: root.muted

                        font.family: "Monospace"
                        font.pixelSize: 10
                        font.letterSpacing: 1
                    }

                    Text {
                        Layout.fillWidth: true

                        text: !network.available
                            ? "—"
                            : root.privacy
                                ? "•••.•••.•••.•••"
                                : network.ip

                        textFormat: Text.PlainText

                        color: root.cyan

                        font.family: "Monospace"
                        font.pixelSize: network.ipType === "IPv6"
                            ? 11 : 17

                        font.bold: true

                        elide: Text.ElideMiddle
                    }
                }
            }

            // Network information
            ColumnLayout {
                visible: root.online
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 3

                Repeater {
                    model: [
                        {
                            label: "Country Code",
                            value: network.countryCode
                        },
                        {
                            label: "IP Version",
                            value: network.ipType
                        },
                        {
                            label: "Region",
                            value: root.privacy
                                ? "Hidden"
                                : network.region
                        },
                        {
                            label: "ISP",
                            value: root.privacy
                                ? "Hidden"
                                : network.isp
                        },
                        {
                            label: "Timezone",
                            value: root.privacy
                                ? "Hidden"
                                : network.timezone
                        }
                    ]

                    delegate: RowLayout {
                        required property var modelData

                        Layout.fillWidth: true
                        Layout.minimumHeight: 18

                        Text {
                            text: modelData.label

                            color: root.muted

                            font.family: "Google Sans"
                            font.pixelSize: 13
                        }

                        Item {
                            Layout.fillWidth: true
                        }

                        Text {
                            Layout.maximumWidth: 148

                            text: network.available
                                ? modelData.value
                                : "—"

                            textFormat: Text.PlainText

                            elide: Text.ElideRight

                            color: root.foreground

                            font.family: "Google Sans"
                            font.pixelSize: 13
                        }
                    }
                }
            }

            Rectangle {
                visible: root.online

                Layout.fillWidth: true
                Layout.preferredHeight: 1

                color: root.outline
            }

            // Controls

            RowLayout {
                visible: root.online

                Layout.fillWidth: true

                spacing: 6

                HubButton {
                    Layout.fillWidth: true

                    label: network.loading
                        ? "Wait..."
                        : "Refresh"

                    enabled: !network.loading

                    onClicked: network.refresh()
                }

                HubButton {
                    Layout.fillWidth: true

                    label: "Privacy"

                    selected: root.privacy

                    onClicked: {
                        Plasmoid.configuration.privacyMode =
                            !root.privacy
                    }
                }

                HubButton {
                    Layout.fillWidth: true

                    label: root.autoRefresh
                        ? "Smart"
                        : "Auto"

                    selected: root.autoRefresh

                    onClicked: {
                        const nextAuto = !root.autoRefresh

                        Plasmoid.configuration.autoRefresh =
                            nextAuto

                        if (nextAuto) {
                            network.refresh()
                        }
                    }
                }
            }

            // Footer

            RowLayout {
                Layout.fillWidth: true
                Layout.preferredHeight: 22

                spacing: 7

                Rectangle {
                    Layout.preferredWidth: 6
                    Layout.preferredHeight: 6

                    radius: 3

                    color: root.statusColor
                }

                Text {
                    Layout.fillWidth: true

                    text: !root.online
                        ? "OFFLINE MODE"
                        : network.loading
                            ? "UPDATING..."
                            : network.failed
                                ? network.available
                                    ? "STALE DATA"
                                    : "UPDATE FAILED"
                                : network.available
                                    ? "UPDATED " + network.lastUpdate
                                    : "READY"

                    font.family: "Monospace"
                    font.pixelSize: 10

                    color: network.failed
                        ? root.amber
                        : root.muted

                    elide: Text.ElideRight
                }

                Text {
                    visible: root.online

                    text: "DISABLE"

                    color: disableMouse.containsMouse
                        ? root.crimson
                        : root.muted

                    font.family: "Monospace"
                    font.pixelSize: 10

                    MouseArea {
                        id: disableMouse

                        anchors.fill: parent

                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor

                        onClicked: {
                            Plasmoid.configuration.autoRefresh =
                                false

                            Plasmoid.configuration.onlineEnabled =
                                false
                        }
                    }
                }

                Text {
                    text: "ARCH"

                    color: root.cyan

                    font.family: "Monospace"
                    font.pixelSize: 10
                }
            }
        }
    }
}
