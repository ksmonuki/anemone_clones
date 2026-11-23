### Code for plotting gene trees

### Load dependencies
library(treeio)
library(ggtree)
library(ape)
library(tidytree)

## COXIII

### Load in nexus file from FigTree
coxiii <- read.nexus("/Users/keiramonuki/Documents/Sanford\ Lab/anemones/lab_work/sequencing/coxiii/coxIII_rooted")


### View File
coxiii

### Get node numbering
ggtree(coxiii, branch.length = "none") +
  geom_tiplab(fontface = "italic") +
  geom_text2(aes(subset=!isTip, label=node))

### Plot tree
ggtree(coxiii, branch.length = "none") +
  geom_tiplab(hjust = 0, fontface = "italic") +
  geom_hilight(node=33, fill="#FCA5A5", alpha=.6)+
  geom_cladelab(node=40, label="label", align=TRUE, offset= 4, offset.text = 0, textcolor='#A3A3A3', barcolor='#A3A3A3', hjust='left', fontsize = 5, barsize = 1) -> coxiii_phylo

coxiii_phylo

## ITS

### Load in nexus file from FigTree

its <- read.nexus("/Users/keiramonuki/Documents/Sanford\ Lab/anemones/lab_work/sequencing/its_tree/10.9.26/its_rooted")

### View file
its

### Get node numbering
ggtree(its, branch.length = "none") +
  geom_tiplab() +
  geom_text2(aes(subset=!isTip, label=node))

### Plot tree
ggtree(its, branch.length = "none") +
  geom_tiplab(fontface = "italic") +
  geom_hilight(node=27, fill="green2", alpha=.6) +
  geom_cladelab(node=27, label="Breviolum", align=TRUE, offset= 1.5, offset.text = 0.25, textcolor='green2', barcolor='green2', hjust='center', fontsize = 5, barsize = 1, angle = 270, fontface = "italic") +
  geom_hilight(node=44, fill="orange3", alpha=.6) +
  geom_cladelab(node=44, label="Cladocopium", align=TRUE, offset= 1.5, offset.text = 0.25, textcolor='orange3', barcolor='orange3', hjust='center', fontsize = 5, barsize = 1, angle = 270, fontface = "italic") +
  geom_hilight(node=37, fill="blue", alpha=.6) +
  geom_cladelab(node=37, label="Philozoon", align=TRUE, offset= 1.5, offset.text = 0.25, textcolor='blue', barcolor='blue', hjust='center', fontsize = 5, barsize = 1, angle = 270, fontface = "italic") +
  geom_hilight(node=32, fill="red2", alpha=.6) +
  geom_cladelab(node=32, label="Symbiodinium", align=TRUE, offset= 1.5, offset.text = 0.25, textcolor='red2', barcolor='red2', hjust='center', fontsize = 5, barsize = 1, angle = 270, fontface = "italic") +
  geom_hilight(node=42, fill="darkgrey", alpha=.6)+
  geom_cladelab(node=42, label="Tomales Bay", align=TRUE, offset= 2.1, offset.text = 0.25, textcolor='darkgrey', barcolor='darkgrey', hjust='center', fontsize = 5, barsize = 1, angle = 270) -> its_tree

its_tree
