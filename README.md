<div align="center" id="top">
  <img src="./assets/orbital-mark.svg" width="104" height="104" alt="Pocket Antigravity Orbital Mark" />

  <h1>Pocket Antigravity</h1>
  <p>Run the <strong>Google Antigravity CLI (<code>agy</code>)</strong> natively on Android via Termux — no PC, no root.</p>

  <p>
    <a href="https://github.com/krishkumarcodes/pocket-antigravity/releases/latest">
      <img src="https://img.shields.io/github/v/release/krishkumarcodes/pocket-antigravity?style=flat-square&label=Release&color=6366F1&labelColor=0B1020" alt="Latest Release" />
    </a>
    <img src="https://img.shields.io/badge/Termux-aarch64-38BDF8?style=flat-square&logo=android&logoColor=38BDF8&labelColor=0B1020" alt="Termux aarch64" />
    <img src="https://img.shields.io/badge/Root-Not_Required-818CF8?style=flat-square&labelColor=0B1020" alt="No Root Required" />
    <a href="https://github.com/krishkumarcodes/pocket-antigravity">
      <img src="https://img.shields.io/github/stars/krishkumarcodes/pocket-antigravity?style=flat-square&color=A78BFA&labelColor=0B1020&logo=github" alt="Stars" />
    </a>
  </p>

  <p>
    <a href="#quick-install">Quick Install</a> •
    <a href="#setup-guide">Setup Guide</a> •
    <a href="#how-it-works">How It Works</a> •
    <a href="#using-agy">Usage &amp; Commands</a>
  </p>
</div>

---

## ✨ What is Pocket Antigravity?

**Pocket Antigravity** brings Google's agentic **Antigravity CLI (`agy`)** straight into **Termux** on your Android device. It pairs an interactive terminal installer with a standalone `aarch64` C bootstrapper so `agy` runs smoothly on Android kernels without root access or a desktop PC.

---

<a id="quick-install"></a>
## ⚡ Quick Install

If you already have Termux (from F-Droid) with `glibc` packages installed, run this single command:

```bash
curl -fsSL https://raw.githubusercontent.com/krishkumarcodes/pocket-antigravity/main/install.sh | bash
```

> [!TIP]
> **Using PRoot (Ubuntu/Debian inside Termux)?** PRoot handles VA layout natively, so you can use Google's official installer instead:
> `curl -fsSL https://antigravity.google/cli/install.sh | bash`

---

<a id="setup-guide"></a>
## 🛠️ Step-by-Step Setup

### 1. Install Termux
1. Avoid the Google Play Store build (it is deprecated and no longer receives updates).
2. Download **F-Droid** from [f-droid.org](https://f-droid.org/), search for **Termux**, and install it.

### 2. Install Runtime Prerequisites
Open Termux and update your packages, then install the required runtime libraries:

```bash
pkg update && pkg upgrade -y
pkg install glibc-repo -y
pkg install glibc ca-certificates resolv-conf curl tar -y
```

*(If your device CPU lacks LSE atomics, `install.sh` will also guide you to install `qemu-user-aarch64`.)*

### 3. Run the Installer & Authenticate
Run the automated installer:

```bash
curl -fsSL https://raw.githubusercontent.com/krishkumarcodes/pocket-antigravity/main/install.sh | bash
```

Once installed, launch the CLI:

```bash
agy
```

On first launch, copy the printed sign-in link into your mobile browser, authorize your Google account, and paste the verification code back into Termux.

---

<a id="how-it-works"></a>
## ⚙️ How It Works

Many Android kernels use a **39-bit virtual address space (VA39)**, which causes upstream Go/Node/binary toolchains compiled for 48-bit desktop ARM64 to fail on native Termux.

**Pocket Antigravity** solves this with two pieces inside [`engine/`](./engine/):

| Component | Purpose |
|:----------|:--------|
| [`install.sh`](./install.sh) | Verifies native Termux `aarch64` dependencies (`glibc`, CA certs, DNS resolver, LSE/QEMU), fetches the standalone archive, and installs twin binaries to `$PREFIX/bin` |
| [`engine/lib/agy_helper.c`](./engine/lib/agy_helper.c) | Lightweight native C bootstrapper (`agy` + `agy.va39`) patched for Android kernel memory limits |
| [`engine/build.sh`](./engine/build.sh) | Reproducible Termux/NDK build script to patch and package upstream arm64 binaries |

> [!NOTE]
> Upstream Termux VA39 binary patching inspiration & community foundation by [@wallentx](https://github.com/wallentx).

---

<a id="using-agy"></a>
## 🎮 Using `agy`

Inside `agy`, chat naturally in plain English — the agent can inspect files, edit code, run shell commands, and spawn background subagents while you work on your phone.

### Everyday Examples
- *"Create a responsive landing page in HTML and Tailwind, then preview it on port 8000."*
- *"Inspect `app.js`, find why the API fetch fails, and fix it."*
- *"Run tests and summarize any failing cases."*

### Useful Commands

| Command / Shortcut | Action |
|:-------------------|:-------|
| `/plan` | Generate a structured step-by-step plan before editing |
| `/goal` | Run deep multi-step autonomous execution until the goal is complete |
| `/compact` | Summarize conversation history to free up context space |
| `/schedule` | Set a recurring check or one-shot reminder timer |
| `/help` | List all available CLI commands |
| `/exit` or `Ctrl` + `D` | Exit the Antigravity CLI session |

<div align="right">
  <sub><a href="#top">↑ Back to top</a></sub>
</div>
