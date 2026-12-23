# Part 2 quiz: LiSC and SLURM

15 questions, about 12 minutes. Choose your answer first, then click on "Answer" to check it.

---

**1. What is the main job of the login node?**

- A) To run all the heavy calculations
- B) To be the place where you arrive, edit files and submit jobs
- C) To store the backup of your files
- D) To run the SLURM queue only for administrators

<details>
<summary>Answer</summary>

**B.** The login node is the "reception desk". It is shared by everyone, so it is for light work. Heavy work runs on the compute nodes.

</details>

---

**2. Which of these is fine to do on the login node?**

- A) Map 50 GB of sequencing reads to a genome
- B) Run a genome assembly for 3 hours with 16 CPUs
- C) Edit a job script with nano and submit it with `sbatch`
- D) Start 100 programs at the same time in a loop

<details>
<summary>Answer</summary>

**C.** Editing and submitting are light work. A, B and D are heavy work and belong in a SLURM job.

</details>

---

**3. You have 2 TB of temporary files that you can make again at any time. Where do they belong?**

- A) Home, because it has a backup
- B) Scratch, because it is big and meant for temporary data
- C) On the login node's desktop
- D) In the `/` root folder

<details>
<summary>Answer</summary>

**B.** Scratch is large (4 TB) and meant for temporary data. Home has only 100 GB. Remember: scratch has **no backup**. Keep your scripts in home, and the data of your current project in **work** (`/lisc/data/work/yourgroup`), which has a daily backup.

</details>

---

**4. What does `module load SeqKit` do?**

- A) It downloads SeqKit from the internet
- B) It installs SeqKit in your home folder
- C) It switches on SeqKit, which is already installed on LiSC, for your current session
- D) It submits a SeqKit job to SLURM

<details>
<summary>Answer</summary>

**C.** The software is already on LiSC. `module load` makes the program available in your terminal (or in your job) until you close it or unload the module.

</details>

---

**5. Which `#SBATCH` line asks for 2 gigabytes of memory?**

- A) `#SBATCH --cpus-per-task=2`
- B) `#SBATCH --time=02:00:00`
- C) `#SBATCH --mem=2G`
- D) `#SBATCH --output=2G.out`

<details>
<summary>Answer</summary>

**C.** `--mem` sets the memory. A asks for 2 CPUs, B for 2 hours, and D only sets the name of the log file.

</details>

---

**6. What does this job script header ask for?**

```bash
#!/bin/bash
#SBATCH --job-name=blast_test
#SBATCH --time=01:30:00
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --output=blast_test_%j.out
```

<details>
<summary>Answer</summary>

A job called `blast_test` that may run for at most 1 hour and 30 minutes, with 4 CPUs and 8 GB of memory. Its output goes to a log file such as `blast_test_1234567.out`, where `%j` is replaced by the job ID.

</details>

---

**7. `squeue -u $USER` shows your job with the state `PENDING`. What does that mean?**

- A) The job has failed
- B) The job waits in the queue until a compute node is free
- C) The job is running right now
- D) The job is finished and the log is ready

<details>
<summary>Answer</summary>

**B.** `PENDING` means "waiting". When a compute node is free, the state changes to `RUNNING`.

</details>

---

**8. Your job has finished. Where do you find what it printed?**

- A) On your screen in the terminal where you typed `sbatch`
- B) In the log file named in `#SBATCH --output`, in the folder where you typed `sbatch`
- C) In an email from LiSC
- D) Nowhere: jobs cannot print anything

<details>
<summary>Answer</summary>

**B.** A job does not print to your screen. Everything goes into the log file, for example `count_sequences_1234567.out`. If the script also has an `#SBATCH --error` line, error messages go into a separate error file, for example `count_sequences_1234567.err`.

</details>

---

**9. You see a mistake in a job that is running. Its job ID is 1234567. How do you stop it?**

- A) `rm 1234567`
- B) `sacct -j 1234567`
- C) `scancel 1234567`
- D) Close VS Code

<details>
<summary>Answer</summary>

**C.** `scancel` cancels a job. `sacct` (B) only shows information about it. Closing VS Code (D) does not stop a job: it keeps running on the compute node.

</details>

---

**10. You work in VS Code with Remote-SSH. Where are the files you edit and the commands you type in its terminal?**

- A) On your laptop, and VS Code sends them to LiSC once a day
- B) On LiSC. Only the VS Code window is on your laptop.
- C) On GitHub
- D) On the compute nodes

<details>
<summary>Answer</summary>

**B.** Remote-SSH connects the VS Code window to LiSC. The files, the terminal and the commands are all on the LiSC login node. That is why heavy work in the VS Code terminal is still heavy work on the login node.

</details>

---

**11. What is a Git commit?**

- A) Uploading your files to GitHub
- B) A saved version of the files in your repository, with a short message
- C) A SLURM job that saves your files
- D) The nightly backup of your home folder

<details>
<summary>Answer</summary>

**B.** A commit is one saved version, like a dated page in a lab notebook. It stays in your repository on LiSC. Sending commits to GitHub (A) is a different command: `git push`.

</details>

---

**12. You changed `analysis.sh` and want to save this version with Git. Which commands do you run, in which order?**

- A) `git commit -m "Fix the input path"`, then `git add analysis.sh`
- B) `git add analysis.sh`, then `git commit -m "Fix the input path"`
- C) `git init`, then `git log --oneline`
- D) `git pull`, then `git status`

<details>
<summary>Answer</summary>

**B.** First `git add` chooses the file, then `git commit` saves the version with a message. With A, the commit comes first, so it has nothing in it. `git status` and `git diff` help you check what changed before you commit.

</details>

---

**13. Which of these is fine to put in a GitHub repository?**

- A) Your job scripts and a short README file
- B) A file with your LiSC password
- C) 30 GB of raw sequencing reads
- D) A table with the names and health data of patients

<details>
<summary>Answer</summary>

**A.** Scripts and small text files are what Git and GitHub are made for. Never put passwords (B) or personal data (D) on GitHub, not even in a private repository. Big data (C) stays on LiSC: GitHub blocks files larger than 100 MiB.

</details>

---

**14. Your job script has `#SBATCH --error=count_sequences_%j.err`. The job failed. Where do you look first?**

- A) In `count_sequences_1234567.err`, because error messages go there
- B) In the README file of the workshop
- C) In `squeue`, because it lists the error messages
- D) Nowhere: SLURM does not keep error messages

<details>
<summary>Answer</summary>

**A.** The `--error` line sends error messages to their own file. If a job fails, read the `.err` file first, then the `.out` file. `squeue` (C) only shows jobs that are waiting or running.

</details>

---

**15. You want to push your commits to GitHub over HTTPS. Git asks for a password. What do you type?**

- A) Your LiSC password
- B) Your GitHub password
- C) A personal access token that you made on GitHub
- D) Nothing, just press Enter

<details>
<summary>Answer</summary>

**C.** GitHub does not accept account passwords for `git push`. Make a personal access token on GitHub (**Settings > Developer settings > Personal access tokens**) and paste it when Git asks for the password. Your LiSC password (A) is only for LiSC.

</details>

---

Back to the [tutorial](tutorial.md). Next part: [Part 3: Claude Code](../03-claude-code/tutorial.md).
