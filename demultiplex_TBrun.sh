#!/bin/bash

#SBATCH --job-name=keira_demultiplex        # create a short name for your job
#SBATCH --ntasks=1                    # total number of tasks across all nodes
#SBATCH --time=24:00:00               # total run time limit (HH:MM:SS)
#SBATCH --partition=med2           # request a specific partition for the resource allocation
#SBATCH --error convert_%A_%a.err # create a file that contains error messages
#SBATCH --mail-type=ALL               # send email when job begins and ends
#SBATCH --mail-user=ksmonuki@ucdavis.edu

~/programs/stacks-2.66/process_radtags -i gzfastq -1 AVT127-A_R1.fastq.gz -2 AVT127-A_R2.fastq.gz -o ./demultiplexed -b A_anemone_clone_barcodes.txt -c -q -r --renz-1 pstI --renz-2 mspI --filter-illumina --adapter-1 CGCTAATCTT --adapter-2 AAGATTAGCG

~/programs/stacks-2.66/process_radtags -i gzfastq -1 AVT127-B_R1.fastq.gz -2 AVT127-B_R2.fastq.gz -o ./demultiplexed -b B_anemone_clone_barcodes.txt -c -q -r --renz-1 pstI --renz-2 mspI --filter-illumina --adapter-1 TGTTGCACTA --adapter-2 TAGTGCAACA

~/programs/stacks-2.66/process_radtags -i gzfastq -1 AVT127-C_R1.fastq.gz -2 AVT127-C_R2.fastq.gz -o ./demultiplexed -b C_anemone_clone_barcodes.txt -c -q -r --renz-1 pstI --renz-2 mspI --filter-illumina --adapter-1 TATTCAGCGT --adapter-2 ACGCTGAATA
