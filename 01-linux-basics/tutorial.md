# Part 1 tutorial: Linux and Bash basics

Time: about 45 minutes. Work at your own speed. If you get stuck, ask a helper or your neighbour.

**How to use this tutorial**

- Each step has a short explanation, a grey box with commands, and the output you should see.
- Copy each command into your terminal and press **Enter**. Typing it yourself is even better: you learn faster.
- Lines that start with `#` are **comments**. Bash ignores them. They are only there to explain.
- Where you see `yourname`, you will see your own user name.

> [!NOTE]
> **No LiSC account? Do this instead.** You can do this whole tutorial in **GitHub Codespaces**. A Codespace is a small Linux computer in your web browser. See [SETUP.md](../SETUP.md#option-b-github-codespaces-no-lisc-account) for how to open one. Your paths will look a bit different (for example `/home/vscode` instead of `/lisc/home/user/yourname`). That is fine.

## Contents

- [Step 0: Open a terminal](#step-0-open-a-terminal)
- [Step 1: Where am I?](#step-1-where-am-i)
- [Step 2: Get the workshop files](#step-2-get-the-workshop-files)
- [Step 3: List files in more detail](#step-3-list-files-in-more-detail)
- [Step 4: Move between folders](#step-4-move-between-folders)
- [Step 5: Create, copy, move and delete](#step-5-create-copy-move-and-delete)
- [Step 6: Look inside files](#step-6-look-inside-files)
- [Step 7: Search with grep and the wildcard](#step-7-search-with-grep-and-the-wildcard)
- [Step 8: Pipes and redirection](#step-8-pipes-and-redirection)
- [Step 9: Edit a file with nano](#step-9-edit-a-file-with-nano)
- [Step 10: Get help and save typing](#step-10-get-help-and-save-typing)
- [Step 11: Write and run a tiny script](#step-11-write-and-run-a-tiny-script)
- [Exercises](#exercises)
- [Common problems](#common-problems)

## Step 0: Open a terminal

A **terminal** is a window where you type commands. The **shell** is the program inside it that reads your commands and runs them. Today the shell is **Bash**.

- **On LiSC with VS Code:** connect to LiSC first (see [SETUP.md](../SETUP.md#a5-connect-vs-code-to-lisc)). The bottom left corner of VS Code shows `SSH: lisc`. Then open the menu **Terminal > New Terminal**.
- **On LiSC with a plain terminal:** open PowerShell (Windows) or Terminal (macOS, Linux) on your laptop and type `ssh yourname@login01.lisc.univie.ac.at` (see [SETUP.md](../SETUP.md#a3-connect-with-a-terminal)).
- **In Codespaces:** a terminal is already open at the bottom of the screen. If not, use the menu (three lines, top left) **Terminal > New Terminal**.

You see a **prompt**. It ends with `$` and means "I am ready for a command". On LiSC it looks something like this:

```text
[yourname@login01 ~]$
```

## Step 1: Where am I?

`pwd` means "print working directory". A **directory** is the same as a folder. Your **working directory** is the folder you are in right now.

```bash
cd ~
pwd
```

```text
/lisc/home/user/yourname
```

`cd ~` took you to your **home folder**. This is your own folder on LiSC. The `~` sign is a short name for it.

`ls` means "list". It shows what is in the current folder.

```bash
ls
```

If your home folder is new, `ls` shows nothing at all. That is fine. If you have used LiSC before, you see your own files.

## Step 2: Get the workshop files

**Git** is a tool that keeps track of versions of files. **GitHub** is a website that stores projects made with Git. `git clone` downloads a copy of a project to your folder.

Make sure you are in your home folder, then download the workshop files:

```bash
cd ~
git clone https://github.com/amnghn/bioinfo-basics-workshop.git
```

```text
Cloning into 'bioinfo-basics-workshop'...
```

You may see a few more lines about "objects". That is normal.

Now go into the new folder and look around:

```bash
cd bioinfo-basics-workshop
ls
```

```text
01-linux-basics  02-lisc-slurm  03-claude-code  data  README.md  SETUP.md
```

The order of the names may be a little different on your computer.

> [!TIP]
> **Checkpoint:** `ls` shows `data` and the three folders `01-linux-basics`, `02-lisc-slurm` and `03-claude-code`. If you see `fatal: destination path 'bioinfo-basics-workshop' already exists`, you already have a copy. Just run `cd ~/bioinfo-basics-workshop` and go on.

## Step 3: List files in more detail

A command can have **options**. An option changes how the command works. Options start with a minus sign `-`. A command can also have an **argument**: the thing it works on.

In `ls -l data`, `ls` is the command, `-l` is the option ("long list") and `data` is the argument (the folder to list).

```bash
ls -l data
```

```text
total 2
-rw-r--r-- 1 yourname yourgroup 1594 Dec 22 18:43 notes.txt
-rw-r--r-- 1 yourname yourgroup 1092 Dec 22 18:43 README.md
-rw-r--r-- 1 yourname yourgroup  754 Dec 22 18:43 samples.csv
-rw-r--r-- 1 yourname yourgroup 2129 Dec 22 18:43 sequences.fasta
```

Each line is one file. The number before the date is the file size in **bytes** (one byte is about one letter). The dates and the number after `total` will be different for you.

The option `-a` means "all". It also shows **hidden** files. Hidden files have names that start with a dot.

```bash
ls -a
```

```text
.  ..  01-linux-basics  02-lisc-slurm  03-claude-code  data  .devcontainer  .git  .gitignore  README.md  SETUP.md
```

Two names are special:

- `.` means "this folder".
- `..` means "the folder one level up".

## Step 4: Move between folders

`cd` means "change directory". It takes you to another folder.

```bash
cd data
pwd
```

```text
/lisc/home/user/yourname/bioinfo-basics-workshop/data
```

Go back up one level with `..`:

```bash
cd ..
pwd
```

```text
/lisc/home/user/yourname/bioinfo-basics-workshop
```

A **path** is the address of a file or folder. There are two kinds:

- An **absolute path** starts at the very top of the file system, the **root**, written `/`. It works from anywhere. Example: `/lisc/home/user/yourname/bioinfo-basics-workshop/data`
- A **relative path** starts from the folder you are in now. Example: `data`

`~` is a short way to write your home folder. So `~/bioinfo-basics-workshop/data` works from anywhere, like an absolute path:

```bash
cd ~/bioinfo-basics-workshop/data
ls
```

```text
notes.txt  README.md  samples.csv  sequences.fasta
```

You can also list another folder without going there. From `data`, the folder `01-linux-basics` is one level up and then down:

```bash
ls ../01-linux-basics
```

```text
quiz.md  slides.html  slides.pdf  tutorial.md
```

Now go back to the main workshop folder. **All the next steps start from here.**

```bash
cd ~/bioinfo-basics-workshop
```

> [!TIP]
> **Checkpoint:** run `pwd`. The answer ends with `/bioinfo-basics-workshop`. If not, run `cd ~/bioinfo-basics-workshop` again.

## Step 5: Create, copy, move and delete

You will now make a folder called `practice` for your own work. Nothing you do there can break the workshop files.

`mkdir` means "make directory". `touch` makes a new, empty file.

```bash
mkdir practice
cd practice
touch empty.txt
ls
```

```text
empty.txt
```

`cp` means "copy". It needs two arguments: what to copy, and where to put the copy. Here we copy the sample sheet from `../data` into the current folder under a new name:

```bash
cp ../data/samples.csv my_samples.csv
ls
```

```text
empty.txt  my_samples.csv
```

`mv` means "move". It also **renames** a file:

```bash
mv my_samples.csv samples_copy.csv
ls
```

```text
empty.txt  samples_copy.csv
```

`rm` means "remove". It deletes a file.

> [!WARNING]
> **`rm` deletes for ever.** There is no recycle bin and no undo. Always read your `rm` command twice before you press Enter.

```bash
rm empty.txt
ls
```

```text
samples_copy.csv
```

Go back to the main workshop folder:

```bash
cd ..
```

> [!TIP]
> **Checkpoint:** `ls practice` shows only `samples_copy.csv`.

## Step 6: Look inside files

`cat` prints a whole file to the screen. It is good for short files. The sample sheet is a **CSV** file ("comma-separated values"): a table saved as text, with commas between the columns.

```bash
cat data/samples.csv
```

```text
sample_id,species,location,date,collector
S01,Quercus robur,Wienerwald,2025-04-03,Anna
S02,Fagus sylvatica,Lainzer Tiergarten,2025-04-03,Ben
S03,Arabidopsis thaliana,Donauinsel,2025-04-10,Anna
S04,Quercus robur,Lobau,2025-04-10,Chen
S05,Fagus sylvatica,Wienerwald,2025-04-17,Ben
S06,Quercus robur,Lobau,2025-05-02,Chen
S07,Arabidopsis thaliana,Wienerwald,2025-05-02,Anna
S08,Fagus sylvatica,Donauinsel,2025-05-08,Ben
S09,Quercus robur,Lainzer Tiergarten,2025-05-08,Chen
S10,Arabidopsis thaliana,Wienerwald,2025-05-15,Anna
S11,Fagus sylvatica,Lobau,2025-05-22,Ben
S12,Quercus robur,Donauinsel,2025-06-05,Chen
S13,Arabidopsis thaliana,Lainzer Tiergarten,2025-06-05,Anna
S14,Fagus sylvatica,Wienerwald,2025-06-12,Ben
S15,Quercus robur,Lobau,2025-06-12,Chen
```

For long files, `less` is better. It shows one screen at a time.

<!-- skip -->
```bash
less data/notes.txt
```

Inside `less`:

- **Space** or the **down arrow**: move down
- **b** or the **up arrow**: move back up
- **q**: quit and return to the prompt

`head` shows the first 10 lines of a file:

```bash
head data/notes.txt
```

```text
Lab notebook: tree and cress samples, spring 2025
=================================================
2025-04-03 Collected leaves from S01 (oak) and S02 (beech).
2025-04-03 Leaves stored in silica gel. Weather dry and sunny.
2025-04-04 DNA extraction for S01 and S02. Both look good.
2025-04-10 Collected S03 (cress) and S04 (oak).
2025-04-11 DNA extraction for S03 and S04.
2025-04-11 S04 extraction failed. Not enough leaf tissue.
2025-04-14 Repeated DNA extraction for S04. Good result this time.
2025-04-17 Collected S05 (beech) in the Wienerwald.
```

The option `-n` sets how many lines you want:

```bash
head -n 3 data/samples.csv
```

```text
sample_id,species,location,date,collector
S01,Quercus robur,Wienerwald,2025-04-03,Anna
S02,Fagus sylvatica,Lainzer Tiergarten,2025-04-03,Ben
```

`tail` shows the last lines of a file:

```bash
tail -n 2 data/notes.txt
```

```text
2025-07-01 Sequences received. Saved as sequences.fasta.
2025-07-02 Sample sheet updated. Saved as samples.csv.
```

`wc -l` counts the lines in a file ("word count", option `-l` for lines):

```bash
wc -l data/samples.csv
```

```text
16 data/samples.csv
```

16 lines: 1 header line plus 15 samples.

Now look at the sequence file. It is in **FASTA** format: each sequence has a header line that starts with `>`, followed by the DNA letters on one or more lines.

```bash
head -n 4 data/sequences.fasta
```

```text
>S01 Quercus robur
TCAAAGATATGCTGGGTAGAGGTCGAGGTTATTATTTGTTACCAATTCTCATTGTGTTTC
GGAACTTGCGTTTTA
>S02 Fagus sylvatica
```

```bash
wc -l data/sequences.fasta
```

```text
55 data/sequences.fasta
```

The file has 55 lines, but **not** 55 sequences. Long sequences use more than one line. You will count the real number of sequences in the next step.

## Step 7: Search with grep and the wildcard

`grep` searches a file. It prints every line that contains the text you give it. Put the text in quotes.

```bash
grep "Wienerwald" data/samples.csv
```

```text
S01,Quercus robur,Wienerwald,2025-04-03,Anna
S05,Fagus sylvatica,Wienerwald,2025-04-17,Ben
S07,Arabidopsis thaliana,Wienerwald,2025-05-02,Anna
S10,Arabidopsis thaliana,Wienerwald,2025-05-15,Anna
S14,Fagus sylvatica,Wienerwald,2025-06-12,Ben
```

Which steps failed in the lab?

```bash
grep "failed" data/notes.txt
```

```text
2025-04-11 S04 extraction failed. Not enough leaf tissue.
2025-05-12 PCR for S06 to S09. S08 failed.
2025-06-16 PCR for S10 to S15. S13 failed.
```

The option `-c` counts the matching lines instead of printing them. Every FASTA header starts with `>`, so this counts the sequences:

```bash
grep -c ">" data/sequences.fasta
```

```text
15
```

`grep` cares about capital letters. The option `-i` ("ignore case") finds both `DNA` and `dna`:

```bash
grep -c "DNA" data/notes.txt
grep -c -i "dna" data/notes.txt
```

```text
7
8
```

The **wildcard** `*` means "any characters". `data/*.csv` means "every file in `data` whose name ends in `.csv`":

```bash
ls data/*.csv
```

```text
data/samples.csv
```

`data/*` means "every file in `data`":

```bash
ls data/*
```

```text
data/notes.txt  data/README.md  data/samples.csv  data/sequences.fasta
```

> [!TIP]
> **Checkpoint:** `grep -c ">" data/sequences.fasta` prints `15`.

## Step 8: Pipes and redirection

A **pipe**, written `|`, sends the output of one command into the next command. Here `grep` finds the header lines, and `wc -l` counts them:

```bash
grep ">" data/sequences.fasta | wc -l
```

```text
15
```

How many oak samples (*Quercus robur*) are there?

```bash
grep "Quercus" data/samples.csv | wc -l
```

```text
6
```

**Redirection** saves the output in a file instead of showing it on the screen.

- `>` writes the output to a file. If the file already exists, it is **replaced**.
- `>>` adds the output to the **end** of a file.

Save all FASTA headers in a new file, then look at the first three lines:

```bash
grep ">" data/sequences.fasta > practice/headers.txt
head -n 3 practice/headers.txt
```

```text
>S01 Quercus robur
>S02 Fagus sylvatica
>S03 Arabidopsis thaliana
```

`echo` simply prints the text you give it. Use it with `>` and `>>` to write a small log file:

```bash
echo "Analysis by: yourname" > practice/log.txt
echo "Number of sequences: 15" >> practice/log.txt
cat practice/log.txt
```

```text
Analysis by: yourname
Number of sequences: 15
```

Now see what happens if you use `>` by mistake:

```bash
echo "Oops" > practice/log.txt
cat practice/log.txt
```

```text
Oops
```

The first two lines are gone. `>` replaced the whole file.

## Step 9: Edit a file with nano

**nano** is a simple text editor that runs inside the terminal. Open a new file:

<!-- skip -->
```bash
nano practice/my_notes.txt
```

Type these two lines:

<!-- file: practice/my_notes.txt -->
```text
My first notes on LiSC.
Today I learned grep and pipes.
```

Then:

1. Press **Ctrl+O** (the letter O) to save. nano asks for the file name. Press **Enter** to accept it.
2. Press **Ctrl+X** to exit nano.

The bottom of the nano screen shows these shortcuts. The `^` sign means the **Ctrl** key.

Check your file:

```bash
cat practice/my_notes.txt
```

```text
My first notes on LiSC.
Today I learned grep and pipes.
```

> [!TIP]
> **Checkpoint:** `cat practice/my_notes.txt` shows your two lines.

## Step 10: Get help and save typing

Most commands have a short help text. Add `--help`. The help for `ls` is long, so send it to `head` with a pipe:

```bash
ls --help | head -n 2
```

```text
Usage: ls [OPTION]... [FILE]...
List information about the FILEs (the current directory by default).
```

`man` opens the full **manual** for a command. It works like `less`: use the arrow keys, and press **q** to quit. (`man` does not work in a Codespace. There, use `--help`.)

<!-- skip -->
```bash
man ls
```

Two keys save a lot of typing:

- **Tab** completes names. Type `head data/sam` and press **Tab**. Bash fills in `samples.csv` for you. Press **Enter** to run it.
- The **up arrow** brings back your last commands. Press it a few times, then press **Enter** to run one again.

One more key: **Ctrl+C** stops a command that is running. Use it if the terminal seems stuck.

## Step 11: Write and run a tiny script

A **script** is a text file full of commands. You save it once and run it again whenever you like. This makes your work easy to repeat.

Open a new file with nano:

<!-- skip -->
```bash
nano practice/count_sequences.sh
```

Type (or paste) these lines:

<!-- file: practice/count_sequences.sh -->
```bash
#!/bin/bash
# Count the sequences in a FASTA file
file="data/sequences.fasta"
echo "Counting sequences in $file"
grep -c ">" "$file"
```

What the lines mean:

- `#!/bin/bash` tells the computer that this is a Bash script. It must be the first line.
- `# Count ...` is a comment for humans.
- `file="data/sequences.fasta"` makes a **variable**. A variable is a name that stores a value. There are no spaces around `=`.
- `$file` uses the value of the variable.

Save with **Ctrl+O** and **Enter**, then exit with **Ctrl+X**. Now run the script with `bash`:

```bash
bash practice/count_sequences.sh
```

```text
Counting sequences in data/sequences.fasta
15
```

> [!TIP]
> **Checkpoint:** the script prints `15`. If it prints `No such file or directory`, check that you are in `~/bioinfo-basics-workshop` (`pwd`). The path `data/sequences.fasta` is relative, so it only works from there.

**Bonus: a simple loop.** A **loop** repeats commands for several things. This loop runs `wc -l` once for each file that ends in `.csv` or `.fasta`:

```bash
for f in data/*.csv data/*.fasta
do
    wc -l "$f"
done
```

```text
16 data/samples.csv
55 data/sequences.fasta
```

## Exercises

Try each exercise yourself first. Then click on "Solution" to check.

**Exercise 1.** How many samples were collected in the Wienerwald? Use one command.

<details>
<summary>Solution</summary>

```bash
grep -c "Wienerwald" data/samples.csv
```

```text
5
```

`grep -c` counts the lines that contain the word.

</details>

**Exercise 2.** Save all oak (*Quercus robur*) samples from `data/samples.csv` in a new file `practice/oak_samples.csv`. Then count the lines in the new file.

<details>
<summary>Solution</summary>

```bash
grep "Quercus robur" data/samples.csv > practice/oak_samples.csv
wc -l practice/oak_samples.csv
```

```text
6 practice/oak_samples.csv
```

`>` saves the output of `grep` in a file. There is no header line, because the header does not contain "Quercus robur".

</details>

**Exercise 3.** Five sequences contain the short pattern `GAATTC`. (This is where an enzyme called EcoRI cuts DNA.) Change your script `practice/count_sequences.sh` so it also prints how many lines contain `GAATTC`. Use the variable `$file`.

<details>
<summary>Solution</summary>

Open the script with `nano practice/count_sequences.sh` and add two lines at the end:

<!-- file: practice/count_sequences.sh -->
```bash
#!/bin/bash
# Count the sequences in a FASTA file
file="data/sequences.fasta"
echo "Counting sequences in $file"
grep -c ">" "$file"
echo "Lines with GAATTC:"
grep -c "GAATTC" "$file"
```

Run it:

```bash
bash practice/count_sequences.sh
```

```text
Counting sequences in data/sequences.fasta
15
Lines with GAATTC:
5
```

</details>

## Common problems

**"No such file or directory"**
You are probably in the wrong folder, or the name has a typo. Run `pwd` to see where you are and `ls` to see what is there. Most steps expect you to be in `~/bioinfo-basics-workshop`. Use **Tab** to complete names: it avoids typos.

**The terminal seems stuck, or the prompt is gone**
- If you see `:` or `(END)` at the bottom, you are inside `less` or `man`. Press **q**.
- If a command is still running, press **Ctrl+C**.
- If the line starts with `>` and nothing happens, Bash is waiting for a closing quote `"`. Press **Ctrl+C** and type the command again.

**I cannot get out of nano**
Press **Ctrl+X**. If nano asks "Save modified buffer?", press **Y** for yes or **N** for no.

**"command not found"**
Check the spelling. Commands are case sensitive: `LS` does not work, `ls` does.

**Spaces and capital letters in file names**
`My File.txt` and `my file.txt` are different files. Spaces make file names hard to type. Use `_` instead, for example `my_file.txt`.

**"destination path already exists" when cloning**
You already have the folder. Run `cd ~/bioinfo-basics-workshop` and carry on.

**I deleted something by mistake**
On your own computer there is often a recycle bin, but `rm` does not use it. Your LiSC home folder has a daily backup: ask the LiSC helpdesk. For the workshop files, you can always download a fresh copy with `git clone` into a new folder.

---

When you are done, try the quiz: [quiz.md](quiz.md). Next part: [Part 2: LiSC and SLURM](../02-lisc-slurm/tutorial.md).
