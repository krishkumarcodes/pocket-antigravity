<!-- 🚀 ANTIGRAVITY ON TERMUX GUIDE 🚀 -->

<div id="top"></div>

<p align="center">
  <img src="./assets/banner.png" width="700" alt="Pocket Gravity — Google Antigravity CLI on Android via Termux" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Termux-00FF41?style=for-the-badge&logo=android&logoColor=0D1117&labelColor=0D1117" alt="Termux" />
  <img src="https://img.shields.io/badge/Tool-Antigravity%20CLI-00FF41?style=for-the-badge&logo=google&logoColor=0D1117&labelColor=0D1117" alt="Antigravity" />
  <img src="https://img.shields.io/badge/Difficulty-Beginner%20Friendly-00FF41?style=for-the-badge&logoColor=0D1117&labelColor=0D1117" alt="Beginner Friendly" />
</p>

<p align="center">
  <img src="./assets/icon.png" width="80" alt="Pocket Antigravity Icon" />
</p>

<h2 align="center">Pocket Antigravity</h2>

<p align="center">
  <a href="https://github.com/krishkumarcodes/pocket-antigravity">
    <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=500&size=20&duration=3000&pause=1000&color=00FF41&center=true&vCenter=true&width=500&lines=An+AI+Engineer+in+your+pocket;Run+it+directly+on+Android;Code,+Create,+and+Deploy;Powered+by+Google+Antigravity" alt="Code, Create, and Deploy" />
  </a>
</p>

Welcome! This is a complete, very easy-to-understand guide on how to install and run the **Google Antigravity CLI (`agy`)** directly on your Android phone using **Termux**. 

You do NOT need a PC or root access. Just follow the steps below! 🚀

---

## ⚡ Quick Install (Automated)

The fastest way to install everything is using our automated setup script. If you already have Termux installed, just paste this single command into Termux and hit <kbd>Enter</kbd>:

```bash
curl -fsSL https://raw.githubusercontent.com/krishkumarcodes/pocket-antigravity/main/install.sh | bash
```
> **Note:** If you don't have Termux yet, or prefer to install manually step-by-step, follow the manual guide below!

---

## 🛠️ Step 1: Install Termux (Manual Guide)

1. Do **NOT** download Termux from the Google Play Store (it is outdated and no longer works).
2. Download and install **F-Droid** from [f-droid.org](https://f-droid.org/).
3. Open F-Droid, search for **Termux**, and install the **Termux Terminal Emulator**.
4. Open the Termux app.

---

## 📦 Step 2: Update Packages & Install Requirements

We need to make sure Termux is up to date and has the necessary tools installed.

Copy and paste this command into Termux and press **Enter**:

```bash
pkg update && pkg upgrade -y
```

Next, install `git` and `curl`:

```bash
pkg install git curl -y
```

---

## 🚀 Step 3: Install Antigravity CLI (`agy`)

Because Termux has specific memory requirements (VA39 layout), the official Antigravity CLI via npm does not work natively on some Android kernels. Instead, we use a specialized Termux fork that patches these memory limits and includes a standalone C bootstrapper!

> [!NOTE]
> **Community Acknowledgement:** The custom Antigravity Termux build is maintained by [@wallentx](https://github.com/wallentx). It automatically updates from upstream and compiles a working version for Android! 

Install the custom fork by running this command:

```bash
curl -fsSL https://raw.githubusercontent.com/krishkumarcodes/pocket-antigravity/main/install.sh | bash
```
*(Note: Depending on your internet speed, this might take a minute or two.)*

---

## 🔑 Step 4: Start & Authenticate

You are ready! To launch the AI, just type:

```bash
agy
```

> **Note:** The first time you run it, it will ask you to authenticate.
> 1. It will provide a link in the terminal.
> 2. <kbd>Long-press</kbd> the link, select **Copy**, and paste it into your mobile browser.
> 3. Sign in with your Google account.
> 4. Copy the verification code provided and paste it back into Termux.

---

## 🎮 Step 5: How to Use Pocket Antigravity

Once you are inside `agy`, you have the full power of an AI engineer right in your pocket. You can chat directly with the AI as if you're texting a senior developer!

### 🌟 What can it do?
- **Write and Edit Code**: Ask it to create Python scripts, React apps, or bash scripts. It will create the files and write the code directly on your phone!
- **Run Commands**: It has terminal access. It can run `ls`, compile code, start servers, and install packages for you.
- **Search the Web**: Need documentation or want to look up an error? Just ask it to search the web for the answer.
- **Spawn Subagents**: For massive tasks, it can spawn subagents to do research or build things in the background while you chat.

### 💬 Example Prompts:
> *"Create a simple python script that prints 'Hello World' and run it."*

> *"Search the web for the latest version of React and tell me what changed."*

> *"Look at my `index.js` file and find the bug."*

> *"Start a python HTTP server on port 8000 so I can view my files in my mobile browser."*

### ⚙️ Useful Commands:
- Type <kbd>/help</kbd> to see all available commands.
- Type <kbd>/exit</kbd> or press <kbd>Ctrl</kbd> + <kbd>D</kbd> twice to close the CLI.

### 🧠 Best Practices:
- **Be Specific**: Give clear, detailed instructions.
- **Permission**: If it asks you to run a command, you can say "yes" or configure it to run automatically.
- **Let it Cook**: If it needs time to search or think, just wait. It's doing real work in the background!

---

<div align="center">
  <p><kbd> <a href="#top">⬆️ Back to Top</a> </kbd></p>
  <br>
  <p><strong>⭐ If you found this guide helpful, please give this repository a STAR! ⭐</strong></p>
  <p>Forged by <strong>Krish Kumar</strong></p>
  <a href="https://github.com/krishkumarcodes">
    <img src="https://img.shields.io/badge/GitHub-0D1117?style=for-the-badge&logo=github&logoColor=00FF41" alt="GitHub" />
  </a>
</div>
