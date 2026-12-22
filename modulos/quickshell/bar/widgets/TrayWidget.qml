// TrayWidget.qml
import QtQuick
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.SystemTray
import qs.theme


Row {
	id: root

	spacing: 6

	// de izquierda a derecha; lo que no esté en la lista va al final
	readonly property var orden: ["nm-applet", "blueman", "youtube-music", "zapzap"]

	function rango(item) {
		const texto = (item.id + " " + item.title).toLowerCase();
		const i = orden.findIndex(n => texto.includes(n));
		return i < 0 ? orden.length : i;
	}

	Repeater {
		model: ScriptModel {
			values: [...SystemTray.items.values]
				.sort((a, b) => root.rango(a) - root.rango(b))
				.slice(0, 6)
		}

		Rectangle {
			id: box
			required property SystemTrayItem modelData

			Component.onCompleted: console.log("tray:", modelData.id, "|", modelData.title)
			implicitWidth: 24
			implicitHeight: 20
			radius: 4
			color: area.containsMouse ? Theme.surfaceHover : Theme.surface

			IconImage {
				anchors.centerIn: parent
				implicitSize: 14
				source: box.modelData.icon
			}

			MouseArea {
				id: area
				anchors.fill: parent
				acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton
				hoverEnabled: true

				onClicked: event => {
					if (event.button === Qt.LeftButton) {
						box.modelData.activate();
					} else if (event.button === Qt.MiddleButton) {
						box.modelData.secondaryActivate();
					} else if (box.modelData.hasMenu) {
						menu.open();
					}
				}
			}

			QsMenuAnchor {
				id: menu
				menu: box.modelData.menu
				anchor.item: box
				anchor.edges: Edges.Bottom
				anchor.gravity: Edges.Bottom
			}
		}
	}
}
