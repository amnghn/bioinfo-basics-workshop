# Part 1 quiz: Linux and Bash basics

10 questions, about 10 minutes. Choose your answer first, then click on "Answer" to check it.

---

**1. What is the shell?**

- A) The window on your screen where you type
- B) The program that reads your commands and runs them
- C) The hard disk where your files are saved
- D) A website for storing code

<details>
<summary>Answer</summary>

**B.** The terminal is the window (A). The shell (today: Bash) is the program inside it that understands and runs your commands.

</details>

---

**2. Which of these is an absolute path?**

- A) `data/samples.csv`
- B) `../data/samples.csv`
- C) `/lisc/home/user/yourname/bioinfo-basics-workshop/data/samples.csv`
- D) `samples.csv`

<details>
<summary>Answer</summary>

**C.** An absolute path starts at the root `/`, so it works from any folder. The others are relative paths: they depend on where you are.

</details>

---

**3. You are in `/lisc/home/user/yourname/bioinfo-basics-workshop/data`. You type `cd ..`. Where are you now?**

- A) `/lisc/home/user/yourname`
- B) `/lisc/home/user/yourname/bioinfo-basics-workshop`
- C) `/`
- D) Still in `data`

<details>
<summary>Answer</summary>

**B.** `..` means "one folder up". One level up from `data` is `bioinfo-basics-workshop`.

</details>

---

**4. You run `rm results.txt` by mistake. What happens?**

- A) The file goes to the recycle bin, so you can get it back
- B) Bash asks "Are you sure?" first
- C) The file is deleted at once, and there is no undo
- D) Nothing, because `rm` only works on folders

<details>
<summary>Answer</summary>

**C.** `rm` deletes the file straight away, with no recycle bin. On LiSC your home folder has a backup, but you need the helpdesk to get files back. Always read an `rm` command twice.

</details>

---

**5. `log.txt` already has 10 lines. You run `echo "done" >> log.txt`. How many lines does `log.txt` have now?**

- A) 1
- B) 10
- C) 11
- D) 0

<details>
<summary>Answer</summary>

**C.** `>>` adds to the end of the file. With a single `>`, the file would be replaced and have only 1 line (A).

</details>

---

**6. What does this command do?**

```bash
grep "Fagus" data/samples.csv | wc -l
```

<details>
<summary>Answer</summary>

It counts how many lines of the sample sheet contain "Fagus", so it counts the beech samples. `grep` finds the lines, the pipe `|` sends them to `wc -l`, and `wc -l` counts them. The answer is 5.

</details>

---

**7. `wc -l data/sequences.fasta` prints `55`, but the file has only 15 sequences. Why?**

- A) `wc -l` counts letters, not lines
- B) Some sequences are written over more than one line, and every header is a line too
- C) The file is broken
- D) `wc -l` also counts hidden files

<details>
<summary>Answer</summary>

**B.** In FASTA files, long sequences are often split over several lines. To count sequences, count the header lines that start with `>`: `grep -c ">" data/sequences.fasta`.

</details>

---

**8. Which files does `ls data/*.csv` show?**

- A) Only a file that is really called `*.csv`
- B) Every file in `data` whose name ends in `.csv`
- C) Every file in `data`
- D) Every CSV file on the whole computer

<details>
<summary>Answer</summary>

**B.** The wildcard `*` means "any characters". So `*.csv` matches any name that ends in `.csv`, but only in the `data` folder.

</details>

---

**9. You opened a file with `less` and the prompt has gone. How do you get back?**

- A) Press **q**
- B) Close the terminal
- C) Type `exit` and press Enter
- D) Press **Ctrl+O**

<details>
<summary>Answer</summary>

**A.** **q** quits `less` (and `man`). Closing the terminal (B) also works, but you lose your place. **Ctrl+O** is the save key in nano.

</details>

---

**10. What does this command do?**

```bash
ls -la data
```

<details>
<summary>Answer</summary>

It lists everything in the `data` folder in the long format (`-l`: sizes, dates, owners), including hidden files whose names start with a dot (`-a`). You can join options like this: `-la` is the same as `-l -a`.

</details>

---

Back to the [tutorial](tutorial.md). Next part: [Part 2: LiSC and SLURM](../02-lisc-slurm/tutorial.md).
