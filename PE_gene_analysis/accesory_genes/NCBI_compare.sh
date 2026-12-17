#!/bin/bash

source ~/miniconda3/bin/activate anvio-9
cd /home/bioinfo5/scratch/11_Project/expanded
# First, extract amino acid sequences from the 524-533 accessory genome CSV created during gene extraction step. This is just in a column on the excel sheet
python3 -c '
import pandas as pd

df = pd.read_csv("PAN_18_NEW/Semibin26_Accessory_Genes_18pan.csv")
island = df[df["gene_callers_id"].between(524, 533)].sort_values("gene_callers_id")

with open("SemiBin26_accessory_island.faa", "w") as out:
    for _, row in island.iterrows():
        out.write(f">SemiBin26_gene_{row[\"gene_callers_id\"]}\n{row[\"aa_sequence\"]}\n")
'

# Loops through each of 17 available NCBI A. mucicolens genoms and predicts ORFs with prodigal and make them into AA fasta files.
# Then combins all AA sequences into one file to easily test and compresses into a DIAMOND database for fast search
mkdir -p ncbi_proteins
for f in PAN_18_NEW/GCA_*.fa; do
    base=$(basename "$f" .fa)
    prodigal -i "$f" -a "ncbi_proteins/${base}.faa" -p single -q
done

cat ncbi_proteins/GCA_*.faa > all_ncbi_Amucicolens.faa
diamond makedb --in all_ncbi_Amucicolens.faa -d all_ncbi_Amucicolens_db --quiet


# Run strict (70% AA identity, 70% query coverage) and relaxed (30% AA id, 50% query coverage) DIAMOND searches
# This will compare the 9 genes from SemiBin26 across every protein sequence of full genome A. mucicolens available on NCBI
diamond blastp -q SemiBin26_accessory_island.faa -d all_ncbi_Amucicolens_db \
    -o accessory_strict.tsv --id 70 --query-cover 70 --evalue 1e-5 \
    --outfmt 6 qseqid sseqid pident length qcovhsp evalue bitscore --quiet

diamond blastp -q SemiBin26_accessory_island.faa -d all_ncbi_Amucicolens_db \
    -o accessory_relaxed.tsv --id 30 --query-cover 50 --evalue 1e-5 \
    --outfmt 6 qseqid sseqid pident length qcovhsp evalue bitscore --quiet

# This last bit is an easy way to find the top coverage hits without going through the entire relaxed hits file, it goes through the relaxed hits .csv file
# and automatically picks out the sequences with the highest alignment and reports them back
python3 -c '
import pandas as pd

cols = ["qseqid", "sseqid", "pident", "length", "qcovhsp", "evalue", "bitscore"]
df = pd.read_csv("accessory_relaxed.tsv", sep="\t", names=cols)
top_hits = df.sort_values(["pident", "bitscore"], ascending=False).drop_duplicates("qseqid").sort_values("qseqid")
top_hits.to_csv("accessory_relaxed_top_hits.csv", index=False)
print(top_hits[["qseqid", "sseqid", "pident", "qcovhsp", "evalue"]].to_string(index=False))