#!/bin/bash
#SBATCH --job-name=sleep_test
#SBATCH --time=00:02:00
#SBATCH --cpus-per-task=1
#SBATCH --mem=100M
#SBATCH --output=sleep_test_%j.out
#SBATCH --error=sleep_test_%j.err

# This job does nothing useful. It only waits for 90 seconds,
# so you have time to practise cancelling a job with scancel.

echo "Going to sleep for 90 seconds."
sleep 90
echo "Awake again. The job is finished."
