#!/bin/bash

#SBATCH --job-name=XX        # create a short name for your job
#SBATCH --ntasks=XX                    # total number of tasks across all nodes
#SBATCH --time=XX               # total run time limit (HH:MM:SS)
#SBATCH --partition=XX          # request a specific partition for the resource allocation
#SBATCH --error convert_%A_%a.err # create a file that contains error messages
#SBATCH --mail-type=ALL               # send email when job begins and ends
#SBATCH --mail-user=XX
#SBATCH --mem=XX

module load raxml

raxmlHPC -m GTRCAT -b 1 -p 123 -s filtered_highcoverage.recode.min4.phy -N 100 -V -n bootstrap.out
