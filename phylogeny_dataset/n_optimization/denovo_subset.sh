#!/bin/bash

#SBATCH --job-name=XX        # create a short name for your job
#SBATCH --ntasks=XX                     # total number of tasks across all nodes
#SBATCH --time=XX               # total run time limit (HH:MM:SS)
#SBATCH --partition=XX           # request a specific partition for the resource allocation
#SBATCH --error convert_%A_%a.err    # create a file that contains error messages
#SBATCH --mail-type=ALL               # send email when job begins and ends
#SBATCH --mail-user=XX
#SBATCH --mem=XX

#optimise n parameter

# Define paths
fastq="/group/rbaygrp/monuki/combined_anemone/fastq_files/subset_fastq/"
pops="/group/rbaygrp/monuki/combined_anemone/subset_popmap.txt"

#n1
/group/rbaygrp/monuki/programs/stacks-2.66/denovo_map.pl -M 2 -m 3 -n 1 -T 4 --samples "$fastq" --popmap "$pops" -o /group/rbaygrp/monuki/combined_anemone/denovo_aligned/denovo_subset/n1 --paired -X "populations: --vcf" -X "populations: --write-single-snp" -X "populations: -r 0.80"

#n2
/group/rbaygrp/monuki/programs/stacks-2.66/denovo_map.pl -M 2 -m 3 -n 2 -T 4 --samples "$fastq" --popmap "$pops" -o /group/rbaygrp/monuki/combined_anemone/denovo_aligned/denovo_subset/n2 --paired -X "populations: --vcf" -X "populations: --write-single-snp" -X "populations: -r 0.80"

#n3
/group/rbaygrp/monuki/programs/stacks-2.66/denovo_map.pl -M 2 -m 3 -n 3 -T 4 --samples "$fastq" --popmap "$pops" -o /group/rbaygrp/monuki/combined_anemone/denovo_aligned/denovo_subset/n3 --paired -X "populations: --vcf" -X "populations: --write-single-snp" -X "populations: -r 0.80"

#n4
/group/rbaygrp/monuki/programs/stacks-2.66/denovo_map.pl -M 2 -m 3 -n 4 -T 4 --samples "$fastq" --popmap "$pops" -o /group/rbaygrp/monuki/combined_anemone/denovo_aligned/denovo_subset/n4 --paired -X "populations: --vcf" -X "populations: --write-single-snp" -X "populations: -r 0.80"

#n5
/group/rbaygrp/monuki/programs/stacks-2.66/denovo_map.pl -M 2 -m 3 -n 5 -T 4 --samples "$fastq" --popmap "$pops" -o /group/rbaygrp/monuki/combined_anemone/denovo_aligned/denovo_subset/n5 --paired -X "populations: --vcf" -X "populations: --write-single-snp" -X "populations: -r 0.80"

#n6
/group/rbaygrp/monuki/programs/stacks-2.66/denovo_map.pl -M 2 -m 3 -n 6 -T 4 --samples "$fastq" --popmap "$pops" -o /group/rbaygrp/monuki/combined_anemone/denovo_aligned/denovo_subset/n6 --paired -X "populations: --vcf" -X "populations: --write-single-snp" -X "populations: -r 0.80"
