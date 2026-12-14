#!/bin/bash
#SBATCH -J overload
#SBATCH -N 1
#SBATCH -n 2
#SBATCH -t 00:02:00
#SBATCH -o overload_%j.out

echo "Job ID: $SLURM_JOB_ID"
echo "Requested: 2 CPUs"
echo "Running stress on 2 cores"
echo "Started at $(date)"

stress --cpu 2 --timeout 60s

echo "Finished at $(date)"


