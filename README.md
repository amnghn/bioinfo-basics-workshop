# Bioinformatics basics workshop

A 3-hour, hands-on workshop for people who know almost nothing about bioinformatics or the command line. You learn to use the Linux terminal, to run jobs on **LiSC** (the Life Science Compute Cluster of the University of Vienna), and to work safely with **Claude Code**, an AI assistant.

No experience is needed. Bring a laptop (Windows, macOS or Linux) with VS Code installed.

**Before the workshop, please do the set-up:** [SETUP.md](SETUP.md)

## Schedule

| Part | What you do |
|---|---|
| [Part 1: Linux and Bash basics](01-linux-basics/) | Move around folders, look inside and search files, pipes, a tiny script |
| Break | |
| [Part 2: LiSC and SLURM](02-lisc-slurm/) | Login and compute nodes, storage, modules, your first cluster job, VS Code, Git and GitHub |
| Break | |
| [Part 3: Claude Code](03-claude-code/) | Plan mode, permission requests, good requests, an AI-written job that you check |

Each part has three pieces: short **slides**, a step-by-step **tutorial** that you follow on your own, and a short **quiz**.

## Materials

| Part | Slides | Tutorial | Quiz | Extra |
|---|---|---|---|---|
| 1 | [slides.html](01-linux-basics/slides.html), [slides.pdf](01-linux-basics/slides.pdf) | [tutorial.md](01-linux-basics/tutorial.md) | [quiz.md](01-linux-basics/quiz.md) | |
| 2 | [slides.html](02-lisc-slurm/slides.html), [slides.pdf](02-lisc-slurm/slides.pdf) | [tutorial.md](02-lisc-slurm/tutorial.md) | [quiz.md](02-lisc-slurm/quiz.md) | [example_job.sh](02-lisc-slurm/example_job.sh), [sleep_job.sh](02-lisc-slurm/sleep_job.sh) |
| 3 | [slides.html](03-claude-code/slides.html), [slides.pdf](03-claude-code/slides.pdf) | [tutorial.md](03-claude-code/tutorial.md) | [quiz.md](03-claude-code/quiz.md) | [example_CLAUDE.md](03-claude-code/example_CLAUDE.md) |

Example data for all parts: [data/](data/) (all made up, see [data/README.md](data/README.md)).

**How to view the slides:** each part has the same slides in two formats.

- `slides.html` is a single HTML file that works offline. GitHub shows it as code, not as slides. Download the file (or use your copy after `git clone`) and open it in a web browser. Move with the **left** and **right arrow keys**.
- `slides.pdf` is a PDF with one slide per page. GitHub shows it directly in the browser. It is also good for printing or reading on a tablet.

## Quick start

On LiSC (or in a GitHub Codespace), in a terminal:

```bash
cd ~
git clone https://github.com/amnghn/bioinfo-basics-workshop.git
cd bioinfo-basics-workshop
ls
```

Then open [01-linux-basics/tutorial.md](01-linux-basics/tutorial.md) and follow the steps.

**No LiSC account?** You can do Part 1 completely in GitHub Codespaces, and most of Parts 2 and 3. See [SETUP.md](SETUP.md#option-b-github-codespaces-no-lisc-account).

**No paid Claude plan?** In Part 3, watch the demo or work together with a neighbour.

## What is in this repository

```text
bioinfo-basics-workshop/
├── README.md            this page
├── SETUP.md             what to do before the workshop
├── LICENSE              licence of the code (MIT)
├── LICENSE-CONTENT.md   licence of the teaching materials (CC BY 4.0)
├── data/                small example files used in every part
├── 01-linux-basics/     Part 1: slides (HTML and PDF), tutorial, quiz
├── 02-lisc-slurm/       Part 2: slides (HTML and PDF), tutorial, quiz, job scripts
├── 03-claude-code/      Part 3: slides (HTML and PDF), tutorial, quiz, example CLAUDE.md
└── .devcontainer/       settings for GitHub Codespaces
```

During the workshop, you put your own files in a folder called `practice/`. Git ignores this folder, so your work never mixes with the workshop files.

## Three rules for the day

1. **No heavy work on the LiSC login node.** Heavy work goes into a SLURM job.
2. **`rm` has no undo.** Read every `rm` command twice.
3. **Read before you approve.** Never let an AI run a command that you do not understand.

## Getting help

- During the workshop: raise your hand or ask your neighbour.
- LiSC documentation: [wiki.lisc.univie.ac.at](https://wiki.lisc.univie.ac.at)
- LiSC helpdesk: [lisc.univie.ac.at/helpdesk](https://lisc.univie.ac.at/helpdesk)
- Claude Code documentation: [code.claude.com/docs](https://code.claude.com/docs/en/overview)

## Author

Amin Ghane, University of Vienna.

## Licences

- **Teaching materials** (slides, tutorials, quizzes, set-up guide and example data): CC BY 4.0, see [LICENSE-CONTENT.md](LICENSE-CONTENT.md).
- **Code** (the job scripts and the Codespaces settings): MIT licence, see [LICENSE](LICENSE).
