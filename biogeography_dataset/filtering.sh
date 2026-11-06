#!/bin/bash

#SBATCH --job-name=XX        # create a short name for your job
#SBATCH --ntasks=XX                    # total number of tasks across all nodes
#SBATCH --time=XX              # total run time limit (HH:MM:SS)
#SBATCH --partition=XX           # request a specific partition for the resource allocation
#SBATCH --error convert_%A_%a.err # create a file that contains error messages
#SBATCH --mail-type=ALL               # send email when job begins and ends
#SBATCH --mail-user=XX
#SBATCH --mem=XX

# Load modules
module load vcftools

# run vcftools to pare down data set
vcftools --vcf populations.snps.vcf --max-missing 0.5 --mac 3 --minGQ 30 --recode --recode-INFO-all --out snps.g5mac3


# rerun vcftools to further filter snps
vcftools --vcf snps.g5mac3.recode.vcf --minDP 10 --recode --recode-INFO-all --out snps.g5mac3dp10


# identify individuals that didn't sequence well
vcftools --vcf snps.g5mac3dp10.recode.vcf --missing-indv


# remove individuals with too much missing data
mawk '$5 > 0.8' out.imiss | cut -f1 > lowDP.indv

vcftools --vcf snps.g5mac3dp10.recode.vcf --remove lowDP.indv --recode --recode-INFO-all --out snps.g5mac3dp10rm


# restrict the data to variants called in a high percentage of individuals and filter by mean depth of genotypes
vcftools --vcf snps.g5mac3dp10rm.recode.vcf --max-missing 0.8 --maf 0.05 --recode --recode-INFO-all --out filtered_biogeog --min-meanDP 20
