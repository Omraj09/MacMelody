<div align="center">

<img src="Documentation/MacMelody.png" width="920" alt="MacMelody Icon">

# MacMelody

**Native macOS menu bar companion for Bluetooth earbuds.**

Control your earbuds directly from your Mac with fluid Apple Liquid Glass aesthetics.  
No phone apps, no accounts, no cloud—just direct Bluetooth.

OnePlus, OPPO and realme have no official Mac app — ANC, EQ and battery are locked in their Android apps. MacMelody brings them to your menu bar.

<br/>

[![macOS 14+](https://img.shields.io/badge/macOS-14.0%2B-black?style=flat&logo=apple&logoColor=white)](https://apple.com/macos)
[![Swift 6](https://img.shields.io/badge/Swift-6.0-FA7343?style=flat&logo=swift&logoColor=white)](https://swift.org)
[![Apple Silicon](https://img.shields.io/badge/Apple%20Silicon-Native-555555?style=flat)](https://apple.com)
[![Release](https://img.shields.io/github/v/release/Omraj09/MacMelody?color=34C759&style=flat)](https://github.com/Omraj09/MacMelody/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/Omraj09/MacMelody/total?style=flat&color=blueviolet)](https://github.com/Omraj09/MacMelody/releases)
[![Stars](https://img.shields.io/github/stars/Omraj09/MacMelody?style=flat&color=E9A325)](https://github.com/Omraj09/MacMelody/stargazers)
[![License: MIT](https://img.shields.io/badge/License-MIT-007AFF?style=flat)](LICENSE)

<br/>

<a href="https://github.com/Omraj09/MacMelody/releases/latest/download/MacMelody.dmg">
  <img src="https://img.shields.io/badge/Download-MacMelody.dmg-007AFF?style=for-the-badge&logo=apple&logoColor=white" height="42" alt="Download MacMelody.dmg">
</a>

<br/>

</div>

> ⭐️ **Enjoying MacMelody?** Star the repository to support development and help fellow Mac users discover it!

---

## 🎛️ Menu Bar Control Panel

<table>
<tr>
<td width="56%" valign="middle">

Quick access from your menu bar with genuine macOS Liquid Glass vibrancy:

- **Appearance:** In **Settings → Appearance**, choose **Regular** or **Clear** for native Liquid Glass on macOS 26 or later. Choose **Off** for solid backgrounds. **Frosted Glass** is a separate switch, off by default, and temporarily overrides the selected style.
- **Spring Bloom Motion:** Smooth opening bloom directly from the menu bar icon.
- **Downward Expansion:** Selecting ANC depths expands the panel strictly downwards in smooth lockstep.
- **Noise Control:** Choose the noise modes and ANC levels supported by your earbuds.
- **Game Mode:** One-click low-latency audio toggle.
- **Equalizer Presets:** Quick hardware DSP sound profiles (Balanced, Deep Sea Bass, Pure Vocals, Bright & Crisp).
- **Live Battery Rings:** See reported battery levels for each earbud and the charging case.
- **Menu Bar Battery Display:** Choose **Lowest level** or **Left and right** in **Settings → Menu Bar**.
- **Refresh:** Click the circular arrow in the panel header to reread settings. Hover over it to see the last successful update.

</td>
<td width="44%" align="center" valign="middle">

<img src="Documentation/Screenshots/popover.png" width="310" alt="MacMelody Menu Bar Control Panel">

</td>
</tr>
</table>

---

## 🖥️ Main Device Dashboard

<table>
<tr>
<td width="48%" align="center" valign="middle">

<img src="Documentation/Screenshots/window-overview.png" width="480" alt="MacMelody Main Overview Window">

</td>
<td width="52%" valign="middle">

Detailed device management and configuration window:

- **Verified Hardware Info:** Live connection state, classic RFCOMM transport, and firmware version.
- **Equalizer Tuning:** Hardware DSP profiles co-tuned for each model (Balanced, Deep Sea Bass, Pure Vocals, Bright & Crisp).
- **Advanced Features:** Manage In-ear detection, Low-Latency Game Mode, Equalizer presets, and Touch Gestures.
- **Independent Lifecycle:** Closing the main window leaves the menu bar companion running seamlessly.
- **Local Diagnostics:** Read-only Bluetooth packet inspection with automatic identifier redaction.

</td>
</tr>
</table>

---

## 🎧 Supported Models

**ANC and EQ** are available on selected OnePlus, OPPO and realme models. MacMelody shows each control only when the connected model supports it. Available EQ presets can also depend on firmware.

| Brand | Examples with both ANC and EQ | MacMelody support |
|---|---|---|
| OnePlus | Buds 3, Nord Buds 4 Pro | Hardware verified |
| OnePlus | Buds Pro 3, Buds 4 | Experimental |
| OPPO | Enco X2, Enco X4, Enco Air 3 Pro | Experimental |
| realme | Buds Air 5, Air 6 Pro, Air 8, T310 | Experimental |

**Other brands** can use read-only battery checks. Connect your earbuds in macOS Bluetooth settings, open MacMelody and choose **Check Battery**. This requires a readable Bluetooth Battery Service. Sony WF, Samsung Galaxy Buds, Nothing Ear and other devices without a control profile have no ANC or EQ controls in MacMelody.

> 🔍 **Search & Quick-Find:** Click any brand toggle below to view compatible models, or press <kbd>⌘</kbd> + <kbd>F</kbd> (<kbd>Ctrl</kbd> + <kbd>F</kbd>) to search for your device.

<details>
<summary><b> OnePlus Earbuds (14 Models) — Click to Toggle</b></summary>

<br/>

| Model | Status | Tailored Hardware Features |
|---|:---:|---|
| **OnePlus Nord Buds 4 Pro** | 🟢 Verified | Battery, ANC Tree (Smart/Deep/Med/Light), EQ, Gestures |
| **OnePlus Buds 3** | 🟢 Verified | Battery, ANC Tree (Smart/Deep/Med/Light), EQ Presets, Game Mode, In-Ear Detection |
| **OnePlus Buds Pro 3** | 🟡 Not Verified | Battery, Dynaudio EQ, 50dB Adaptive ANC, Dual Connection, Stem Gestures |
| **OnePlus Buds Pro 2 / 2R** | 🟡 Not Verified | Battery, Dynaudio EQ, ANC Tree, Dual Connection, Gestures |
| **OnePlus Buds 4** | 🟡 Not Verified | Battery, ANC Tree, Master EQ, Dual Connection, In-Ear Detection, Gestures |
| **OnePlus Nord Buds 4** | 🟡 Not Verified | Battery, 48dB ANC Tree, Dual Connection, In-Ear Detection, Gestures |
| **OnePlus Nord Buds 3 Pro** | 🟡 Not Verified | Battery, 49dB ANC Tree, Dual Connection, In-Ear Detection, Gestures |
| **OnePlus Nord Buds 3** | 🟡 Not Verified | Battery, 32dB ANC Tree, Dual Connection, In-Ear Detection, Gestures |
| **OnePlus Nord Buds 3r** | 🟡 Not Verified | Battery, Master EQ, Dual Connection, Gestures *(Non-ANC)* |
| **OnePlus Nord Buds 2** | 🟡 Not Verified | Battery, Core ANC, In-Ear Detection, Master EQ, Gestures |
| **OnePlus Nord Buds 2r** | 🟡 Not Verified | Battery, Master EQ, Game Mode, Gestures *(Non-ANC)* |
| **OnePlus Nord Buds** | 🟡 Not Verified | Battery, Sound Master EQ, Ultra-Low Latency, Gestures *(Non-ANC)* |
| **OnePlus Buds Z2** | 🟡 Not Verified | Battery, Core ANC, In-Ear Detection, Master EQ, Gestures |
| **OnePlus Buds Pro** | 🟡 Not Verified | Battery, ANC Tree, In-Ear Detection, Master EQ, Gestures |

</details>

<details>
<summary><b> OPPO Earbuds (14 Models) — Click to Toggle</b></summary>

<br/>

| Model | Status | Tailored Hardware Features |
|---|:---:|---|
| **OPPO Enco X4** | 🟡 Not Verified | Battery, Dynaudio EQ, 55dB ANC Tree, Dual Connection, Stem Gestures |
| **OPPO Enco X2** | 🟡 Not Verified | Battery, Dynaudio EQ, ANC Tree, Dual Connection, Gestures |
| **OPPO Enco Air5 Pro** | 🟡 Not Verified | Battery, 55dB ANC Tree, Dual Connection, In-Ear Detection, Gestures |
| **OPPO Enco Air5** | 🟡 Not Verified | Battery, Master EQ, Dual Connection, Gestures *(Semi-in-ear / Non-ANC)* |
| **OPPO Enco Air4 Pro** | 🟡 Not Verified | Battery, 49dB ANC Tree, Master EQ, Dual Connection, In-Ear Detection, Gestures |
| **OPPO Enco Air3 Pro** | 🟡 Not Verified | Battery, Bamboo Driver ANC Tree, Dual Connection, Gestures |
| **OPPO Enco Air3** | 🟡 Not Verified | Battery, Master EQ, Dual Connection, Gestures *(Semi-in-ear / Non-ANC)* |
| **OPPO Enco Air2 Pro** | 🟡 Not Verified | Battery, 28dB Core ANC, In-Ear Detection, Master EQ, Gestures |
| **OPPO Enco Buds3 Pro+** | 🟡 Not Verified | Battery, 32dB Hybrid ANC, Dual Connection, Master EQ, Gestures |
| **OPPO Enco Buds3 Pro** | 🟡 Not Verified | Battery, 32dB Hybrid ANC, Dual Connection, Master EQ, Gestures |
| **OPPO Enco Buds3** | 🟡 Not Verified | Battery, Master EQ, Low Latency, Gestures *(Non-ANC)* |
| **OPPO Enco Buds 2** | 🟡 Not Verified | Battery, Enco Live Stereo EQ, Low Latency, Gestures *(Non-ANC)* |
| **OPPO Enco Free3** | 🟡 Not Verified | Battery, Bamboo Diaphragm ANC Tree, In-Ear Detection, Gestures |
| **OPPO Enco X** | 🟡 Not Verified | Battery, Dynaudio EQ, ANC Tree, In-Ear Detection, Gestures |

</details>

<details>
<summary><b> Realme Earbuds (15 Models) — Click to Toggle</b></summary>

<br/>

| Model | Status | Tailored Hardware Features |
|---|:---:|---|
| **Realme Buds Air 8 Pro** | 🟡 Not Verified | Battery, 55dB ANC Tree, 360° Dual Connection, In-Ear Detection, Gestures |
| **Realme Buds Air 8** | 🟡 Not Verified | Battery, 55dB ANC Tree, Dynamic Bass EQ, Dual Connection, In-Ear Detection, Gestures |
| **Realme Buds Air 7 Pro** | 🟡 Not Verified | Battery, 53dB ANC Tree, Dual Connection, In-Ear Detection, Gestures |
| **Realme Buds Air 7** | 🟡 Not Verified | Battery, 52dB ANC Tree, Dynamic Bass EQ, Dual Connection, In-Ear Detection, Gestures |
| **Realme Buds Air 6 Pro** | 🟡 Not Verified | Battery, 50dB ANC Tree, 360° Dual Connection, In-Ear Detection, Gestures |
| **Realme Buds Air 6** | 🟡 Not Verified | Battery, 50dB ANC Tree, Dynamic Bass EQ, Dual Connection, In-Ear Detection, Gestures |
| **Realme Buds Air 5 Pro** | 🟡 Not Verified | Battery, 50dB ANC Tree, Dual Connection, In-Ear Detection, Gestures |
| **Realme Buds Air 5** | 🟡 Not Verified | Battery, Multi-level ANC, Dynamic Bass EQ, Dual Connection, In-Ear Detection, Gestures |
| **Realme Buds T310** | 🟢 Verified | Battery, 46dB Hybrid ANC, Dual Connection, Gestures |
| **Realme Buds T300** | 🟡 Not Verified | Battery, 30dB Core ANC, Dual Connection, Gestures |
| **Realme Buds T200** | 🟡 Not Verified | Battery, 32dB Core ANC, Dynamic Bass EQ, Low Latency, Gestures |
| **Realme Buds T200x** | 🟡 Not Verified | Battery, 25dB Core ANC, Dynamic Bass EQ, Low Latency, Gestures |
| **Realme Buds T200 Lite** | 🟡 Not Verified | Battery, AI ENC, Dual-Device Pairing, Dynamic Bass EQ, Gestures *(Non-ANC)* |
| **Realme Buds T110** | 🟡 Not Verified | Battery, AI ENC, Dynamic Bass EQ, Low Latency, Gestures *(Non-ANC)* |
| **Realme Buds N1** | 🟡 Not Verified | Battery, 46dB Hybrid ANC, 360° Dual Connection, Gestures |

</details>

---

## 📥 Quick Install

1. Download **[MacMelody.dmg](https://github.com/Omraj09/MacMelody/releases/latest/download/MacMelody.dmg)**.
2. Drag **MacMelody** into your **Applications** folder.
3. Open the app and allow Bluetooth access when prompted.
   > 💡 **First-time Open (macOS Gatekeeper):** If macOS shows *"cannot verify that this app is free of malware"*, simply **Right-Click** (or Control-Click) `MacMelody.app` and choose **Open**, or go to **System Settings → Privacy & Security** and click **Open Anyway**. You can also run:
   > ```bash
   > xattr -cr /Applications/MacMelody.app
   > ```
4. Connect your earbuds to your Mac via Bluetooth—MacMelody pairs automatically.

<details>
<summary><b>Building from source</b></summary>

<br/>

Requirements: macOS 14.0+, Command Line Tools (`xcode-select --install`), and Swift 6.

```bash
git clone https://github.com/Omraj09/MacMelody.git
cd MacMelody

# Build and install to /Applications
./scripts/build-app.sh --install

# Package DMG installer
./scripts/build-dmg.sh
```

</details>

---

## ⌨️ Shortcuts

| Key | Function |
|:---:|---|
| <kbd>⌘</kbd> + <kbd>1</kbd> | Noise Control: **Off** |
| <kbd>⌘</kbd> + <kbd>2</kbd> | Noise Control: **Active Noise Cancellation** |
| <kbd>⌘</kbd> + <kbd>3</kbd> | Noise Control: **Transparency** |
| <kbd>⌘</kbd> + <kbd>,</kbd> | Settings & Diagnostics |
| <kbd>⌘</kbd> + <kbd>Q</kbd> | Quit MacMelody |

---

## ✨ Why MacMelody?

| | MacMelody | Phone app (HeyMelody / realme Link) | macOS Bluetooth settings |
|---|:---:|:---:|:---:|
| Works on Mac | ✅ | ❌ Android/iOS only | ✅ |
| ANC / Transparency switching | ✅ | ✅ | ❌ |
| Battery per earbud | ✅ | ✅ | ❌ |
| EQ presets & game mode | ✅ | ✅ | ❌ |
| Account required | ❌ | Often | ❌ |
| Tracking / telemetry | ❌ None | Varies | ❌ |
| Price | Free, open source | Free | — |

---

## ❓ FAQ

**Does it work with my model?**
Check the Supported Models tables above. 🟢 Verified = tested on real hardware. 🟡 Not Verified = implemented from the same OPOv1 protocol but not yet tested on that model — it will likely work, and a test report helps move it to Verified.

**Is my data collected?**
No. MacMelody is 100% local: no accounts, no analytics, no network requests. It only talks Bluetooth to your earbuds.

**Why does macOS warn me when opening the app?**
MacMelody is open source and not notarized through a paid Apple Developer account yet. Right-click the app → Open, or allow it in System Settings → Privacy & Security. You can also build from source if you prefer.

**Can I use it alongside the phone app?**
Yes, but connect to one device at a time for settings changes — if the phone app and MacMelody both try to control the buds, the last command wins.

**My model isn't listed. Can you add it?**
Open an issue with your exact model name. If it uses the OPOv1 protocol (most OnePlus/OPPO/realme buds do), support is usually possible — hardware testers are the bottleneck, not code.

**Does it work on Intel Macs?**
MacMelody is built for Apple Silicon and macOS 14+. Intel support is not currently tested.

---

## 🤝 Contributing

Contributions are welcome — especially **hardware test reports** for unverified models.

- 🧪 **Tested an unverified model?** Open an issue titled `[Test Report] <Model Name>` with what worked and what didn't.
- 🐛 **Found a bug?** Include your macOS version, earbuds model + firmware, and steps to reproduce.
- 💻 **Want to code?** Look for [`good first issue`](https://github.com/Omraj09/MacMelody/labels/good%20first%20issue) labels, and see [CONTRIBUTING.md](CONTRIBUTING.md).

If MacMelody is useful to you, a ⭐ star helps other Mac users find it.

---

## 🔒 Privacy

- **100% Local:** No analytics, no network requests, and zero telemetry.
- **Hardware-Verified:** Settings only display as changed once confirmed by your physical earbuds.

---

## 📄 License

Created by **[Omraj Sawant](https://github.com/Omraj09)** under the [MIT License](LICENSE).

<div align="center">

<sub>MacMelody is an independent open-source utility and is not affiliated with OnePlus, OPPO, realme, or Apple Inc.</sub>

</div>
