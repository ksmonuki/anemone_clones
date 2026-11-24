# Creating gene trees from COXIII and ITS2 sequences

## *Note: example is for COXIII, but can be repeated for ITS2 (change prefix from coxIII to its)

### Run [MUSCLE](https://github.com/rcedgar/muscle) to align sequences

```
~/Applications/muscle3.8.31_i86darwin64 -in coxIII_merged_sequences.fasta -out coxIII_aligned_merged.fasta
```

### Trim alignment using ClipKit

Link: https://clipkit.genomelybio.com/#/

### Run RAxML with a GTR+GAMMA substitution model on the trimmed alignment file

```
module load raxml

raxmlHPC -m GTRGAMMA -p 12345 -s coxIII_aligned_merged_clipkit.fa -n aligned_tree.out
```

### Bootstrap the tree (n = 100)

```
raxmlHPC -m GTRGAMMA -b 1 -p 12345 -s coxIII_aligned_merged_clipkit.fa -N 100 -n bootstrap_tree.out
```

### Add bootstrap values to the maximum likelihood tree

```
raxmlHPC -f b -m GTRGAMMA -n output.tre -t RAxML_bestTree* -z RAxML_bootstrap.bootstrap_tree.out
```

### Visualize and reroot tree in [FigTree](https://tree.bio.ed.ac.uk/software/figtree/) and export as a NEXUS file

Saved as "coxIII_rooted"

### Plot trees in R

```
plot_gene_trees.R
```
