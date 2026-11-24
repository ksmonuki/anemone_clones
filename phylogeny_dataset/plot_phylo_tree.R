### Plot phylogeny tree

### Load dependencies
library(treeio)
library(ggtree)
library(ape)
library(tidytree)

### Read in NEXUS file from FigTree
phylo <- read.nexus("/Users/keiramonuki/Documents/Sanford\ Lab/Sanford_Lab/export_highcoverage_figtree")

### View file
phylo

### Get node numbering
ggtree(phylo, branch.length = "none") +
  geom_tiplab() +
  geom_text2(aes(subset=!isTip, label=node))

### Plot phylo tree (eventually cropped final image to ensure A. artemisia was displaying correctly)
ggtree(phylo, branch.length = "none") +
  geom_tiplab(fontface = "italic") + 
  geom_cladelab(node=34, label="Tomales Bay, USA", align=TRUE, offset= 1.5, offset.text = 0, textcolor='#FCA5A5', barcolor='#FCA5A5', hjust='left', fontsize = 5, barsize = 1) + 
  geom_cladelab(node=38, label="North Island, NZ", align=TRUE, offset= 1.5, offset.text = 0, textcolor='dodgerblue4', barcolor='dodgerblue4', hjust='left', fontsize = 5, barsize = 1) +
  geom_cladelab(node=36, label="South Island, NZ", align=TRUE, offset= 1.5, offset.text = 0, textcolor='#34D399', barcolor='#34D399', hjust='left', fontsize = 5, barsize = 1) +
  geom_cladelab(node=27, label="Chile", align=TRUE, offset= 1.5, offset.text = 0, textcolor='#A78BFA', barcolor='#A78BFA', hjust='left', fontsize = 5, barsize = 1) +
  geom_cladelab(node=25, label="Clifton Springs, AUS", align=TRUE, offset= 1.5, offset.text = 0, textcolor='#FBBF24', barcolor='#FBBF24', hjust='left', fontsize = 5, barsize = 1) +
  geom_cladelab(node=32, label="Wollongong, AUS", align=TRUE, offset= 1.5, offset.text = 0, textcolor='#D95319', barcolor='#D95319', hjust='left', fontsize = 5, barsize = 1) +
  geom_cladelab(node=40, label="A. artemisia", align=TRUE, offset= 1.5, offset.text = 0, textcolor='#A3A3A3', barcolor='#A3A3A3', hjust='left', fontsize = 5, barsize = 1, fontface = "italic") +
  geom_cladelab(node=40, label="A. artemisia", align=TRUE, offset= 6, offset.text = 0, textcolor='#A3A3A3', barcolor='#A3A3A3', hjust='left', fontsize = 5, barsize = 1) +
  geom_hilight(node=34, fill="#FCA5A5", alpha=.6) +
  geom_hilight(node=38, fill="dodgerblue4", alpha=.6) +
  geom_hilight(node=36, fill="#34D399", alpha=.6) +
  geom_hilight(node=27, fill="#A78BFA", alpha=.6) +
  geom_hilight(node=25, fill="#FBBF24", alpha=.6) +
  geom_hilight(node=32, fill="#D95319", alpha=.6) +
  geom_hilight(node=40, fill="#A3A3A3", alpha=.6) -> phylo_tree

phylo_tree
