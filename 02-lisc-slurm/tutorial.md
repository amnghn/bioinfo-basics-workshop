# Part 2 tutorial: LiSC and SLURM

Time: about 45 minutes. You need the workshop files from Part 1 in `~/bioinfo-basics-workshop`.

**How to use this tutorial**

- Copy each command into your terminal and press **Enter**.
- Where you see `yourname`, you will see your own LiSC user name.
- Where you see a **job ID** like `1234567`, use the number that **you** got.

> [!NOTE]
> **No LiSC account? Do this instead.** Use your Codespace from Part 1. You can read and change the job scripts, and run them with `bash` (see Step 6). You cannot use `module`, `sbatch`, `squeue`, `scancel` or `sacct`, because a Codespace is not a cluster. Read those steps, and look at a neighbour's screen if you can. Steps 11 to 13 (VS Code, Git and GitHub) work in a Codespace too, because a Codespace is a VS Code window with Git installed.

## Contents

- [Step 1: Where am I?](#step-1-where-am-i)
- [Step 2: Connecting to LiSC](#step-2-connecting-to-lisc)
- [Step 3: Home, work and scratch](#step-3-home-work-and-scratch)
- [Step 4: Software modules](#step-4-software-modules)
- [Step 5: Read a job script](#step-5-read-a-job-script)
- [Step 6: Submit the job](#step-6-submit-the-job)
- [Step 7: Watch the queue](#step-7-watch-the-queue)
- [Step 8: Read the output log](#step-8-read-the-output-log)
- [Step 9: What happened to my job?](#step-9-what-happened-to-my-job)
- [Step 10: Cancel a job](#step-10-cancel-a-job)
- [Step 11: VS Code, your window into LiSC](#step-11-vs-code-your-window-into-lisc)
- [Step 12: Keep a history of your work with Git](#step-12-keep-a-history-of-your-work-with-git)
- [Step 13: GitHub, your repository online](#step-13-github-your-repository-online)
- [Exercises](#exercises)
- [Common problems](#common-problems)

## Step 1: Where am I?

LiSC is a **computing cluster**: many powerful computers, called **nodes**, joined together. When you connect, you always arrive on a **login node**. The login node is shared by everyone. Use it for light work only: editing, looking at files, and sending jobs.

`hostname` prints the name of the computer you are on:

```bash
hostname
```

```text
login01.lisc
```

You may see `login02.lisc` instead. Both are login nodes.

> [!WARNING]
> Do **not** run heavy work on the login node. LiSC says the login nodes "should NOT be used for any compute task that can be reasonably done by using Slurm". Heavy work slows down everybody who is logged in.

## Step 2: Connecting to LiSC

You are probably already connected through VS Code. This step shows the other way, with a plain terminal on your own laptop. **SSH** ("secure shell") is a program that opens a terminal on another computer over the network.

On your **own laptop** (not on LiSC), open a terminal:

- **Windows:** open **PowerShell** from the Start menu.
- **macOS:** open **Terminal** (in Applications > Utilities).
- **Linux:** open **Terminal** from your applications menu.

Then type:

```bash
ssh yourname@login01.lisc.univie.ac.at
```

- The first time, SSH asks if you trust this computer. Type `yes` and press **Enter**.
- When you type your password, **nothing appears on the screen**. That is normal. Type it and press **Enter**.
- To leave LiSC again, type `exit`.

If the connection does not work from home, read [Common problems](#common-problems): you may need the university VPN or the LiSC firewall page.

**VS Code Remote-SSH** uses the same address. VS Code then shows and edits the files on LiSC as if they were on your laptop. The set-up is in [SETUP.md](../SETUP.md#a5-connect-vs-code-to-lisc).

## Step 3: Home, work and scratch

LiSC has different places, called **storage areas**, for different kinds of files. Every user has space in three of them: home, work and scratch.

| | Home | Work | Scratch |
|---|---|---|---|
| Path | `/lisc/home/user/yourname` (also `~`) | `/lisc/data/work/yourgroup` | `/lisc/data/scratch/yourgroup` |
| Space | 100 GB (and at most 100,000 files) | 1 TB (and at most 200,000 files) | 4 TB (and at most 1,000,000 files) |
| Backup | **Yes**, every day | **Yes**, every day | **No backup** |
| Use it for | scripts, notes, small files | the data you work with now and want to keep | big temporary data, job outputs, things you can make again |

- Replace `yourgroup` with the name of your research group. For example, the botany group uses `/lisc/data/work/botany` and `/lisc/data/scratch/botany`.
- The sizes are the normal amounts for each user. You can ask the LiSC helpdesk for more space in work and scratch, but not in home.
- Data that you do not use any more can go to the **archive** storage. Ask your group about it.

Source: the [LiSC storage policy](https://wiki.lisc.univie.ac.at/storage/reference/storage_policy).

`$HOME` is a **variable** that Bash fills in for you. It holds the path to your home folder:

```bash
echo $HOME
```

```text
/lisc/home/user/yourname
```

`du -sh` shows how much space a folder uses ("disk usage", `-s` for a summary, `-h` for human-readable sizes like `K`, `M` and `G`):

```bash
du -sh ~/bioinfo-basics-workshop
```

```text
550K	/lisc/home/user/yourname/bioinfo-basics-workshop
```

Your number may be a little different. The workshop files are tiny, so we keep them in home today.

> [!TIP]
> **Checkpoint:** you can explain to your neighbour which storage area has **no** backup, and where you would keep the data of your current project.

## Step 4: Software modules

LiSC has thousands of programs. They are switched off until you need them. A **module** switches one program on. The `module` command manages modules.

`module avail` lists the available modules. The full list is very long, so always add a name. Here we look for **SeqKit**, a tool for working with FASTA files:

```bash
module avail SeqKit
```

```text
-------------------------- /lisc/opt/sw/modules/all ---------------------------
   SeqKit/2.10.1    SeqKit/2.12.0    SeqKit/2.14.0 (D)
   SeqKit/2.11.0    SeqKit/2.13.0
```

`(D)` marks the **default** version. You get this version if you do not ask for a special one. The versions on your screen may be newer.

Before you load it, `seqkit` does not work:

```bash
seqkit version
```

```text
bash: seqkit: command not found
```

Now switch it on with `module load`, and check with `module list`:

```bash
module load SeqKit
module list
```

```text
Currently Loaded Modules:
  1) lisc/lisc   2) SeqKit/2.14.0
```

```bash
seqkit version
```

```text
seqkit v2.14.0
```

To switch a module off again, use `module unload SeqKit`. Modules are also switched off when you close the terminal.

> [!TIP]
> **Checkpoint:** `seqkit version` prints a version number, not `command not found`.

## Step 5: Read a job script

**SLURM** is the **job scheduler** on LiSC. It decides which job runs on which compute node, and when. A **job** is a piece of work that you send to the cluster. You describe the job in a **job script**: a Bash script with a few extra lines at the top.

Go to the Part 2 folder and look at the example job:

```bash
cd ~/bioinfo-basics-workshop/02-lisc-slurm
cat example_job.sh
```

```text
#!/bin/bash
#SBATCH --job-name=count_sequences
#SBATCH --time=00:02:00
#SBATCH --cpus-per-task=1
#SBATCH --mem=100M
#SBATCH --output=count_sequences_%j.out
#SBATCH --error=count_sequences_%j.err

# This job counts the sequences in the example FASTA file.
# Submit it from the 02-lisc-slurm folder with:
#   sbatch example_job.sh

echo "This job runs on:"
hostname

echo "Number of sequences:"
grep -c ">" ../data/sequences.fasta

echo "Job finished."
```

What each part means:

| Line | Meaning |
|---|---|
| `#!/bin/bash` | This is a Bash script. Always the first line. |
| `#SBATCH --job-name=count_sequences` | A short name for your job. You choose it. |
| `#SBATCH --time=00:02:00` | The longest time the job may run: 2 minutes (hours:minutes:seconds). SLURM stops the job after that. |
| `#SBATCH --cpus-per-task=1` | The number of **CPUs** (processor cores) you need. One is enough here. |
| `#SBATCH --mem=100M` | The **memory** (RAM) you need: 100 megabytes. |
| `#SBATCH --output=count_sequences_%j.out` | The **log file**. Everything the job prints goes here. `%j` becomes the job ID. |
| `#SBATCH --error=count_sequences_%j.err` | The **error file**. Error messages go here, in a separate file. If nothing goes wrong, it stays empty. Without this line, error messages go into the log file too. |
| `echo`, `hostname`, `grep` | The real work: the same commands you learned in Part 1. |

For Bash, lines that start with `#` are only comments. **SLURM**, however, reads the `#SBATCH` lines. They must all come **before** the first real command, or SLURM ignores them.

Ask only for what your job needs. If you ask for too much, your job may wait longer, and other people cannot use those resources.

## Step 6: Submit the job

`sbatch` sends (**submits**) your job script to SLURM. Make sure you are in the `02-lisc-slurm` folder:

```bash
sbatch example_job.sh
```

```text
Submitted batch job 1234567
```

The number is your **job ID**. Write it down. You need it in the next steps.

The job runs in the folder where you typed `sbatch`. That is why the script can use the relative path `../data/sequences.fasta`.

> [!NOTE]
> **No LiSC account?** Run the script directly with Bash instead:
>
> ```bash
> cd ~/bioinfo-basics-workshop/02-lisc-slurm
> bash example_job.sh
> ```
>
> The output appears on your screen, because no SLURM log file is made. Bash treats the `#SBATCH` lines as comments, so they do nothing here.

## Step 7: Watch the queue

`squeue` shows the jobs that are waiting or running. `-u $USER` shows only **your** jobs. (`$USER` is a variable that holds your user name.)

```bash
squeue -u $USER
```

The table on LiSC is very wide. It looks something like this:

```text
JOBID   ARRAY_J ARRAY_TA QOS       NAME     USER     ACCOUNT  SUBMIT_TIME      STATE    TIME        TIME_LIMIT  ...
1234567 N/A     N/A      cpu       count_se yourname yourgrou 2026-12-22T10:15 RUNNING  0:01        2:00        ...
```

Look at three columns: **JOBID**, **NAME** and **STATE**. The most common states are:

- `PENDING`: the job waits in the queue for a free compute node.
- `RUNNING`: the job is running on a compute node.

This job is very short. If the list is empty, the job has already finished. That is good news.

`squeue --me` does the same as `squeue -u $USER`.

## Step 8: Read the output log

When the job is finished, two new files appear in the folder: the log file (`.out`) and the error file (`.err`).

```bash
ls
```

```text
count_sequences_1234567.err  count_sequences_1234567.out  example_job.sh  quiz.md  sleep_job.sh  slides.html  slides.pdf  tutorial.md
```

Read the log file. Type `cat count` and press **Tab**: Bash completes the name up to the dot, because two files fit. Then type `out` and press **Enter**.

```bash
cat count_sequences_1234567.out
```

```text
##LiSC job info: the temporary directory of your job is also available read-only until 3 days after job end on the login nodes (login01/login02) under this path: /lisc/slurm/node-g06/tmp/slurm-1234567
This job runs on:
node-g06.lisc
Number of sequences:
15
Job finished.
```

- The first line starting with `##LiSC job info` is added by LiSC, not by your script. You can ignore it for now.
- The next lines show the name of the **compute node** that ran your job. Yours is probably a different node. It is **not** `login01`: the work happened somewhere else.

Now read the error file:

```bash
cat count_sequences_1234567.err
```

It prints nothing, because the file is empty: there were no errors. If a job fails, **look in the `.err` file first**. It tells you what went wrong, for example `No such file or directory` or `command not found`.

> [!TIP]
> **Checkpoint:** your log file says `15` and `Job finished.`, and your error file is empty. You have run your first job on a cluster!

## Step 9: What happened to my job?

`squeue` only shows jobs that are waiting or running. `sacct` ("accounting") also shows jobs that have ended. Use your own job ID:

```bash
sacct -j 1234567
```

```text
JobID           JobName  Partition    Account  AllocCPUS      State ExitCode
------------ ---------- ---------- ---------- ---------- ---------- --------
1234567      count_seq+ zen4_0768+  yourgroup          1  COMPLETED      0:0
1234567.bat+      batch             yourgroup          1  COMPLETED      0:0
```

- **State** `COMPLETED` means the job finished without an error.
- **ExitCode** `0:0` also means "no error".
- A **partition** is a group of compute nodes. On LiSC, SLURM chooses it for you.
- **Account** is the name of your research group on LiSC.
- The `+` at the end of a name means the name was cut short to fit the table.

**Why are there two lines for one job?** SLURM keeps one line for the whole job (`1234567`) and one line for each **job step**: a part of the job that ran on the compute node. `1234567.batch` (cut short to `1234567.bat+`) is the step that ran your script. For a simple job like ours, the first line is enough. `-X` shows only that line:

```bash
sacct -j 1234567 -X
```

```text
JobID           JobName  Partition    Account  AllocCPUS      State ExitCode
------------ ---------- ---------- ---------- ---------- ---------- --------
1234567      count_seq+ zen4_0768+  yourgroup          1  COMPLETED      0:0
```

## Step 10: Cancel a job

Sometimes you want to stop a job, for example because you see a mistake. `scancel` cancels a job.

`sleep_job.sh` only waits for 90 seconds, so you have time to cancel it. Submit it:

```bash
sbatch sleep_job.sh
```

```text
Submitted batch job 1234568
```

Check that it is in the queue:

```bash
squeue -u $USER
```

You should see the job `sleep_te...` with the state `PENDING` or `RUNNING`. Now cancel it with **your** job ID:

```bash
scancel 1234568
```

`scancel` prints nothing when it works. Check again:

```bash
squeue -u $USER
sacct -j 1234568
```

The job is gone from `squeue`. `sacct` shows something like this:

```text
JobID           JobName  Partition    Account  AllocCPUS      State ExitCode
------------ ---------- ---------- ---------- ---------- ---------- --------
1234568      sleep_test xeon_1024+  yourgroup          1 CANCELLED+      0:0
1234568.bat+      batch             yourgroup          1  CANCELLED     0:15
```

What it means:

- Again there are two lines: the whole job (`1234568`) and the step that ran your script (`1234568.batch`), as in Step 9. Both are `CANCELLED`.
- `CANCELLED+` is cut short. The full text is `CANCELLED by yourname`: it tells you who cancelled the job.
- **ExitCode** has two numbers. The second number is the **signal** that stopped the program. A signal is a short message that tells a running program to stop. In the second line, `0:15` means the script was stopped by signal 15, the "please stop now" signal that `scancel` sends. `0:0` means that no signal is recorded on that line.
- The partition may differ from Step 9. SLURM chooses a free partition for each job.

To see the full, uncut text, ask `sacct` for wider columns with `--format` (the number after `%` is the width of the column):

```bash
sacct -j 1234568 -X --format=JobID,JobName,State%30,ExitCode
```

```text
JobID           JobName                          State ExitCode
------------ ---------- ------------------------------ --------
1234568      sleep_test          CANCELLED by yourname      0:0
```

> [!TIP]
> **Checkpoint:** `sacct` shows your sleep job as `CANCELLED`.

You can only cancel your own jobs. Be careful with `scancel -u $USER`: it cancels **all** your jobs at once.

## Step 11: VS Code, your window into LiSC

**VS Code** (Visual Studio Code) is a free **code editor**: a program for writing scripts and other text files. With the **Remote-SSH** extension (an add-on), the VS Code window runs on your laptop, but the files, the terminal and every command are on LiSC. You set this up in [SETUP.md](../SETUP.md#a5-connect-vs-code-to-lisc).

Why use it instead of only a terminal?

- You see all your folders and files, and open them with a click.
- The editor is easier than nano: you can use the mouse, copy and paste, and it shows code in colours.
- The terminal is in the same window, so you can edit a script and run it without switching programs.
- Extensions add more tools. In Part 3 you add **Claude Code**.

Find these parts of the window:

| Part | Where | What it does |
|---|---|---|
| **Remote indicator** | bottom left corner | shows `SSH: lisc` when you are connected to LiSC |
| **Explorer** | top icon in the bar on the left (two sheets of paper) | shows the folder that is open, with all its files |
| **Editor** | the big area in the middle | shows the files you open, one tab per file |
| **Terminal** | bottom; open it with **Terminal > New Terminal** | Bash on LiSC, as in Part 1 |

If the Explorer does not show the workshop folder, use **File > Open Folder...**, choose `bioinfo-basics-workshop` in your home folder, and click **OK**.

The `code` command opens a file in the editor from the VS Code terminal. If the file does not exist yet, you get a new, empty file. Try it in the `practice` folder:

<!-- skip -->

```bash
cd ~/bioinfo-basics-workshop/practice
code vscode_test.txt
```

A new tab called `vscode_test.txt` opens in the editor. Type one line, for example `Hello from VS Code`, and save with **Ctrl+S** (macOS: **Cmd+S**). Then look at the file in the terminal:

```bash
cat vscode_test.txt
```

```text
Hello from VS Code
```

The editor and the terminal see the same file, because both work on LiSC.

> [!TIP]
> **Checkpoint:** `cat vscode_test.txt` shows the line you typed in the editor.

## Step 12: Keep a history of your work with Git

You change your scripts all the time. Soon you have `job.sh`, `job_v2.sh` and `job_v2_final.sh`, and you no longer know which one worked. **Git** solves this. It is a **version control** tool: it keeps every saved version of the files in a folder.

- A folder that Git keeps track of is a **repository** (or **repo**). The workshop folder is one: you got it with `git clone` in Part 1.
- A **commit** is one saved version of your files, with a short message about what you changed. It is like a dated page in a lab notebook.

You will make your own small repository. Make a new folder in `practice` and start a repository there with `git init` ("initialise"):

```bash
cd ~/bioinfo-basics-workshop/practice
mkdir my_analysis
cd my_analysis
git init -b main
```

```text
Initialized empty Git repository in /lisc/home/user/yourname/bioinfo-basics-workshop/practice/my_analysis/.git/
```

- `-b main` gives the main line of your history the name `main`. GitHub uses the same name.
- Git keeps its history in a hidden folder called `.git`. Never change or delete it.
- The workshop repository ignores everything in `practice`, so your new repository and the workshop files do not mix.

Tell Git who you are. Every commit stores this name and email. Use your own name and email address:

```bash
git config user.name "Your Name"
git config user.email "your.name@univie.ac.at"
```

These commands print nothing. Without `--global`, they only change this one repository.

Copy the example job into the folder and ask Git what it sees with `git status`:

```bash
cp ../../02-lisc-slurm/example_job.sh .
git status
```

```text
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	example_job.sh

nothing added to commit but untracked files present (use "git add" to track)
```

**Untracked** means that Git sees the file, but does not keep its history yet. Saving a version takes two commands:

1. `git add` chooses the files for the next commit.
2. `git commit -m "..."` saves the version. The text in quotes is the **commit message**: say what you changed.

```bash
git add example_job.sh
git commit -m "Add the example job script"
```

```text
[main (root-commit) 31dcd5a] Add the example job script
 1 file changed, 19 insertions(+)
 create mode 100644 example_job.sh
```

`31dcd5a` is the short **ID** of the commit. Yours is different.

Now change the script. Open it in the editor with `code example_job.sh` (or with `nano`), change `--mem=100M` to `--mem=200M`, and save. Git notices the change:

```bash
git status
```

```text
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   example_job.sh

no changes added to commit (use "git add" and/or "git commit -a")
```

`git diff` shows exactly which lines changed. A line that starts with `-` was removed, and a line that starts with `+` was added:

```bash
git diff
```

```text
diff --git a/example_job.sh b/example_job.sh
index 41c8546..21f795d 100644
--- a/example_job.sh
+++ b/example_job.sh
@@ -2,7 +2,7 @@
 #SBATCH --job-name=count_sequences
 #SBATCH --time=00:02:00
 #SBATCH --cpus-per-task=1
-#SBATCH --mem=100M
+#SBATCH --mem=200M
 #SBATCH --output=count_sequences_%j.out
 #SBATCH --error=count_sequences_%j.err
 
```

Save this version too, and look at the history with `git log --oneline` (newest first):

```bash
git add example_job.sh
git commit -m "Ask for 200 MB of memory"
git log --oneline
```

```text
[main 71422b0] Ask for 200 MB of memory
 1 file changed, 1 insertion(+), 1 deletion(-)
71422b0 Ask for 200 MB of memory
31dcd5a Add the example job script
```

VS Code shows the same information with the mouse: the **Source Control** view in the bar on the left lists your changed files, and you can write a commit message there and click **Commit**. If VS Code does not show your new repository, open the `my_analysis` folder with **File > Open Folder...**. More in the [VS Code source control guide](https://code.visualstudio.com/docs/sourcecontrol/overview).

> [!TIP]
> **Checkpoint:** `git log --oneline` shows your two commits, and `git status` says `nothing to commit, working tree clean`.

## Step 13: GitHub, your repository online

**GitHub** is a website that stores Git repositories. Git is the tool on your computer; GitHub is a place on the internet to keep and share what Git saved. Why use it?

- **Backup:** a copy of your code outside LiSC.
- **Sharing:** others can download your code with `git clone`, as you did in Part 1.
- **Working together:** several people can work on the same project and see each other's changes.
- **Publishing:** many journals ask for the code behind a paper. A GitHub link is a common way to share it.

The workshop folder came from GitHub. Git remembers where it came from: that place is a **remote**, and its usual name is `origin`.

```bash
cd ~/bioinfo-basics-workshop
git remote -v
```

```text
origin	https://github.com/amnghn/bioinfo-basics-workshop.git (fetch)
origin	https://github.com/amnghn/bioinfo-basics-workshop.git (push)
```

You cloned the workshop with an `https://` address, so Git shows that address. If you see an address that starts with `git@github.com:` instead, the folder was cloned with **SSH**, another way to connect to GitHub (see below). Both are fine.

If the teacher changes the workshop files later, `git pull` downloads the new version:

```bash
git pull
```

```text
Already up to date.
```

If there are changes, Git lists the files it updated instead. `git log --oneline` shows the history of the workshop, newest first.

**Put your own repository on GitHub (after the workshop, optional).** You need a free GitHub account.

To send commits to GitHub, GitHub must know that it is really you. It does **not** accept your GitHub password for this. There are two ways:

- **HTTPS with a personal access token.** A **personal access token** (or **token**) is a long, secret code that you make on the GitHub website. You type it instead of a password. The address of your repository starts with `https://github.com/`. This is the easier way to start, and the steps below use it.
- **SSH with an SSH key.** An **SSH key** is a pair of files: a private key that stays on LiSC, and a public key that you give to GitHub. The address starts with `git@github.com:`. After the set-up, you never type a token or password. See [GitHub: connecting with SSH](https://docs.github.com/en/authentication/connecting-to-github-with-ssh).

A token and an SSH key are two different things. A token only works with `https://` addresses, and an SSH key only works with `git@github.com:` addresses.

1. **Make an empty repository on GitHub.** On [github.com](https://github.com), click **New** to make a new repository. Call it `my_analysis`, choose **Private**, and do not add a README. Click **Create repository**.
2. **Make a token.** On GitHub:
   1. Click your profile picture (top right), then **Settings**.
   2. In the menu on the left, click **Developer settings** (at the very bottom).
   3. Click **Personal access tokens**, then **Fine-grained tokens**, then **Generate new token**.
   4. **Token name:** something you will recognise, for example `LiSC my_analysis`.
   5. **Expiration:** choose a date, for example in three months. After that date, the token stops working, and you make a new one.
   6. **Repository access:** choose **Only select repositories**, and pick `my_analysis`. Give a token only the access it needs.
   7. **Permissions:** under the repository permissions, find **Contents** and choose **Read and write**. Git needs this to push.
   8. Click **Generate token**. **Copy the token now** and keep it somewhere safe, for example in a password manager: GitHub does not show it again.
3. **Connect your folder and push.** In your `my_analysis` folder on LiSC, connect it to GitHub and send your commits with `git push` (use your GitHub user name):

   <!-- skip -->

   ```bash
   git remote add origin https://github.com/yourgithubname/my_analysis.git
   git push -u origin main
   ```

4. **Sign in.** Git asks two questions:
   - `Username for 'https://github.com':` type your GitHub user name.
   - `Password for 'https://yourgithubname@github.com':` paste your **token** (not your password). Nothing appears on the screen while you paste. Press **Enter**.

   When it works, Git shows a few lines, including `main -> main`. Reload the repository page on GitHub: your files are there.

Git asks for the token every time you push. To make Git remember it for one hour, run this once:

<!-- skip -->

```bash
git config --global credential.helper "cache --timeout=3600"
```

Git then keeps the token in the memory of LiSC for 3600 seconds (one hour), and forgets it after that. Do not use `credential.helper store`: it saves your token in a plain text file in your home folder.

After that, the usual cycle is: edit, `git add`, `git commit`, and from time to time `git push`.

> [!WARNING]
> A token is like a password: never share it, and never put it in a script or a commit. If a token gets out, delete it on GitHub (**Settings > Developer settings > Personal access tokens**) and make a new one.
>
> Never put passwords, tokens, personal or patient data, or big data files on GitHub, not even in a private repository. GitHub blocks files larger than 100 MiB ([details](https://docs.github.com/en/repositories/working-with-files/managing-large-files/about-large-files-on-github)). Keep big data on LiSC, and put only your scripts and small results in Git.

> [!TIP]
> **Checkpoint:** you can explain to your neighbour the difference between Git and GitHub.

## Exercises

Do the exercises in your `practice` folder, so the workshop files stay unchanged. Click on "Solution" to check your answer.

**Exercise 1. Use a module in a job.** Copy `example_job.sh` to `~/bioinfo-basics-workshop/practice/seqkit_job.sh`. Change the job name to `seqkit_stats`, the log file to `seqkit_stats_%j.out` and the error file to `seqkit_stats_%j.err`. Replace the `grep` line with two lines: one that loads SeqKit, and one that runs `seqkit stats ../data/sequences.fasta`. Submit it from the `practice` folder and read the log.

<details>
<summary>Solution</summary>

```bash
cd ~/bioinfo-basics-workshop/practice
cp ../02-lisc-slurm/example_job.sh seqkit_job.sh
nano seqkit_job.sh
```

The finished script:

```bash
#!/bin/bash
#SBATCH --job-name=seqkit_stats
#SBATCH --time=00:02:00
#SBATCH --cpus-per-task=1
#SBATCH --mem=100M
#SBATCH --output=seqkit_stats_%j.out
#SBATCH --error=seqkit_stats_%j.err

echo "This job runs on:"
hostname

module load SeqKit
seqkit stats ../data/sequences.fasta

echo "Job finished."
```

Submit it and read the log (use your own job ID):

```bash
sbatch seqkit_job.sh
cat seqkit_stats_1234569.out
```

```text
##LiSC job info: the temporary directory of your job is also available read-only ...
This job runs on:
node-g06.lisc
file                     format  type  num_seqs  sum_len  min_len  avg_len  max_len
../data/sequences.fasta  FASTA   DNA         15    1,766       73    117.7      142
Job finished.
```

The path `../data` works here too, because `practice` and `data` are both inside `bioinfo-basics-workshop`.

</details>

**Exercise 2. Count something else.** Make a copy of `example_job.sh` called `practice/oak_job.sh` that counts the oak samples (*Quercus robur*) in `../data/samples.csv` instead of the sequences. Submit it. What number do you get?

<details>
<summary>Solution</summary>

Change the two work lines to:

```bash
echo "Number of oak samples:"
grep -c "Quercus robur" ../data/samples.csv
```

Change the job name and the names of the log and error files too, for example `count_oaks`, `count_oaks_%j.out` and `count_oaks_%j.err`. Then submit it from the `practice` folder with `sbatch oak_job.sh`. The log says `6`.

</details>

**Exercise 3. Find the two mistakes.** This job script does not do what its author wanted. What is wrong?

```bash
# My first job
#SBATCH --job-name=my_job
#SBATCH --time=00:02:00
echo "Starting"
#SBATCH --mem=100M
grep -c ">" ../data/sequences.fasta
```

<details>
<summary>Solution</summary>

1. The first line must be `#!/bin/bash`. Here the first line is a comment, so SLURM refuses the script and tells you that it does not start with `#!`.
2. `#SBATCH --mem=100M` comes **after** the first command (`echo`). SLURM stops reading `#SBATCH` lines at the first command, so it ignores the memory line and uses the default memory instead.

</details>

**Exercise 4. Undo a mistake with Git.** In your `my_analysis` repository, open `example_job.sh` and delete the line `hostname`. Save the file. Use Git to see what changed, and then to get the last saved version back.

<details>
<summary>Solution</summary>

```bash
cd ~/bioinfo-basics-workshop/practice/my_analysis
git status
git diff
```

`git status` says `modified:   example_job.sh`, and `git diff` shows the deleted line with a `-`:

```text
 echo "This job runs on:"
-hostname
```

`git restore` throws away the changes since the last commit, so use it with care. Then check:

```bash
git restore example_job.sh
git status
```

```text
On branch main
nothing to commit, working tree clean
```

The line `hostname` is back. This only works for changes you have not committed yet. To go back to an older commit, there are other Git commands: ask a helper, or see the [Git book](https://git-scm.com/book/en/v2).

</details>

## Common problems

**I cannot connect from home: "Connection refused" or "timed out"**
LiSC only accepts connections from the networks of its member institutions, such as the University of Vienna. From outside, switch on the university VPN ([UniVPN](https://zid.univie.ac.at/en/vpn/)) first. Or unlock your connection for 12 hours on the [LiSC firewall page](https://lisc.univie.ac.at/firewall/) ([help](https://wiki.lisc.univie.ac.at/access/gettingstarted/firewall)). At the University of Vienna, eduroam works without VPN.

**`module: command not found` or `sbatch: command not found`**
You are probably not on LiSC (for example, you are in a Codespace or a terminal on your laptop). Check with `hostname`.

**`seqkit: command not found` in my error file**
The job script needs its own `module load SeqKit` line. A module that you loaded in your terminal is not always loaded inside the job. Putting the `module load` line in the script is the safe way.

**My job stays `PENDING` for a long time**
The cluster is busy, or you asked for a lot of resources. For the workshop jobs this should only take a moment. If it takes more than a few minutes, ask a helper.

**I cannot find the log file**
The log file is written in the folder where you typed `sbatch`. Run `pwd` and `ls`. If you submitted from another folder, look there.

**My job failed, but the log file does not say why**
Look in the error file (`.err`). Error messages go there, not into the log file.

**The error file says `No such file or directory`**
The job runs in the folder where you typed `sbatch`. A relative path like `../data/sequences.fasta` only works from a folder next to `data`, such as `02-lisc-slurm` or `practice`. Submit from the right folder, or use the full path `~/bioinfo-basics-workshop/data/sequences.fasta`.

**The job state is `TIMEOUT` or `OUT_OF_MEMORY`**
The job needed more time or memory than you asked for. Increase `--time` or `--mem` a little, and submit it again.

**`code: command not found`**
The `code` command only works in the terminal inside VS Code (**Terminal > New Terminal**), not in a separate SSH terminal or PowerShell window. You can always open a file with a double-click in the Explorer instead.

**Git says `fatal: not a git repository`**
You are not inside a repository. Go into one first, for example `cd ~/bioinfo-basics-workshop/practice/my_analysis`, and check with `pwd`.

**`git commit` says `no changes added to commit`**
You forgot `git add`. Run `git add` with the file name first, then `git commit` again.

**My commit shows a strange name or email, or Git says they were "configured automatically"**
You skipped `git config user.name` and `git config user.email`. Run them now. Your next commits will use the right name.

**`git push` asks for a password, and then fails**
GitHub does not accept your account password for `git push`. Paste a personal access token instead (see Step 13). If it still fails, check three things: the token has not expired, it can access this repository, and it has **Contents: Read and write**.

---

When you are done, try the quiz: [quiz.md](quiz.md). More about Git: the free [Pro Git book](https://git-scm.com/book/en/v2). Next part: [Part 3: Claude Code](../03-claude-code/tutorial.md). More help: the [LiSC wiki](https://wiki.lisc.univie.ac.at).
