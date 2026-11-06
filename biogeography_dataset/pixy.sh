#!/bin/bash

#SBATCH --job-name=XX       # create a short name for your job
#SBATCH --ntasks=XX                    # total number of tasks across all nodes
#SBATCH --time=XX               # total run time limit (HH:MM:SS)
#SBATCH --partition=XX          # request a specific partition for the resource allocation
#SBATCH --error convert_%A_%a.err # create a file that contains error messages
#SBATCH --mail-type=ALL               # send email when job begins and ends
#SBATCH --mail-user=XX
#SBATCH --mem=XX

module load conda
conda init
conda activate /home/klerick/.conda/envs/pixy/
pixy -h

# Define paths
vcf="/group/rbaygrp/monuki/combined_anemone/denovo_aligned/denovo_biogeog/vcf_analysis/filtered_biogeog.recode.vcf.gz"
pops="/group/rbaygrp/monuki/combined_anemone/denovo_aligned/denovo_biogeog/vcf_analysis/biogeog_popmap.txt"
output="/group/rbaygrp/monuki/combined_anemone/denovo_aligned/denovo_biogeog/vcf_analysis/pixy"

# Run pixy
pixy --stats pi dxy fst \
--vcf "$vcf" \
--populations "$pops" \
--window_size 10000 \
--output_folder "$output" \
--output_prefix pixy_output \
--bypass_invariant_check \
--n_cores 1
