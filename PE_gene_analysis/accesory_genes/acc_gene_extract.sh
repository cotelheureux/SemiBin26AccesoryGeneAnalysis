#!/bin/bash

anvi-summarize -p Achromobactermucicolens/Achromobactermucicolens-PAN.db \
               -g Achromobactermucicolens-GENOMES.db \
               -C Accessory_Bins \
               -o PANGENOME_SUMMARY_18

gunzip -f PANGENOME_SUMMARY_18/Achromobactermucicolens_gene_clusters_summary.txt.gz

python3 -c '
import pandas as pd

df = pd.read_csv("PANGENOME_SUMMARY_18/Achromobactermucicolens_gene_clusters_summary.txt", sep="\t")

acc = df[(df["bin_name"] == "SemiBin26_Accessory") & (df["genome_name"] == "SemiBin_26")]
acc.to_csv("Semibin26_Accessory_Genes_18pan.csv", index=False)
