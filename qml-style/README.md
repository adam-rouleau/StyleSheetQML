# `style` — Module de Design System QML

Module QML autonome (`style 1.0`) basé sur `QT_QUICK_CONTROLS_STYLE=Basic` pour Qt 6.9+, regroupant un singleton `Theme` et 20 composants UI prêts à l'emploi (cartes avec ombre portée, contrôles stylisés, indicateurs d'état, barre d'onglets et typographie).

Pour la philosophie de développement, le catalogue complet des composants et la référence des jetons, consulter [**docs/DESIGN_PHILOSOPHY.md**](docs/DESIGN_PHILOSOPHY.md).

---

## Prérequis

* **Qt 6.9+** (testé sous **Qt 6.12**) — requis par `RectangularShadow` (`QtQuick.Effects`) dans `Card.qml`.
* Composants Qt : `Quick`, `QuickControls2`, `QuickEffects`, `Qml`.
* **CMake 3.24+** (si intégré via `FetchContent` ou sous-module).

---

## Intégration dans un projet Qt 6

### Étape 1 — Ajouter le module au projet

#### Option A : CMake `FetchContent` (recommandé)

```cmake
include(FetchContent)

FetchContent_Declare(
    qml_style
    GIT_REPOSITORY <URL_DU_REPO_QML_STYLE>
    GIT_TAG        v1.0.0
)
FetchContent_MakeAvailable(qml_style)

target_link_libraries(${PROJECT_NAME} PRIVATE qml_styleplugin)
```

#### Option B : Sous-module Git

```bash
git submodule add <URL_DU_REPO_QML_STYLE> external/qml-style
```

Dans `CMakeLists.txt` :

```cmake
add_subdirectory(external/qml-style)
target_link_libraries(${PROJECT_NAME} PRIVATE qml_styleplugin)
```

#### Option C : Intégration QRC directe (sans `qt_add_qml_module`)

Copier le dossier `style/` et le fichier `style.qrc` dans le projet, puis ajouter `style.qrc` aux sources de `qt_add_executable(...)`.
Le préfixe `/qt/qml` étant utilisé dans `style.qrc`, Qt 6.5+ résout automatiquement `import style 1.0`. Si vous utilisez un autre préfixe QRC (par exemple `qrc:/view/Components/style`), ajoutez dans `main.cpp` :

```cpp
engine.addImportPath("qrc:/view/Components");
```

---

### Étape 2 — Forcer le style `Basic` dans `main.cpp`

Avant de créer `QGuiApplication`, forcez `QT_QUICK_CONTROLS_STYLE=Basic` pour garantir un rendu homogène sous Windows (y compris en mode sombre) et éviter la dépendance à Material :

```cpp
#include <QGuiApplication>
#include <QQmlApplicationEngine>

int main(int argc, char *argv[])
{
    qputenv("QT_QUICK_CONTROLS_STYLE", QByteArray("Basic"));

    QGuiApplication app(argc, argv);
    QQmlApplicationEngine engine;
    // ...
    return app.exec();
}
```

---

### Étape 3 — Utiliser dans vos fichiers QML

```qml
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import style 1.0

ApplicationWindow {
    visible: true
    width: 640
    height: 480
    color: Theme.background

    PageContainer {
        anchors.fill: parent

        Card {
            width: parent.width

            CardHeader {
                title: "État du système"
                subtitle: "Télémétrie temps réel"
            }

            SpacedRow {
                StatusCheckBox {
                    text: "Liaison active"
                    active: true
                    okState: true
                }

                Column {
                    MetricLabel { text: "TENSION" }
                    MetricValue { text: "402.4 V" }
                }
            }

            StyledButton {
                text: "Action principale"
                onClicked: console.log("Cliqué")
            }
        }
    }
}
```

---

## Structure du dépôt

```text
.
├── CMakeLists.txt
├── README.md
├── style.qrc
├── docs/
│   └── DESIGN_PHILOSOPHY.md
└── style/
    ├── CMakeLists.txt
    ├── qmldir
    ├── Theme.qml
    └── *.qml (20 composants)
```
