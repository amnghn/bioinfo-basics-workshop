# Part 3 quiz: Claude Code

8 questions, about 7 minutes. Choose your answer first, then click on "Answer" to check it.

---

**1. What can Claude Code do?**

- A) Only answer questions, like a search engine
- B) Read your files, write code and run commands, with your permission
- C) Log in to LiSC with your password for you
- D) Make your jobs run faster on the cluster

<details>
<summary>Answer</summary>

**B.** Claude Code can read, write and run things in your folder. It asks for permission first, depending on the mode.

</details>

---

**2. What is the main difference between Plan mode and Manual mode?**

- A) Plan mode is faster
- B) In Plan mode, Claude writes a plan and waits for your OK before it changes files. In Manual mode, it does the work but asks before each change and most commands.
- C) Plan mode works without the internet, Manual mode needs it
- D) There is no difference

<details>
<summary>Answer</summary>

**B.** Plan mode is for agreeing on what to do. Manual mode is for doing it step by step, with your approval each time.

</details>

---

**3. Claude asks for permission to run a command that you do not understand. What should you do?**

- A) Click "Yes", because Claude knows best
- B) Click "Yes, and don't ask again", to save time
- C) Click "No" and ask Claude to explain what the command does
- D) Close VS Code

<details>
<summary>Answer</summary>

**C.** Never approve a command you do not understand. Say no, ask for an explanation, and then decide.

</details>

---

**4. Which request is the best?**

- A) `make a job`
- B) `write a slurm thing for my data pls`
- C) `Write a SLURM job script practice/count_job.sh that counts the sequences in data/sequences.fasta. Use 1 CPU, 100 MB and 2 minutes. Show me the plan first and do not submit it.`
- D) `Do everything for the workshop.`

<details>
<summary>Answer</summary>

**C.** It is specific (file names, what to count), gives the resources, and sets limits (plan first, do not submit).

</details>

---

**5. What is a `CLAUDE.md` file for?**

- A) It stores your Claude password
- B) It is the log file of every conversation
- C) It holds notes and rules for Claude, which it reads at the start of each session
- D) It is the file that installs Claude Code

<details>
<summary>Answer</summary>

**C.** You write your house rules once (for example "never delete files"), and Claude reads them every time a session starts in that folder.

</details>

---

**6. Claude says: "Done! The script works and counts 15 sequences." What do you do next?**

- A) Nothing. It said it works.
- B) Read the script, run it yourself, and compare the result with a number you already know
- C) Publish the result straight away
- D) Ask Claude to say it again, to be sure

<details>
<summary>Answer</summary>

**B.** Claude can be wrong and still sound sure. Check its work yourself, for example with `grep -c ">" data/sequences.fasta`.

</details>

---

**7. Which of these should you never type or paste into the Claude Code chat?**

- A) The name of a file in your project
- B) An error message from a log file
- C) Your LiSC password
- D) A question about a Bash command

<details>
<summary>Answer</summary>

**C.** Never share passwords, keys or other secrets. What you type is sent to Anthropic. The same goes for sensitive data, such as personal or patient data.

</details>

---

**8. What would this permission request do if you said yes?**

```text
Claude wants to run:
rm -r ~/bioinfo-basics-workshop/practice
```

<details>
<summary>Answer</summary>

It would delete the whole `practice` folder and everything in it (`-r` means "recursive": the folder and all its contents). There is no undo. Say **No**, unless you really want to delete all your practice work.

</details>

---

Back to the [tutorial](tutorial.md) or the [overview](../README.md).
