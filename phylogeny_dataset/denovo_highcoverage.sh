#!/bin/bash

#SBATCH --job-name=XX        # create a short name for your job
#SBATCH --ntasks=XX                     # total number of tasks across all nodes
#SBATCH --time=XX               # total run time limit (HH:MM:SS)
#SBATCH --partition=XX           # request a specific partition for the resource allocation
#SBATCH --error convert_%A_%a.err    # create a file that contains error messages
#SBATCH --mail-type=ALL               # send email when job begins and ends
#SBATCH --mail-user=XX
#SBATCH --mem=XX

/group/rbaygrp/monuki/programs/stacks-2.66/denovo_map.pl -M 2 -m 3 -n 3 -T 4 --samples /group/rbaygrp/monuki/combined_anemone/fastq_files/high_coverage_fastq/ --popmap high_coverage_popmap.txt -o /group/rbaygrp/monuki/combined_anemone/denovo_aligned/denovo_highcoverage/ --paired -X "populations: --vcf" -X "populations:--write-single-snp"
