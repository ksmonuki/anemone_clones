### Plot biogeography tree

### Load dependencies
library(treeio)
library(ggtree)
library(ape)
library(tidytree)

### Read in NEXUS file from FigTree
nexus <- read.nexus("/Users/keiramonuki/Documents/Sanford\ Lab/Sanford_Lab/export_figtree")

### View file
nexus

### Get node numbering
ggtree(nexus, branch.length = "none") +
  geom_tiplab() +
  geom_text2(aes(subset=!isTip, label=node))

### Plot tree
ggtree(nexus, branch.length = "none") +
  geom_tiplab(fontface = "italic") + 
  geom_cladelab(node=66, label="Tomales Bay, USA", align=TRUE, offset= 2, offset.text = 0.5, textcolor='#FCA5A5', barcolor='#FCA5A5', angle = 270, hjust='center', fontsize = 5, barsize = 1) + 
  geom_cladelab(node=80, label="North Island, NZ", align=TRUE, offset= 2, offset.text = 0.5, textcolor='dodgerblue4', barcolor='dodgerblue4', angle = 270, hjust='center', fontsize = 5, barsize = 1) +
  geom_cladelab(node=57, label="South Island, NZ", align=TRUE, offset= 2, offset.text = 0.5, textcolor='#34D399', barcolor='#34D399', angle = 270, hjust='center', fontsize = 5, barsize = 1) +
  geom_cladelab(node=52, label="Chile", align=TRUE, offset= 2, offset.text = 0.5, textcolor='#A78BFA', barcolor='#A78BFA', angle = 270, hjust='center', fontsize = 5, barsize = 1) +
  geom_cladelab(node=89, label="Clifton Springs, AUS", align=TRUE, offset= 2, offset.text = 0.5, textcolor='#FBBF24', barcolor='#FBBF24', angle = 270, hjust='center', fontsize = 5, barsize = 1) +
  geom_hilight(node=66, fill="#FCA5A5", alpha=.6) +
  geom_hilight(node=80, fill="dodgerblue4", alpha=.6) +
  geom_hilight(node=57, fill="#34D399", alpha=.6) +
  geom_hilight(node=52, fill="#A78BFA", alpha=.6) +
  geom_hilight(node=89, fill="#FBBF24", alpha=.6) -> biogeog_tree

biogeog_tree
