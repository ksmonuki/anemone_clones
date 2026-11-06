#!/bin/bash

#SBATCH --job-name=keira_multiqc        # create a short name for your job
#SBATCH --ntasks=1                    # total number of tasks across all nodes
#SBATCH --time=24:00:00               # total run time limit (HH:MM:SS)
#SBATCH --partition=med2           # request a specific partition for the resource allocation
#SBATCH --error convert_%A_%a.err # create a file that contains error messages
#SBATCH --mail-type=ALL               # send email when job begins and ends
#SBATCH --mail-user=ksmonuki@ucdavis.edu

module load fastqc

fastqc *.gz

module load multiqc

multiqc *.zip
