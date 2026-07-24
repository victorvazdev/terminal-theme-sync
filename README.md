# 🌓 macOS Terminal Theme Sync

An automated Zsh script that dynamically switches your macOS **Terminal.app** profile based on your system's Light/Dark mode preference.


## ✨ Features

* **System-Aware:** Automatically detects macOS `AppleInterfaceStyle` on every new session/tab.
* **Isolated & Non-Intrusive:** Runs only inside the native `Apple_Terminal` app, safely ignoring VS Code, Cursor, Xcode, iTerm2, and other integrated terminals.
* **Lightweight:** Fast shell execution using built-in AppleScript (`osascript`) and Zsh tools.
* **One-Line Installer:** Idempotent installation script that clones the repository and registers the hook in your `~/.zshrc`.


## 🚀 Installation

Install `ttsync` via Homebrew:

### 1. Tap the repository
```bash
brew tap victorvazdev/brews
```

### 2. Trust the tap (required by Homebrew security for third-party taps)
```bash
brew trust victorvazdev/brews
```

### 3. Install ttsync
```
brew install ttsync
```

## ⚙️ Shell Configuration
After installing, add the following line to your `~/.zshrc`:

```bash
eval "$(ttsync init zsh)"
```

Then restart your terminal to apply changes or run:
```bash
source ~/.zshrc
```


## 📖 Usage

### Automatic Sync
Once installed and added to your `~/.zshrc`, `ttsync` runs automatically whenever a new terminal session starts. It detects your macOS system appearance (Light or Dark) and applies the corresponding profile instantly.

---

### Interactive Commands

You can run `ttsync` manually in your terminal to manage settings or force a theme update:

| Command | Description |
| :--- | :--- |
| `ttsync list` | Get a list of your current Terminal profiles |
| `ttsync light select <number>` | Selects a new Terminal profile for Light Mode |
| `ttsync dark select <number>` | Selects a new Terminal profile for Dark Mode |
| `ttsync reset` | Resets configuration back to default themes |

---

### Customizing Themes

To change which Terminal profile is used for Light or Dark mode, first get a list of your current Terminal profiles:
```bash
ttsync list
```

Then pick a profile according to the number showed for each profile in the list:

```bash
# Pick a profile for Light Mode
ttsync light select <number>
```

```bash
# Pick a profile for Dark Mode
ttsync dark select <number>
```


## 🗑️ Uninstallation

1. Reset your themes and remove the config file:
   `ttsync reset`
2. Remove the Zsh hook from your `~/.zshrc`:
   Delete the line: `eval "$(ttsync init zsh)"`
3. Uninstall the package via Homebrew:
   `brew uninstall ttsync`


## 📄 License

This project is open-source and available under the [MIT License](LICENSE).
EOF
