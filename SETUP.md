# Set-up: before the workshop

Please do this set-up **at least one week before** the workshop, so there is time to fix problems. It takes about 30 minutes.

You need **one** of these two options:

- **Option A: LiSC.** This is the normal way. You need your LiSC account. You connect first with a plain terminal, then with VS Code.
- **Option B: GitHub Codespaces.** For people without a LiSC account. You need a free GitHub account.

Optional for Part 3: a paid **Claude plan**, see [Claude Code (optional)](#claude-code-optional).

## Contents

- [Option A: LiSC](#option-a-lisc)
  - [A1. Your LiSC account](#a1-your-lisc-account)
  - [A2. Check your network](#a2-check-your-network)
  - [A3. Connect with a terminal](#a3-connect-with-a-terminal)
  - [A4. Install VS Code and Remote-SSH](#a4-install-vs-code-and-remote-ssh)
  - [A5. Connect VS Code to LiSC](#a5-connect-vs-code-to-lisc)
  - [A6. Test it](#a6-test-it)
- [Option B: GitHub Codespaces (no LiSC account)](#option-b-github-codespaces-no-lisc-account)
- [Claude Code (optional)](#claude-code-optional)
- [Checklist](#checklist)

## Option A: LiSC

### A1. Your LiSC account

LiSC is the Life Science Compute Cluster of the University of Vienna. You need your LiSC **user name** and **password**. No account yet? Fill in the form at [lisc.univie.ac.at/register](https://lisc.univie.ac.at/register).

### A2. Check your network

LiSC only accepts connections from certain networks.

- **On the network of the University of Vienna** (or another LiSC member institution): you can connect straight away. [TODO: check: does eduroam count?]
- **From home or elsewhere:** switch on the university **VPN** first ([UniVPN](https://zid.univie.ac.at/en/vpn/)). A VPN ("virtual private network") makes your laptop look as if it is inside the university network. Or ask LiSC for temporary access, as described on the [LiSC firewall help page](https://wiki.lisc.univie.ac.at/access/gettingstarted/firewall). Temporary access lasts 12 hours. [TODO: check: the address of the page where you request temporary access]

### A3. Connect with a terminal

A **terminal** is a window where you type commands. **SSH** ("secure shell") is a program that opens a terminal on another computer over the network. Windows 10 and 11, macOS and Linux already have SSH. You do not need to install anything for this step.

1. Open a terminal on your **own laptop**:
   - **Windows:** open **PowerShell** from the Start menu.
   - **macOS:** open **Terminal** (in Applications > Utilities).
   - **Linux:** open **Terminal** from your applications menu (on many systems: **Ctrl+Alt+T**).
2. Check that SSH is there. Type this and press **Enter**:

   ```bash
   ssh -V
   ```

   It prints a version number that starts with `OpenSSH`.

3. Connect to LiSC. Replace `yourname` with your LiSC user name:

   ```bash
   ssh yourname@login01.lisc.univie.ac.at
   ```

4. The first time, SSH asks if you trust this computer (`Are you sure you want to continue connecting`). Type `yes` and press **Enter**.
5. Type your LiSC password and press **Enter**. While you type, **nothing appears on the screen**. That is normal.
6. You are now on LiSC. Test it:

   ```bash
   hostname
   ```

   ```text
   login01.lisc
   ```

7. To leave LiSC again, type `exit` and press **Enter**.

This is all you need to work on LiSC. VS Code (next steps) makes it easier to edit files, and Part 3 uses it.

Tired of typing your password? You can set up an **SSH key** instead. See the LiSC guide to [public key generation](https://wiki.lisc.univie.ac.at/access/howto/public_key_generation). This is optional.

### A4. Install VS Code and Remote-SSH

**VS Code** (Visual Studio Code) is a free program for editing code and text files. **Remote-SSH** is an add-on (an **extension**) for VS Code. It lets VS Code work directly on the files on LiSC.

1. Download and install VS Code from [code.visualstudio.com](https://code.visualstudio.com/).
2. Open VS Code. Click the **Extensions** icon on the left (four squares), or press **Ctrl+Shift+X** (macOS: **Cmd+Shift+X**).
3. Search for **Remote - SSH**. Choose the one by **Microsoft** and click **Install**.

### A5. Connect VS Code to LiSC

You save the LiSC address once, under the short name `lisc`.

1. In VS Code, press **F1** (or **Ctrl+Shift+P**, macOS: **Cmd+Shift+P**). Type `Remote-SSH: Open SSH Configuration File` and press Enter.
2. Choose the first file in the list (it is in your home folder, in a folder called `.ssh`).
3. Add these lines at the end. Replace `yourname` with your LiSC user name:

   ```text
   Host lisc
       HostName login01.lisc.univie.ac.at
       User yourname
   ```

4. Save the file (**Ctrl+S**, macOS: **Cmd+S**).
5. Press **F1** again. Type `Remote-SSH: Connect to Host` and choose **lisc**.
6. A new VS Code window opens. If it asks for the platform, choose **Linux**. If it asks whether you trust the host, choose **Continue**.
7. Type your LiSC password when it asks. The first connection takes a minute, because VS Code installs a small helper program on LiSC.

When it works, the bottom left corner of the window shows **SSH: lisc**.

Bonus: the short name also works in your terminal. `ssh lisc` now does the same as `ssh yourname@login01.lisc.univie.ac.at`.

### A6. Test it

In the window that is connected to LiSC, open the menu **Terminal > New Terminal**. Type:

```bash
hostname
```

```text
login01.lisc
```

If you see `login01.lisc` (or `login02.lisc`), you are ready for the workshop.

## Option B: GitHub Codespaces (no LiSC account)

A **Codespace** is a small Linux computer that runs in your web browser. It works like the VS Code window on LiSC, but it is not a cluster. You can do all of Part 1 there, and you can write and test the job scripts of Part 2.

1. Create a free account at [github.com](https://github.com/signup) if you do not have one. GitHub is a website that stores projects made with Git.
2. Go to the workshop page: [github.com/amnghn/bioinfo-basics-workshop](https://github.com/amnghn/bioinfo-basics-workshop).
3. Click the green **Code** button, then the **Codespaces** tab, then **Create codespace on main**.
4. Wait a few minutes. A VS Code window opens in your browser, with a terminal at the bottom.
5. Test it: in the terminal, type `ls` and press Enter. You should see the workshop folders.

Personal GitHub accounts get some free Codespace hours every month. That is more than enough for this workshop. When you are done, stop the Codespace: click **Codespaces** in the bottom left corner and choose **Stop Current Codespace**.

Notes:

- In the tutorials, you still run `git clone` in Part 1, Step 2. This gives you the same folder `~/bioinfo-basics-workshop` that everyone else has.
- `man` may not work in a Codespace. Use `--help` instead (for example `ls --help`). [TODO: check in a real Codespace]

## Claude Code (optional)

You need this only for Part 3. **Claude Code** is an AI assistant from the company Anthropic. It needs a paid Claude plan (Pro, Max, Ultra, Team or Enterprise) or a Claude Console account. The free Claude plan is not enough. No plan? No problem: in Part 3 you can watch or work together with a neighbour.

If you have a plan, set it up before the workshop:

1. Connect VS Code to LiSC ([A5](#a5-connect-vs-code-to-lisc)) and open the **Extensions** view.
2. Search for **Claude Code** by **Anthropic** and install it. If VS Code offers to install it on LiSC ("in SSH: lisc"), choose that. [TODO: check the exact button text]
3. Open any file, then click the **Claude icon** (an orange starburst) at the top right of the editor.
4. Click **Claude.ai subscription** (or **Anthropic Console**) and finish signing in in your browser.

Do not start any work with it yet. We will learn how to use it safely in Part 3.

## Checklist

Before the workshop, you can:

- [ ] connect to LiSC from a terminal with `ssh` and run `hostname` (Option A)
- [ ] connect VS Code to LiSC and see **SSH: lisc** in the bottom left corner (Option A), **or** open a Codespace (Option B)
- [ ] open a terminal and run `hostname` (Option A) or `ls` (Option B)
- [ ] (optional) open the Claude Code panel and see that you are signed in

Something does not work? Write to the workshop organiser before the day, or come 15 minutes early.
