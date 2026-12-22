# QtCBM – Native macOS Apple Silicon (ARM64) & Qt 6 Port

[English](#english) | [Deutsch](#deutsch)

---

<a name="english"></a>
## 🇬🇧 English

**QtCBM** is a graphical user interface for [OpenCBM](https://trikaliotis.net) to transfer files and disk images (`.d64`, `.prg`, etc.) between a modern computer and Commodore floppy disk drives (like the 1541) via XUM1541 / ZoomFloppy interfaces.

This fork updates the original [mveinot/QtCBM](https://github.com) codebase from Qt 5 to **Qt 6** so that it runs natively on **Apple Silicon (M1/M2/M3/M4+)** Macs without Rosetta 2, and adds a **German translation**.

### What's New in This Fork
* **Native Apple Silicon (`arm64`) support** compiled against Qt 6.
* **Qt 6 compatibility fixes** (`core5compat`, `QStandardPaths`, `Qt::endl`, `QChar` / `QByteArray` adjustments).
* **German localization (`QtCBM_de.qm`)** automatically loaded on German macOS systems.

### Installation (Pre-built App)

1. **Install OpenCBM via Homebrew** (required backend tools):
   ```bash
   brew install opencbm
   ```
2. **Download the latest release** (`QtCBM-macOS-arm64.zip`) from the [Releases](../../releases) page and unzip it.
3. Move **`QtCBM.app`** into your **Applications** folder (`/Applications`).
4. **First launch (macOS Gatekeeper):** Since the app is ad-hoc signed, right-click (or Control-click) `QtCBM.app` and select **Open** on the first launch (or allow it under *System Settings → Privacy & Security*).
5. **Configure OpenCBM path:** Open QtCBM **Preferences** and set the OpenCBM tools path to:
   ```text
   /opt/homebrew/bin/
   ```

### Building from Source (macOS Apple Silicon)

1. **Install dependencies:**
   ```bash
   xcode-select --install
   brew install qt opencbm
   ```
2. **Clone this repository and `qt-solutions` side by side:**
   ```bash
   git clone https://github.com/pc-bastler/QtCBM.git
   git clone https://github.com/qtproject/qt-solutions.git
   ```
3. **Compile the `diskimage` static library:**
   ```bash
   cd QtCBM/diskimage
   clang -c -arch arm64 -O2 diskimage.c -o diskimage.o
   ar rcs libdiskimage.a diskimage.o
   cd ..
   ```
4. **Build the translation & application:**
   ```bash
   /opt/homebrew/opt/qt/bin/lrelease QtCBM.pro
   /opt/homebrew/opt/qt/bin/qmake QtCBM.pro
   make
   ```
5. **Bundle `Info.plist` and translations into `QtCBM.app`:**
   ```bash
   mkdir -p QtCBM.app/Contents/Resources
   cp Info.plist QtCBM.app/Contents/Info.plist
   cp QtCBM_de.qm QtCBM.app/Contents/Resources/
   ```

---

<a name="deutsch"></a>
## 🇩🇪 Deutsch

**QtCBM** ist eine grafische Benutzeroberfläche für [OpenCBM](https://trikaliotis.net), um Dateien und Disketten-Images (`.d64`, `.prg` usw.) über ein XUM1541- / ZoomFloppy-Interface zwischen einem Mac und Commodore-Diskettenlaufwerken (z. B. VC 1541) zu kopieren.

Dieser Fork portiert den ursprünglichen Quellcode von [mveinot/QtCBM](https://github.com) von Qt 5 auf **Qt 6**, damit das Programm **nativ auf Apple Silicon (ARM64)** ohne Rosetta 2 läuft, und ergänzt eine **deutsche Übersetzung**.

### Neuerungen in diesem Fork
* **Native Apple-Silicon-Unterstützung (`arm64`)** unter Qt 6.
* **Qt-6-Codeanpassungen** (`core5compat`, `QStandardPaths`, `Qt::endl`, `QChar`-/`QByteArray`-Typumwandlungen).
* **Deutsche Oberfläche (`QtCBM_de.qm`)** für deutschsprachige macOS-Systeme.

### Installation (Fertige App)

1. **OpenCBM über Homebrew installieren** (wird im Hintergrund für den Zugriff auf das Laufwerk benötigt):
   ```bash
   brew install opencbm
   ```
2. **Aktuelles Release herunterladen:** Laden Sie `QtCBM-macOS-arm64.zip` unter [Releases](../../releases) herunter und entpacken Sie die Datei.
3. Verschieben Sie **`QtCBM.app`** in Ihren Ordner **Programme** (`/Applications`).
4. **Erster Start (macOS Gatekeeper):** Da die App lokal ad-hoc signiert ist, klicken Sie beim ersten Start mit der **rechten Maustaste** auf `QtCBM.app` und wählen Sie **Öffnen** (bzw. erlauben Sie den Start unter *Systemeinstellungen → Datenschutz & Sicherheit*).
5. **OpenCBM-Pfad eintragen:** Öffnen Sie in QtCBM die **Einstellungen (Preferences)** und tragen Sie als Pfad zu den OpenCBM-Befehlen folgendes ein:
   ```text
   /opt/homebrew/bin/
   ```

### Selbst kompilieren (macOS Apple Silicon)

1. **Abhängigkeiten installieren:**
   ```bash
   xcode-select --install
   brew install qt opencbm
   ```
2. **Dieses Repository und `qt-solutions` parallel klonen:**
   ```bash
   git clone https://github.com/pc-bastler/QtCBM.git
   git clone https://github.com/qtproject/qt-solutions.git
   ```
3. **Statische Bibliothek `diskimage` kompilieren:**
   ```bash
   cd QtCBM/diskimage
   clang -c -arch arm64 -O2 diskimage.c -o diskimage.o
   ar rcs libdiskimage.a diskimage.o
   cd ..
   ```
4. **Sprachdatei und App kompilieren:**
   ```bash
   /opt/homebrew/opt/qt/bin/lrelease QtCBM.pro
   /opt/homebrew/opt/qt/bin/qmake QtCBM.pro
   make
   ```
5. **`Info.plist` und deutsche Sprachdatei in das App-Bundle kopieren:**
   ```bash
   mkdir -p QtCBM.app/Contents/Resources
   cp Info.plist QtCBM.app/Contents/Info.plist
   cp QtCBM_de.qm QtCBM.app/Contents/Resources/
   ```

---

### Credits
* Original project by **mveinot**: [mveinot/QtCBM](https://github.com/mveinot/QtCBM)
* Disk image routines based on `diskimage.c` by **Per Olofsson**
* Backend powered by **OpenCBM**
