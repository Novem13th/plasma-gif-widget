import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import QtQuick.Dialogs
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM

KCM.SimpleKCM {
    id: page

    property alias cfg_gifPath: pathField.text
    property int cfg_fillMode
    property real cfg_speed
    property alias cfg_showBackground: backgroundCheck.checked
    property alias cfg_opacity: opacitySlider.value

    property string cfg_gifPathDefault
    property int cfg_fillModeDefault
    property real cfg_speedDefault
    property bool cfg_showBackgroundDefault
    property int cfg_opacityDefault

    function urlToPath(u) {
        const s = u.toString();
        return s.startsWith("file://") ? decodeURIComponent(s.substring(7)) : s;
    }

    function folderOf(p) {
        const i = p.lastIndexOf("/");
        return i > 0 ? "file://" + p.substring(0, i) : "";
    }

    FileDialog {
        id: fileDialog
        title: i18n("Choose an animation")
        fileMode: FileDialog.OpenFile
        nameFilters: [i18n("Animations (*.gif *.webp)"), i18n("All files (*)")]
        onAccepted: pathField.text = page.urlToPath(selectedFile)
    }

    Kirigami.FormLayout {
        RowLayout {
            Kirigami.FormData.label: i18n("File:")
            Layout.fillWidth: true

            QQC2.TextField {
                id: pathField
                Layout.fillWidth: true
                Layout.minimumWidth: Kirigami.Units.gridUnit * 16
                placeholderText: i18n("/path/to/file.gif")
            }
            QQC2.Button {
                icon.name: "document-open"
                text: i18n("Browse…")
                onClicked: {
                    const f = page.folderOf(pathField.text);
                    if (f.length > 0)
                        fileDialog.currentFolder = f;
                    fileDialog.open();
                }
            }
        }

        QQC2.ComboBox {
            Kirigami.FormData.label: i18n("Scaling:")
            implicitWidth: Kirigami.Units.gridUnit * 18
            model: [
                i18n("Fit (PreserveAspectFit)"),
                i18n("Fill and crop (PreserveAspectCrop)"),
                i18n("Stretch")
            ]
            currentIndex: page.cfg_fillMode
            onActivated: index => page.cfg_fillMode = index
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Speed:")

            QQC2.Slider {
                id: speedSlider
                Layout.preferredWidth: Kirigami.Units.gridUnit * 12
                from: 0.25
                to: 4.0
                stepSize: 0.25
                snapMode: QQC2.Slider.SnapAlways
                value: page.cfg_speed
                onMoved: page.cfg_speed = value
            }
            QQC2.Label {
                text: i18n("%1×", page.cfg_speed.toFixed(2))
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Opacity:")

            QQC2.Slider {
                id: opacitySlider
                Layout.preferredWidth: Kirigami.Units.gridUnit * 12
                from: 0
                to: 100
                stepSize: 1
            }
            QQC2.Label {
                text: i18n("%1%", Math.round(opacitySlider.value))
            }
        }

        QQC2.CheckBox {
            id: backgroundCheck
            Kirigami.FormData.label: i18n("Background:")
            text: i18n("Show widget background")
        }
    }
}
