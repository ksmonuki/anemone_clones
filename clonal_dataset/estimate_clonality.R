### Estimating clonality (clonal dataset)

### Relatedness phi (KING relatedness)

### Load dependencies
library(tidyverse)
library(RColorBrewer)

### Tomales Bay

### Load in file from vcftools relatedness2 
subtomales_rel2 <- read.delim("subtomales_rel2")

### Clean dataframe
colnames(subtomales_rel2) <- c("INDV1", "INDV2", "N_AaAa", "N_AAaa", "N1_Aa", "N2_Aa", "RELATEDNESS_PHI")

subtomales_rel2 <- subtomales_rel2[-1,]

rownames(subtomales_rel2) <- 1:nrow(subtomales_rel2)

subtomales_rel2$RELATEDNESS_PHI <- as.numeric(subtomales_rel2$RELATEDNESS_PHI)

subtomales_subset <- subtomales_rel2 %>% 
  select(INDV1, INDV2, RELATEDNESS_PHI)

### Filter out comparisons between the same individual (INDV 1 = INDV 2)
subtomales_subset %>% 
  filter(INDV1 != INDV2) -> subtomales_subset

### Plot histogram of relatedness with a dashed line for the monozygotic twin threshold
hist(subtomales_subset$RELATEDNESS_PHI, xlab = "Relatedness Phi", main = "Tomales Bay, USA", col = "lightblue", xlim = c(-0.2, 0.5), ylim = c(0,1400), breaks = 10)
abline(v=0.354,col="red",lwd=2,lty="dashed")


### Native populations 

### North Island, New Zealand

### Load in relatedness2 output from vcftools
north_island_rel2 <- read.delim("north_island_rel2")

### Clean dataframe 
colnames(north_island_rel2) <- c("INDV1", "INDV2", "N_AaAa", "N_AAaa", "N1_Aa", "N2_Aa", "RELATEDNESS_PHI")

north_island_rel2 <- north_island_rel2[-1,]

north_island_rel2$RELATEDNESS_PHI <- as.numeric(north_island_rel2$RELATEDNESS_PHI)

### Filter out comparisons between the same individual (INDV 1 = INDV 2)
north_island_rel2 %>% 
  filter(INDV1 != INDV2) -> northisland_rel2

### Plot histogram of relatedness with a dashed line for the monozygotic twin threshold
hist(northisland_rel2$RELATEDNESS_PHI, xlab = "Relatedness Phi", main = "North Island, NZ", col = "lightblue", xlim = c(-0.2, 0.5), ylim = c(0, 40), breaks = 10)
abline(v=0.354,col="red",lwd=2,lty="dashed")

### South Island, New Zealand

### Load in relatedness2 output from vcftools
south_island_rel2 <- read.delim("south_island_rel2")

### Clean dataframe
colnames(south_island_rel2) <- c("INDV1", "INDV2", "N_AaAa", "N_AAaa", "N1_Aa", "N2_Aa", "RELATEDNESS_PHI")

south_island_rel2 <- south_island_rel2[-1,]

south_island_rel2$RELATEDNESS_PHI <- as.numeric(south_island_rel2$RELATEDNESS_PHI)

hist(south_island_rel2$RELATEDNESS_PHI)

### Filter out comparisons between the same individual (INDV 1 = INDV 2)
south_island_rel2 %>% 
  filter(INDV1 != INDV2) -> south_island_rel2

### Plot histogram of relatedness with a dashed line for the monozygotic twin threshold
hist(south_island_rel2$RELATEDNESS_PHI, xlab = "Relatedness Phi", main = "South Island, NZ", col = "lightblue", xlim = c(-0.2, 0.5), ylim = c(0, 40), breaks = 10)
abline(v=0.354,col="red",lwd=2,lty="dashed")

### Clifton Springs, Australia

### Load in relatedness2 output from vcftools
clifton_springs_rel2 <- read.delim("clifton_springs_rel2")

### Clean dataframe
colnames(clifton_springs_rel2) <- c("INDV1", "INDV2", "N_AaAa", "N_AAaa", "N1_Aa", "N2_Aa", "RELATEDNESS_PHI")

clifton_springs_rel2 <- clifton_springs_rel2[-1,]

clifton_springs_rel2$RELATEDNESS_PHI <- as.numeric(clifton_springs_rel2$RELATEDNESS_PHI)

### Filter out comparisons between the same individual (INDV 1 = INDV 2)
clifton_springs_rel2 %>% 
  filter(INDV1 != INDV2) -> clifton_springs_rel2

### Plot histogram of relatedness with a dashed line for the monozygotic twin threshold
hist(clifton_springs_rel2$RELATEDNESS_PHI, xlab = "Relatedness Phi", main = "Clifton Springs, AUS", col = "lightblue", xlim = c(-0.2, 0.5), ylim = c(0, 40), breaks = 10)
abline(v=0.354,col="red",lwd=2,lty="dashed")

### Chile

### Load in relatedness2 output from vcftools
chile_rel2 <- read.delim("chile_rel2")

### Clean dataframe
colnames(chile_rel2) <- c("INDV1", "INDV2", "N_AaAa", "N_AAaa", "N1_Aa", "N2_Aa", "RELATEDNESS_PHI")

chile_rel2 <- chile_rel2[-1,]

chile_rel2$RELATEDNESS_PHI <- as.numeric(chile_rel2$RELATEDNESS_PHI)

### Filter out comparisons between the same individual (INDV 1 = INDV 2)
chile_rel2 %>% 
  filter(INDV1 != INDV2) -> chile_rel2

### Plot histogram of relatedness with a dashed line for the monozygotic twin threshold
hist(chile_rel2$RELATEDNESS_PHI, xlab = "Relatedness Phi", main = "Chile", col = "lightblue", xlim = c(-0.2, 0.5), ylim = c(0, 40), breaks = 10)
abline(v=0.354,col="red",lwd=2,lty="dashed")

### Genetic distance (following from Miklos et al. 2021)

### Load dependencies
library(vcfR)
library(poppr)
library(ape)

### Read in VCF
v <- read.vcfR("filtered_biogeog.recode.vcf")

### Calculate genetic distance
vgc <- as.genclone(vcfR2genind(v))
pop(vgc) <- sapply(strsplit(row.names(vgc@tab),split="_"),"[",1)
dist <- dist.gene(genind2df(vcfR2genind(v)), method="perc", pairwise.deletion=T)

### Determine multilocus genotype (MLG) cutoff from poppr
poppr.cutoff <- cutoff_predictor(mlg.filter(vgc, distance=dist, stats="THRESHOLDS", threshold=1)) #0.06357965

### Plot histogram with the MLG cutoff
hist(dist, breaks=100, col="slategrey", xlab="Genetic distance", main="Spectrum of genetic diversity");
abline(v=poppr.cutoff, col=2, lty=2, lwd=2)

### Plot for just Tomales samples using the vcf for only Tomales samples
v <- read.vcfR("filtered_subtomales.recode.vcf")

### Calculate genetic distance
vgc <- as.genclone(vcfR2genind(v))
pop(vgc) <- sapply(strsplit(row.names(vgc@tab),split="_"),"[",1)
dist <- dist.gene(genind2df(vcfR2genind(v)), method="perc", pairwise.deletion=T)

### Plot histogram with MLG cutoff
hist(dist, breaks=100, col="slategrey", xlab="Genetic distance", main="Spectrum of genetic diversity", xlim = c(0, 0.08));
abline(v=0.06357965, col=2, lty=2, lwd=2)
