import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.components as PlasmaComponents
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: root

    readonly property string gifPath: (Plasmoid.configuration.gifPath || "").trim()
    readonly property bool hasPath: gifPath.length > 0

    preferredRepresentation: fullRepresentation
    Plasmoid.backgroundHints: Plasmoid.configuration.showBackground
        ? PlasmaCore.Types.DefaultBackground
        : PlasmaCore.Types.NoBackground

    // Turns a local path (or an existing URL) into a URL for AnimatedImage.
    function toUrl(p) {
        if (p.length === 0)
            return "";
        if (/^[a-z][a-z0-9+.-]*:/i.test(p))
            return p;
        return "file://" + p.split("/").map(encodeURIComponent).join("/");
    }

    function fillModeFor(i) {
        switch (i) {
        case 1: return Image.PreserveAspectCrop;
        case 2: return Image.Stretch;
        default: return Image.PreserveAspectFit;
        }
    }

    fullRepresentation: Item {
        Layout.preferredWidth: 300
        Layout.preferredHeight: 300
        Layout.minimumWidth: Kirigami.Units.gridUnit * 3
        Layout.minimumHeight: Kirigami.Units.gridUnit * 3

        AnimatedImage {
            id: gif
            anchors.fill: parent
            visible: root.hasPath && status === Image.Ready
            source: root.toUrl(root.gifPath)
            fillMode: root.fillModeFor(Plasmoid.configuration.fillMode)
            speed: Math.max(0.25, Math.min(4.0, Plasmoid.configuration.speed))
            opacity: Plasmoid.configuration.opacity / 100
            playing: true
            cache: false
            asynchronous: true
            smooth: true
            mipmap: true
            clip: fillMode === Image.PreserveAspectCrop
        }

        PlasmaComponents.BusyIndicator {
            anchors.centerIn: parent
            visible: root.hasPath && gif.status === Image.Loading
            running: visible
        }

        ColumnLayout {
            anchors.centerIn: parent
            width: parent.width - Kirigami.Units.largeSpacing * 2
            visible: !root.hasPath || gif.status === Image.Error
            spacing: Kirigami.Units.smallSpacing

            Kirigami.Icon {
                Layout.alignment: Qt.AlignHCenter
                Layout.preferredWidth: Kirigami.Units.iconSizes.large
                Layout.preferredHeight: Kirigami.Units.iconSizes.large
                source: root.hasPath ? "image-missing" : "image-gif"
            }

            PlasmaComponents.Label {
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.Wrap
                text: root.hasPath
                    ? i18n("Could not load:\n%1", root.gifPath)
                    : i18n("Choose a GIF in the settings")
            }

            PlasmaComponents.Button {
                Layout.alignment: Qt.AlignHCenter
                icon.name: "configure"
                text: i18n("Configure…")
                onClicked: Plasmoid.internalAction("configure").trigger()
            }
        }
    }
}
