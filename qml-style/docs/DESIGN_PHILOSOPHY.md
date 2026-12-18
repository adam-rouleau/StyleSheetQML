# Philosophie de Développement & Architecture QML — Module `style`

Document de référence du système de design QML **`style`** (`QT_QUICK_CONTROLS_STYLE=Basic`), conçu pour offrir une interface sombre, cohérente et réutilisable entre plusieurs applications Qt 6 sans dépendre d'un thème système ou de `QtQuick.Controls.Material`.

---

## 1. Principes directeurs

1. **Style `Basic` + Design System centralisé (`Theme.qml`)**
   * L'application hôte force `QT_QUICK_CONTROLS_STYLE=Basic` dans `main.cpp` avant d'instancier `QGuiApplication` afin d'éviter la dépendance à `QtQuick.Controls.Material` et de garantir un rendu identique sur toutes les plateformes (notamment Windows en mode sombre ou clair).
   * **100 % des jetons visuels** (couleurs, rayons, espacements, dimensions de contrôles, ombres et tailles de police) sont centralisés dans le singleton [`Theme.qml`](../style/Theme.qml), déclaré via `module style` dans [`qmldir`](../style/qmldir).
   * Chaque composant interne de `style/` importe `"."` afin de résoudre le singleton `Theme` de manière fiable, quel que soit le mode d'intégration (`qt_add_qml_module` ou `QRC`).

2. **Vues métier neutres et règle « zéro couleur en dur »**
   * Les vues applicatives s'assemblent uniquement à partir des primitives du module (`PageContainer`, `Card`, `CardHeader`, `SpacedCol`, `SpacedRow`, `MetricLabel`, `MetricValue`, `Styled*`, `StatusCheckBox`).
   * Aucune couleur hexadécimale, marge arbitraire ou taille de police brute ne doit être codée en dur dans les vues métier : toute valeur visuelle passe par `Theme.*`.

3. **Autonomie complète du module**
   * Le module `style` ne contient aucune logique métier ni aucune dépendance C++ ou ressource externe (icônes, polices). Les icônes restent côté application et sont transmises aux composants via `url` (ex. `CardHeader.iconSource`).

---

## 2. Prérequis techniques

* **Qt 6.9+** (testé sous **Qt 6.12**) : requis par `RectangularShadow` dans `QtQuick.Effects` utilisé par [`Card.qml`](../style/Card.qml).
* **Modules Qt requis** :
  * `Qt6::Quick`
  * `Qt6::QuickControls2`
  * `Qt6::QuickEffects`
  * `Qt6::Qml`
* **Configuration obligatoire au démarrage C++** :
  ```cpp
  qputenv("QT_QUICK_CONTROLS_STYLE", QByteArray("Basic"));
  ```

---

## 3. Catalogue des composants (`module style 1.0`)

### Thème
| Composant | Rôle |
| :--- | :--- |
| `Theme` *(singleton)* | Ensemble des jetons de couleurs, espacements, rayons, dimensions de contrôles et typographie (`pragma Singleton`). |

### Conteneurs & Layout
| Composant | Base Qt | Rôle & propriétés clés |
| :--- | :--- | :--- |
| `PageContainer` | `Page` | Conteneur de page avec fond `Theme.background` et padding `Theme.padding`. |
| `Card` | `Pane` | Carte avec ombre portée (`RectangularShadow`), fond `Theme.surface`, et `ColumnLayout` intégré (`default property alias content`). Propriétés : `cardPadding` (`Theme.padding`), `alertActive` (`bool` — bordure `Theme.error` + pulsation de couleur). |
| `CardHeader` | `RowLayout` | En-tête de carte avec icône optionnelle, titre et sous-titre optionnel. Propriétés : `title`, `subtitle`, `iconSource` (`url`). |
| `StyledGroupBox` | `GroupBox` | Groupe encadré (`Theme.border`) avec bordure positionnée proprement sous le titre (`MetricLabel`). |
| `StyledPopup` | `Popup` | Fenêtre modale avec assombrissement (`dim: true`), fond `Theme.surface` et bordure `Theme.border`. |
| `SpacedCol` | `Column` | Colonne verticale avec `spacing: Theme.spacing`. |
| `SpacedRow` | `Row` | Ligne horizontale avec `spacing: Theme.spacing`. |

### Navigation & Barres d'outils
| Composant | Base Qt | Rôle & propriétés clés |
| :--- | :--- | :--- |
| `StyledTabBar` | `TabBar` | Barre d'onglets compacte à fond transparent (`spacing: Theme.spacingSmall`, `clip: true`). |
| `SpacedTabButton` | `TabButton` | Bouton d'onglet stylisé (`Theme.mainColor` quand actif). Propriété : `alertActive` (`bool` — pastille clignotante `Theme.error` en haut à droite). |
| `SpacedToolBar` | `ToolBar` | Barre d'outils ancrée en haut (`Theme.surface`, `padding: Theme.padding`). |
| `SpacedToolButton` | `ToolButton` | Bouton de barre d'outils utilisant `SubtitleText` et basculant sur `Theme.mainColor` à l'état actif/pressé. |

### Typographie
| Composant | Base Qt | Rôle & jetons utilisés |
| :--- | :--- | :--- |
| `SubtitleText` | `Text` | Titre de section en gras (`Theme.titleSize`, `Theme.textPrimary`). |
| `MetricLabel` | `Text` | Libellé centré en teinte atténuée (`Theme.labelSize`, `Theme.textMuted`). |
| `MetricValue` | `Text` | Valeur numérique/mesure centrée (`Theme.valueSize`, `Theme.textPrimary`). |

### Contrôles interactifs & Indicateurs d'état
| Composant | Base Qt | Rôle & propriétés clés |
| :--- | :--- | :--- |
| `StyledButton` | `Button` | Bouton standard. Propriétés : `destructive` (`bool` — accent `Theme.error`), `flatStyle` (`bool` — style sans bordure pour actions secondaires). |
| `StyledSwitch` | `Switch` | Interrupteur marche/arrêt à code couleur (`Theme.ok` / `Theme.okDark` actif, bordure `Theme.danger` sur le curseur au repos). |
| `StyledSlider` | `Slider` | Glissière avec piste de progression `Theme.ok` et poignée `Theme.handleSurface` / `Theme.handlePressed`. |
| `StyledSpinBox` | `SpinBox` | Champ numérique éditable (`editable: true`, `wheelEnabled: true`) avec boutons `+`/`-`. Propriété : `suffix` (`string`, ex. `" V"`, `" A"`). |
| `StyledProgressBar` | `ProgressBar` | Barre de progression animée (`Behavior on value`) avec mode indéterminé proprement réinitialisé. |
| `StatusCheckBox` | `CheckBox` | Indicateur d'état **strictement non interactif** (`checkable: false`, `focusPolicy: Qt.NoFocus`, `hoverEnabled: false`). Propriétés : `active` (`bool`), `okState` (`bool` — vert `Theme.ok` si `true`, rouge `Theme.danger` si `false`). |

---

## 4. Référence complète des jetons (`Theme.qml`)

### Couleurs
| Jeton | Valeur | Usage principal |
| :--- | :--- | :--- |
| `mainColor` | `#ddff00` | Couleur d'accent principale (onglets actifs, focus, boutons, barre de progression) |
| `background` | `#0e100d` | Fond global des pages et fenêtres (`PageContainer`) |
| `surface` | `#171a15` | Surface des cartes (`Card`), barres d'outils, popups et contrôles |
| `textPrimary` | `#f1f4ec` | Texte principal et valeurs (`MetricValue`, titres) |
| `textMuted` | `#9da695` | Texte secondaire, libellés (`MetricLabel`), sous-titres et éléments désactivés |
| `textOnAccent` | `#11140d` | Texte contrasté sur fond `mainColor` (boutons pressés, onglets sélectionnés, sélection texte) |
| `border` | `#31372c` | Bordures des contrôles, groupes et séparateurs |
| `shadow` | `#80000000` | Ombre portée des cartes (`RectangularShadow`) |
| `ok` | `#4ade80` | État nominal / valide (`StatusCheckBox`, `StyledSlider`, `StyledSwitch`) |
| `okDark` | `#22c55e` | État nominal pressé ou piste active (`StyledSwitch`) |
| `error` | `#f85149` | État d'erreur / alerte critique (`Card`, `SpacedTabButton`, `StyledButton`) |
| `danger` | `#f85149` | Indicateur de danger / état inactif critique (`StatusCheckBox`, `StyledSwitch`) |
| `trackMuted` | `#31372c` | Piste inactive (`StyledProgressBar`, `StyledSlider`) et appui sur bouton plat / spinbox |
| `handleSurface` | `#21251e` | Surface des poignées (`StyledSlider`) |
| `handlePressed` | `#2a3026` | Surface des poignées à l'appui |
| `tableHeader` | `#21251e` | En-têtes de tableaux côté application |
| `tableRow` | `#131611` | Lignes de tableaux côté application |

### Métriques et espacements
| Jeton | Valeur (px) | Usage |
| :--- | :--- | :--- |
| `spacing` | `12` | Espacement standard entre éléments (`Card`, `SpacedCol`, `SpacedRow`) |
| `spacingSmall` | `5` | Espacement réduit (`StyledTabBar`, `StyledGroupBox`) |
| `radius` | `12` | Rayon d'arrondi principal (cartes, boutons, onglets, popups) |
| `padding` | `12` | Marge intérieure standard (`PageContainer`, `Card`, `StyledButton`) |
| `paddingSmall` | `8` | Marge intérieure compacte (`SpacedTabButton`) |
| `innerMargin` | `10` | Marge interne générique pour les vues applicatives |
| `smallRadius` | `4` | Petit rayon d'arrondi (`StyledSpinBox`, `StyledProgressBar`, `StatusCheckBox`) |
| `tinyRadius` | `2` | Très petit rayon d'arrondi (`StyledSlider`, marque interne `StatusCheckBox`) |
| `borderWidth` | `1` | Épaisseur standard des bordures |

### Dimensions des contrôles et effets
| Jeton | Valeur (px) | Composant / usage |
| :--- | :--- | :--- |
| `tabMinWidth` | `32` | Largeur minimale d'un `SpacedTabButton` |
| `buttonMinWidth` | `96` | Largeur minimale d'un `StyledButton` |
| `controlHeight` | `40` | Hauteur standard d'un `StyledButton` |
| `spinBoxWidth` | `104` | Largeur par défaut d'un `StyledSpinBox` |
| `spinBoxHeight` | `36` | Hauteur par défaut d'un `StyledSpinBox` |
| `spinBoxButtonWidth` | `26` | Largeur des boutons `+`/`-` du `StyledSpinBox` |
| `switchWidth` | `58` | Largeur de la piste `StyledSwitch` |
| `switchHeight` | `32` | Hauteur et diamètre du curseur `StyledSwitch` |
| `sliderMinWidth` | `120` | Largeur minimale d'un `StyledSlider` |
| `sliderTrackHeight` | `7` | Épaisseur de piste du `StyledSlider` |
| `sliderHandleSize` | `32` | Diamètre de la poignée `StyledSlider` |
| `progressBarMinWidth` | `192` | Largeur minimale d'une `StyledProgressBar` |
| `progressBarHeight` | `8` | Hauteur d'une `StyledProgressBar` |
| `checkBoxSize` | `30` | Taille du carré extérieur `StatusCheckBox` |
| `checkBoxMarkSize` | `16` | Taille du carré intérieur `StatusCheckBox` |
| `scrollBarSize` | `8` | Épaisseur recommandée des `ScrollBar` applicatives |
| `iconSize` | `40` | Taille d'icône dans `CardHeader` |
| `shadowOffset` | `2` | Décalage X/Y de l'ombre `Card` |
| `shadowBlur` | `10` | Flou de l'ombre `Card` |

### Typographie (`font.pointSize`)
| Jeton | Valeur (pt) | Usage |
| :--- | :--- | :--- |
| `titleSize` | `20` | Titres principaux (`SubtitleText`) |
| `headerSize` | `17` | En-têtes de cartes (`CardHeader.title`) |
| `valueSize` | `15` | Valeurs et mesures (`MetricValue`) |
| `subheaderSize` | `12` | Sous-titres (`CardHeader.subtitle`) |
| `labelSize` | `10` | Libellés et contrôles compacts (`MetricLabel`, `StyledSpinBox`) |

---

## 5. Conventions QML et retours d'expérience

1. **Racine des vues et cartes**
   * Utiliser `Card` comme brique de base : sa propriété par défaut `content` injecte les enfants directement dans un `ColumnLayout` espacé par `Theme.spacing`.
   * La largeur d'une `Card` est fournie par son parent (ex. `Layout.fillWidth: true` ou grille/colonne). L'ombre est dessinée derrière `cardBackground` via `RectangularShadow`.

2. **Mode sombre Windows avec le style `Basic`**
   * Avec `QT_QUICK_CONTROLS_STYLE=Basic`, les contrôles Qt natifs qui ne sont **pas** encore encapsulés par `style` (`Window`, `Drawer`, `ScrollBar`, `ComboBox`, `TextField`, `TextInput`, `CheckBox`) peuvent hériter d'une palette OS sombre ou peu lisible sous Windows.
   * **Règle** : styliser explicitement ces contrôles côté application en utilisant `Theme.background`, `Theme.surface`, `Theme.textPrimary`, `Theme.border` et `Theme.mainColor`.

3. **Bindings déclaratifs et boucles de mise à jour**
   * Préférer les bindings déclaratifs aux affectations impératives `.text = ...` en JavaScript.
   * Éviter les références croisées sur les propriétés calculées de layout ou `ScrollBar.active` qui peuvent créer des boucles de binding au redimensionnement.

4. **Pièges Qt Quick Controls déjà résolus dans le module**
   * **`StyledProgressBar`** : lors du passage de `indeterminate: true` à `false`, la barre interne réinitialise explicitement `bar.x = 0` pour éviter qu'elle reste décalée.
   * **`StyledSpinBox`** : gère l'édition clavier (`editable: true`), la molette (`wheelEnabled: true`), le retrait du `suffix` dans `valueFromText`, et les couleurs de sélection (`Theme.mainColor` / `Theme.textOnAccent`).
   * **`StatusCheckBox`** : conçu uniquement comme voyant d'état (`checkable: false`, `focusPolicy: Qt.NoFocus`) afin qu'un clic utilisateur ne modifie jamais localement un état piloté par le backend.
   * **`StyledGroupBox`** : la bordure du cadre démarre sous la hauteur du titre pour éviter que le trait ne coupe le libellé.

---

## 6. Personnalisation et évolution

* **Nouveau projet avec une identité visuelle différente** : modifier uniquement les jetons de [`Theme.qml`](../style/Theme.qml) sans toucher aux 20 composants ni aux vues applicatives.
* **Versionnement** : lors d'évolutions du module partagé entre plusieurs dépôts, publier des tags Git (`v1.0.0`, `v1.1.0`, ...) et pointer les projets consommateurs sur un tag précis via `FetchContent` ou un sous-module Git.
