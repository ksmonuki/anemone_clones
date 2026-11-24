# Introduced Anemone Repository
Repository for code used for <i>A. hermaphroditica </i> clonal identification and genetic variation across the introduced range in Tomales Bay, USA and endemic range in Chile, Australia, and New Zealand. Manuscript associated with this repository is entitled "Investigating patterns of genetic variation and clonality in a recently introduced sea anemone species"

---

## A. Gene tree analyses for species identification (COXIII and ITS2)

See gene_trees/ folder for complete readme document. 

## B. Genomic analyses (ddRAD) across native and introduces ranges

There were two sequencing runs for the data: (1) Tomales Bay spatial samples and (2) biogeographic samples. 

## 1. Demultiplex the data
Demultiplex data from first sequencing run with separate barcodes files for each lane

Files (<i>Note: only includes files from this repository and does not include output files needed from the previous step i.e., vcf produced from vcftools</i>): 
* A_firstrun_barcodes.txt  
* B_firstrun_barcodes.txt  
* C_firstrun_barcodes.txt
* demultiplex_first_run.sh
  
```
sbatch demultiplex_first_run.sh
```

Demultiplex data from second sequencing run with separate barcodes files for each lane

Files:
* A_secondrun_barcodes.txt
* B_secondrun_barcodes.txt
* C_secondrun_barcodes.txt
* demultiplex_second_run.sh

```
sbatch demultiplex_second_run.sh
```

Run multiqc to assess sequence quality

Files needed: 
* multiqc.sh

```
sbatch multiqc.sh
```

## 2. Clonal dataset
Run de novo assembly pipeline in stacks2 (<i>denovo_map.pl</i>): https://catchenlab.life.illinois.edu/stacks/comp/denovo_map.php

Files:
* folder with all fastq files
* anemone_popmap.txt
* denovo_mapping.sh

```
sbatch denovo_mapping.sh
```

Separate output vcf into two vcfs: (1) with just Tomales Bay samples, and (2) with all <i>A. hermaphroditica</i> samples

<i>Note: I needed to add the contig names to the header before I could subset the vcf</i>

Files:
* tomales_samplelist.txt
* allherm_samplelist.txt 

```
module load bcftools

bcftools reheader -f catalog.fa.gz populations.snps.vcf > reheaded.vcf
```

(1) Tomales bay samples
```
bcftools view -S tomales_samplelist.txt reheaded.vcf > tomales.vcf
```
(2) All <i>A. hermaphroditica</i> samples
```
bcftools view -S allherm_samplelist.txt reheaded.vcf > biogeog.vcf
```

Filter both vcfs

Files:
* vcf_filter_tomales.sh 
* vcf_filter_allherm.sh 

```
sbatch vcf_filter_tomales.sh

sbatch vcf_filter_allherm.sh
```

Run relatedness phi and heterozygosity statistics 

Relatedness phi 
```
vcftools --vcf filtered_subtomales.recode.vcf --relatedness2 --out subtomales_rel2

vcftools --vcf filtered_biogeog.recode.vcf --relatedness2 --out biogeog_rel2
```
Plot in R after separating files into each population (Tomales Bay, North Island, South Island, Clifton Springs AUS, Chile)

```
estimate_clonality.R
```

Heterozygosity
```
vcftools --vcf filtered_subtomales.recode.vcf --het --out heterozygosity
```

## 3. Biogeography dataset
Run de novo alignment in stacks2 (<i>denovo_map.pl</i> for the second sequencing run only

Files:
* folder with all fastq files
* biogeog_popmap.txt
* denovo_biogeog.sh

```
sbatch denovo_biogeog.sh
```

Filter vcf file using <i>vcftools</i>

Files:
* filtering.sh

```
sbatch filtering.sh
```

Run pixy to get Fst

Files:
* pixy.sh
  
```
sbatch pixy.sh
```

Phylogenetic tree using <i>RAxML</i>

First, convert vcf to phylip file (.phy) using python script from here: https://github.com/edgardomortiz/vcf2phylip 

```
module load python

python /directory/vcf2phylip.py --input filtered_biogeog.recode.vcf
```

Run RAxML to obtain maximum likelihood tree

```
module load raxml

raxmlHPC -m GTRCAT -b 1 -p 12345 -s filtered_biogeog.recode.min4.phy -N 4 -V -n bootstrap_tree.out
```

Run bootstrapping 100 times

Files:
* bootstrap_tree.sh

```
sbatch bootstrap_tree.sh
```

Put bootstrapping values onto maximum likelihood tree

```
raxmlHPC -f b -m GTRCAT -n output_bootstrap.tre -t RAxML_bestTree* -z RAxML_bootstrap.bootstrap_tree.out
```
Transfer tree into FigTree to export to NEXUS file (FigTree link: https://tree.bio.ed.ac.uk/software/figtree/) 

Plot NEXUS file in R

```
plot_biogeog_tree.R
```

## 4. Phylogeny dataset (with <i>A.artemisia</i> as the root)

First, optimize de novo alignment parameters using a subset of high-coverage individuals and running the stacks2 <i>denovo_map.pl</i> pipeline for <i>n=1-6</i>

Files:
* subset_popmap.txt
* denovo_subset.sh

```
sbatch denovo_subset.sh
```

Filter out missing SNPs and calculate number of SNPs retained to obtain optimal <i>n</i> value

```
vcftools --vcf populations.snps.vcf --max-missing 0.5 --recode --recode-INFO-all --out no_missing

bcftools stats no_missing.recode.vcf

```

Run de novo alignment with the highest-coverage individuals per population (three highest coverage individuals for each population)

Files:
* high_coverage_popmap.txt
* denovo_highcoverage.sh

```
sbatch denovo_highcoverage.sh
```

Filter using vcftools

Files: 
* vcf_filtering.sh
  
```
sbatch vcf_filtering.sh
```

Convert to phylip format and run RAxML to get the maximum likelihood tree

```
python /directory/vcf2phylip.py --input filtered_highcoverage.recode.vcf
```

```
raxmlHPC -m GTRCAT -p 123 -s filtered_highcoverage.recode.min4.phy -V -n tree.out
```
Run bootstrapping 100 times

Files:
* bootstrap.sh

```
bootstrap.sh
```

Add bootstrapping values to maximum likelihood tree

```
raxmlHPC -f b -m GTRCAT -n output.tre -t RAxML_bestTree* -z RAxML_bootstrap.bootstrap.out

```
Transfer tree into FigTree to export to NEXUS file (FigTree link: https://tree.bio.ed.ac.uk/software/figtree/) 

Plot NEXUS file in R

```
plot_phylo_tree.R
```

* unordered list
  + sub-item 1
  + sub-item 2
    - sub-sub-item 1
