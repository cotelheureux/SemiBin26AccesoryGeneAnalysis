#!/bin/bash

source ~/miniconda3/bin/activate enzyme_tree

cd /home/bioinfo5/scratch/11_Project/Phylogenetics/PROJECTAA

# Cannot use GtoTree in this case becuase we are using AA and not nucleotide sequences. Instead, MAFFT aligns the sequences and IQ-TREE builds the tree
# First you must download Achromobacter reference amino acid sequences from NCBI
# Remove stop codons from the extra Achromobacter and outgroup reference sequences
cat ReferenceLaccases2/*.faa | sed 's/\*//g' > extra_achromobacter.faa

# Combine SemiBin_26 laccases with the Achromobacter and outgroup references to create a continous file of AA sequences for tree building
cat all_laccases.faa extra_achromobacter.faa > laccase_tree_input.faa

# Align sequences using MAFFT and build the tree with IQ-TREE
mafft --auto laccase_tree_input.faa > laccase_aligned.faa
iqtree -s laccase_aligned.faa -m MFP -bb 1000 -nt AUTO

# Download the resulting .tre file and view on iTol website