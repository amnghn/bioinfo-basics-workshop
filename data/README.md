# Example data

All files in this folder are **made up** for the workshop. They look like real data, but they are not real samples or real DNA.

| File | What it is | Size |
|---|---|---|
| `sequences.fasta` | 15 short DNA sequences, one per sample (S01 to S15). FASTA is a text format for sequences: a header line that starts with `>`, then the sequence on one or more lines. | 15 sequences, 55 lines |
| `samples.csv` | A sample sheet. CSV means "comma-separated values": a table saved as text, with commas between the columns. Columns: `sample_id`, `species`, `location`, `date`, `collector`. | 1 header line + 15 samples |
| `notes.txt` | A short lab notebook with one dated note per line. Good for practising `grep`, `head` and `tail`. | 31 lines |

The three species are pedunculate oak (*Quercus robur*), European beech (*Fagus sylvatica*) and thale cress (*Arabidopsis thaliana*). The places are in and around Vienna.

Five sequences contain the short pattern `GAATTC`. This is the cutting site of a well-known enzyme called EcoRI. You can find these sequences with `grep` in Part 1.
