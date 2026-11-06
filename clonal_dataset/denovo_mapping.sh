#!/bin/bash

#SBATCH --job-name=xxx        # create a short name for your job
#SBATCH --ntasks=xxx                    # total number of tasks across all nodes
#SBATCH --time=xxx               # total run time limit (HH:MM:SS)
#SBATCH --partition=xxx           # request a specific partition for the resource allocation
#SBATCH --error convert_%A_%a.err # create a file that contains error messages
#SBATCH --mail-type=ALL               # send email when job begins and ends
#SBATCH --mail-user=xxx
#SBATCH --mem=xxx

/group/rbaygrp/monuki/programs/stacks-2.66/denovo_map.pl -M 2 -m 3 -n 1 -T 1 --samples /group/rbaygrp/monuki/combined_anemone/fastq_files/ --popmap anemone_popmap.txt -o /group/rbaygrp/monuki/combined_anemone/denovo_aligned/ --paired -X "populations: --vcf" -X "populations:--write-single-snp"
