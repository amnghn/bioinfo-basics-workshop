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
