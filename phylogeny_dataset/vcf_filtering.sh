#!/bin/bash

#SBATCH --job-name=XX        # create a short name for your job
#SBATCH --ntasks=XX                   # total number of tasks across all nodes
#SBATCH --time=XX               # total run time limit (HH:MM:SS)
#SBATCH --partition=XX          # request a specific partition for the resource allocation
#SBATCH --error convert_%A_%a.err # create a file that contains error messages
#SBATCH --mail-type=ALL               # send email when job begins and ends
#SBATCH --mail-user=XX
#SBATCH --mem=XX

# Load modules
module load vcftools

# run vcftools to pare down data set
vcftools --vcf populations.snps.vcf --max-missing 0.1 --mac 2 --minGQ 15 --recode --recode-INFO-all --out snps.g5mac2


# rerun vcftools to further filter snps
vcftools --vcf snps.g5mac2.recode.vcf --minDP 5 --recode --recode-INFO-all --out snps.g5mac2dp5


# identify individuals that didn't sequence well
vcftools --vcf snps.g5mac2dp5.recode.vcf --missing-indv

#don't actually take them out at this point, to keep everything in?

# restrict the data to variants called in a high percentage of individuals and filter by mean depth of genotypes
vcftools --vcf snps.g5mac2dp5.recode.vcf --max-missing 0.5 --recode --recode-INFO-all --out filtered_highcoverage --min-meanDP 10
