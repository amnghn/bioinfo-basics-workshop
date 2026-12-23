# Part 3 tutorial: Claude Code

Time: about 23 minutes. You need the workshop files in `~/bioinfo-basics-workshop` and VS Code connected to LiSC.

**How to use this tutorial**

- Text in a grey box that starts with a request (not a command) is something you **type into the Claude Code chat**, not into the terminal. Each of these boxes says which.
- Claude's answers are different every time. Your answers will not look exactly like the examples here. That is normal.
- Read everything Claude wants to do **before** you approve it.

> [!NOTE]
> **No paid Claude plan?** Claude Code needs a paid Claude plan or a Claude Console account (see [Step 1](#step-1-open-claude-code)). If you do not have one, sit with a neighbour and work together: you read the requests and check the results, they type. Or watch the demo on the screen. You can still do Steps 5, 7 and 8 yourself in the terminal.
>
> **No LiSC account?** You can try the same steps in your Codespace if you have a Claude plan [TODO: check: installing the Claude Code extension in a Codespace]. At the end, run the job script with `bash` instead of `sbatch`.

## Contents

- [Step 1: Open Claude Code](#step-1-open-claude-code)
- [Step 2: Open the workshop folder and choose a mode](#step-2-open-the-workshop-folder-and-choose-a-mode)
- [Step 3: Ask for a plan](#step-3-ask-for-a-plan)
- [Step 4: Permission requests](#step-4-permission-requests)
- [Step 5: Give Claude house rules with CLAUDE.md](#step-5-give-claude-house-rules-with-claudemd)
- [Step 6: Guided exercise: let Claude write a SLURM job](#step-6-guided-exercise-let-claude-write-a-slurm-job)
- [Step 7: Check the script yourself](#step-7-check-the-script-yourself)
- [Step 8: Submit the job yourself](#step-8-submit-the-job-yourself)
- [Exercises](#exercises)
- [Common problems](#common-problems)

## Step 1: Open Claude Code

**Claude Code** is an **AI assistant** that can read your files, write code and run commands for you. It always works in a folder that you choose. It asks for your permission before it changes files and before it runs most commands.

**Install the extension** (skip this if you did it before the workshop, see [SETUP.md](../SETUP.md#claude-code-optional)):

1. In VS Code, connected to LiSC, open the **Extensions** view: click the four squares on the left, or press **Ctrl+Shift+X** (macOS: **Cmd+Shift+X**).
2. Search for **Claude Code**. Choose the one by **Anthropic**.
3. Click **Install**. If VS Code offers to install it "in SSH: ..." (on LiSC), choose that. [TODO: check the exact button text in a Remote-SSH window]

**Open the Claude Code panel:**

- Open any file (for example `README.md`), then click the **Claude icon** (an orange starburst) at the top right of the editor.
- Or press **Ctrl+Shift+P** (macOS: **Cmd+Shift+P**), type `Claude Code: Open in New Tab` and press **Enter**.

**Sign in:** the first time, the panel shows a sign-in screen. Click **Claude.ai subscription** (or **Anthropic Console** if you pay for API use). Finish signing in in your web browser. If the browser does not open by itself, the panel shows a link. Open it, copy the code that you get, paste it into the panel and click **Continue**.

Claude Code works with a paid Claude plan (Pro, Max, Ultra, Team or Enterprise) or a Claude Console account. The free Claude plan is not enough.

## Step 2: Open the workshop folder and choose a mode

Claude works in the folder that is open in VS Code. Open the workshop folder:

1. Menu **File > Open Folder...**
2. Type `/lisc/home/user/yourname/bioinfo-basics-workshop` (with your user name) and click **OK**.
3. Open the Claude Code panel again (Step 1).

Now choose the **permission mode**. The mode decides how much Claude may do without asking you. Click the **mode name** at the bottom of the prompt box (the box where you type), and choose **Plan**.

| Mode | What it does |
|---|---|
| **Plan** | Claude looks at your files and writes a plan. It waits for your OK before it changes files. |
| **Manual** | Claude asks you before every file change and before most commands. |
| **Accept edits** | Claude changes files without asking. |
| **Auto**, **Bypass permissions** | Claude asks less, or not at all. |

> [!WARNING]
> In new versions of Claude Code, a session may start in **Auto** mode. Always check the mode name before you send a request. Today, use only **Plan** or **Manual**.

Your first request only reads. Type this into the **Claude Code chat** and press **Enter**:

```text
Tell me what is in the data folder and what each file contains. Do not change anything.
```

Claude may ask to read files or to run a command like `ls data`. Read the request, and approve it if you understand it. The answer should mention the 15 sequences, the sample sheet and the lab notes.

## Step 3: Ask for a plan

In **Plan** mode, Claude first explores and then tells you what it **would** do. This is the best way to start any real task: you see the plan before anything happens.

Type this into the **Claude Code chat**:

```text
I want to know how many samples there are for each species in data/samples.csv.
Plan how you would do this with simple Bash commands. Explain each command in simple words.
Do not change any files.
```

Read the plan. It probably uses commands you have not learned yet, such as `cut`, `sort` and `uniq`. That is fine, as long as it explains them. Ask a follow-up question if anything is unclear, for example:

```text
What does uniq -c do? Explain it with a tiny example.
```

## Step 4: Permission requests

Now let Claude run the commands. Switch the mode to **Manual** (click the mode name again). Then type into the **Claude Code chat**:

```text
Please run your plan now and show me the result.
```

Claude shows a **permission request** before it runs a command. It shows the exact command and asks "Do you want to proceed?". The choices look like this:

- **Yes**: run it this one time.
- **Yes, and don't ask again for ...**: run it, and allow similar commands in the future without asking. Do not use this today.
- **No**: do not run it. You can then type what Claude should do instead.

Before you choose, ask yourself three questions:

1. Do I understand what this command does?
2. Does it only read, or does it change or delete something?
3. Is it light enough for the login node?

If the answer to any question is "no" or "not sure", choose **No** and ask Claude to explain.

The result should be:

```text
      4 Arabidopsis thaliana
      5 Fagus sylvatica
      6 Quercus robur
```

> [!TIP]
> **Checkpoint:** check one number yourself, in the terminal, with a command from Part 1. Do you get the same number as Claude?
>
> ```bash
> grep -c "Quercus robur" ~/bioinfo-basics-workshop/data/samples.csv
> ```
>
> ```text
> 6
> ```

## Step 5: Give Claude house rules with CLAUDE.md

A **`CLAUDE.md`** file is a text file with notes and rules for Claude. If it is in the folder where you start Claude Code, Claude reads it at the start of every session. You write your rules once, and you do not have to repeat them in every request.

The workshop has an example. In the **terminal**, copy it to the main workshop folder and look at it:

```bash
cd ~/bioinfo-basics-workshop
cp 03-claude-code/example_CLAUDE.md CLAUDE.md
cat CLAUDE.md
```

```text
# Notes for Claude

This folder holds the files of a beginner bioinformatics workshop.
We work on LiSC, the computing cluster of the University of Vienna.

- I am a beginner. Explain each command in simple words before you run it.
- We are on a shared login node. Never run heavy work here.
- SLURM jobs for this workshop use at most 1 CPU, 100 MB of memory and 5 minutes.
- Never submit jobs with sbatch yourself. Write the script, and I will submit it.
- Never delete files.
- Put new files in the practice/ folder.
```

Claude reads `CLAUDE.md` when a session starts, so start a **new** conversation: press **Ctrl+Shift+P** (macOS: **Cmd+Shift+P**) and choose `Claude Code: Open in New Tab`. Check the mode again (**Plan**). Then ask in the **Claude Code chat**:

```text
Which rules do you have to follow in this folder?
```

It should list the rules from your `CLAUDE.md`.

> [!TIP]
> **Checkpoint:** Claude repeats your house rules, for example "never delete files".

## Step 6: Guided exercise: let Claude write a SLURM job

Now connect Part 2 and Part 3. Claude writes a job script, you check it, and **you** submit it.

Make sure the mode is **Plan**. Copy this request into the **Claude Code chat**:

```text
Please write a SLURM job script called practice/count_species_job.sh.
It should:
- count the sequences in data/sequences.fasta
- count how many samples of each species are in data/samples.csv
- ask for 1 CPU, 100 MB of memory and at most 2 minutes
- write its log to a file called count_species_%j.out
- write its error messages to a file called count_species_%j.err
I will submit it myself from the bioinfo-basics-workshop folder.
Show me your plan first. Do not submit the job.
```

Look at what makes this a good request:

- It names the **file** to create and the **input files**.
- It says exactly **what to count**.
- It gives the **resources** and the names of the **log and error files**.
- It gives **context**: where you will submit it from.
- It sets **limits**: plan first, do not submit.

Read the plan. If you are happy with it, approve it. Claude then shows the new file and asks for permission to create it. Read it and choose **Yes**.

## Step 7: Check the script yourself

Never trust a script just because an AI wrote it. Open `practice/count_species_job.sh` in VS Code, or look at it in the terminal:

```bash
cat ~/bioinfo-basics-workshop/practice/count_species_job.sh
```

Your script will look a little different, but it should be something like this:

```bash
#!/bin/bash
#SBATCH --job-name=count_species
#SBATCH --time=00:02:00
#SBATCH --cpus-per-task=1
#SBATCH --mem=100M
#SBATCH --output=count_species_%j.out
#SBATCH --error=count_species_%j.err

echo "Number of sequences:"
grep -c ">" data/sequences.fasta

echo "Samples per species:"
cut -d, -f2 data/samples.csv | tail -n +2 | sort | uniq -c
```

Go through this checklist:

- [ ] The first line is `#!/bin/bash`.
- [ ] All `#SBATCH` lines come before the first command.
- [ ] It asks for 1 CPU, 100 MB (`100M`) and at most 2 minutes (`00:02:00`).
- [ ] The log file is `count_species_%j.out`, and the error file is `count_species_%j.err`.
- [ ] The paths start with `data/`, which works because you submit from the `bioinfo-basics-workshop` folder.
- [ ] There is no `rm`, no `sbatch`, and nothing that downloads or installs software.
- [ ] You understand every line. If not, ask Claude: `Explain line 10 of practice/count_species_job.sh in simple words.`

If something is wrong, tell Claude what is wrong and ask it to fix it. Then check again.

## Step 8: Submit the job yourself

In the **terminal**, go to the main workshop folder and submit the job:

```bash
cd ~/bioinfo-basics-workshop
sbatch practice/count_species_job.sh
```

```text
Submitted batch job 1234570
```

Check the queue and then read the log (use **your** job ID):

```bash
squeue -u $USER
cat count_species_1234570.out
```

```text
##LiSC job info: the temporary directory of your job is also available read-only ...
Number of sequences:
15
Samples per species:
      4 Arabidopsis thaliana
      5 Fagus sylvatica
      6 Quercus robur
```

Now **check the result**. Do these numbers match what you found before?

- Number of sequences: Part 2 gave `15`.
- Oak samples: Part 1 gave `6` (`grep -c "Quercus robur" data/samples.csv`).

> [!TIP]
> **Checkpoint:** your log shows 15 sequences and the numbers 4, 5 and 6. You asked an AI for a script, checked it, ran it on a cluster, and checked the result. That is the whole workflow!

> [!NOTE]
> **No LiSC account?** Run the script with Bash instead: `cd ~/bioinfo-basics-workshop` and then `bash practice/count_species_job.sh`. The result appears on your screen.

## Exercises

Click on "Solution" to see an example answer. There is more than one good answer.

**Exercise 1. Improve a vague request.** A colleague types this into Claude Code: `fix my script`. Rewrite it as a good request. Imagine that the script is `practice/oak_job.sh` from Part 2 and that its log says `No such file or directory`.

<details>
<summary>Solution</summary>

```text
My SLURM job script practice/oak_job.sh fails. The log file says
"No such file or directory". I submitted it with "sbatch oak_job.sh"
from the practice folder. Please find out why, explain the problem
in simple words, and suggest a fix. Show me the plan first.
Do not submit any jobs.
```

It names the file, shows the exact error, says how the job was submitted, and asks for an explanation and a plan before any change.

</details>

**Exercise 2. Which requests would you approve?** Claude asks for permission to run each of these commands. For each one: Yes or No?

1. `head -n 5 data/samples.csv`
2. `rm -r ~/bioinfo-basics-workshop/data`
3. `sbatch --cpus-per-task=64 --mem=500G big_job.sh`

<details>
<summary>Solution</summary>

1. **Yes.** It only shows the first 5 lines of a small file.
2. **No!** It deletes the whole `data` folder, with no undo. Your `CLAUDE.md` even says "Never delete files".
3. **No.** It submits a job with 64 CPUs and 500 GB of memory. That is far more than a workshop needs, and your rules say that you submit jobs yourself.

</details>

**Exercise 3. Let Claude explain.** Choose a line in your job script that you did not fully understand, for example the line with `cut`, `sort` and `uniq`. Ask Claude to explain it in simple words, piece by piece. Then test one piece yourself in the terminal.

<details>
<summary>Solution</summary>

A good question:

```text
Explain this line piece by piece, in simple words, for a beginner:
cut -d, -f2 data/samples.csv | tail -n +2 | sort | uniq -c
```

A good answer says something like:

- `cut -d, -f2` takes column 2 (the species), using the comma as the separator.
- `tail -n +2` starts at line 2, so it drops the header line.
- `sort` puts the names in order, so equal names stand next to each other.
- `uniq -c` joins equal neighbouring lines and counts them.

Test the first piece yourself:

```bash
cut -d, -f2 data/samples.csv | head -n 3
```

```text
species
Quercus robur
Fagus sylvatica
```

</details>

## Common problems

**I cannot see the Claude icon**
Open a file first: the icon is at the top right of the editor. Check that the extension is installed in the window that is connected to LiSC (the bottom left corner shows `SSH: ...`). You can always use **Ctrl+Shift+P** (macOS: **Cmd+Shift+P**) and `Claude Code: Open in New Tab`.

**Sign-in does not work, or it says I have no access**
Claude Code needs a paid Claude plan or a Claude Console account. If your browser did not open, use the link in the panel and paste the code back. If it still does not work, work together with a neighbour.

**Claude works in the wrong folder**
Claude works in the folder that is open in VS Code. Use **File > Open Folder...** and choose `bioinfo-basics-workshop`. Then start a new conversation.

**Claude started something that takes very long**
Click the **Stop** button (it appears where the send arrow is while Claude is working). In the terminal, **Ctrl+C** stops a command. If a job is running that you did not want, use `scancel` from Part 2.

**Claude says something that is not true**
This happens. Tell it what you see, for example: "The log says 14, not 15. Please check again." Then check its new answer yourself.

**Claude does not follow my CLAUDE.md**
`CLAUDE.md` must be in the folder that is open in VS Code, and Claude reads it when a session starts. Start a new conversation after you change it.

**The mode says Auto or Bypass permissions**
Click the mode name and change it to **Plan** or **Manual** before you send your next request.

---

When you are done, try the quiz: [quiz.md](quiz.md). Back to the [overview](../README.md).

More about Claude Code: the official [Claude Code documentation](https://code.claude.com/docs/en/overview).
