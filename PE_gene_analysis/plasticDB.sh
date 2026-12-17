#!/bin/bash

#Call genes(orfs) with prodigal and search SemiBin_26 across PlasticDB(downloaded from plasticdb.com) using diamond blastp. 
# This will identify any plastic degrading genes in SemiBin_26 and the 4 reference mucicolens genomes by comparing them to the PlasticDB diamond database of known plastic degrading genes
cd /home/bioinfo5/scratch/11_Project/PlasticGenes
prodigal -i SemiBin_26.fna -a genome_proteins.faa -o genes.gbk -p meta
diamond makedb --in PlasticDB.fasta -d plasticdb
diamond blastp -d plasticdb -q genome_proteins.faa -o plastic_hits.tsv --evalue 1e-5 --id 30 --outfmt 6 qseqid sseqid pident length evalue bitscore stitle

#Do the same PlasticDB search for the 4 reference mucicolens genomes the same exact way
cd /home/bioinfo5/scratch/11_Project/PlasticGenesIA
prodigal -i IA.fna -a genome_proteins.faa -o genes.gbk -p meta
diamond makedb --in PlasticDB.fasta -d plasticdb
diamond blastp -d plasticdb -q genome_proteins.faa -o plastic_hits.tsv --evalue 1e-5 --id 30 --outfmt 6 qseqid sseqid pident length evalue bitscore stitle

cd /home/bioinfo5/scratch/11_Project/PlasticGenesY3
prodigal -i Y3.fna -a genome_proteins.faa -o genes.gbk -p meta
diamond makedb --in PlasticDB.fasta -d plasticdb
diamond blastp -d plasticdb -q genome_proteins.faa -o plastic_hits.tsv --evalue 1e-5 --id 30 --outfmt 6 qseqid sseqid pident length evalue bitscore stitle

cd /home/bioinfo5/scratch/11_Project/PlasticGenesLMG
prodigal -i LMG.fna -a genome_proteins.faa -o genes.gbk -p meta
diamond makedb --in PlasticDB.fasta -d plasticdb
diamond blastp -d plasticdb -q genome_proteins.faa -o plastic_hits.tsv --evalue 1e-5 --id 30 --outfmt 6 qseqid sseqid pident length evalue bitscore stitle

cd /home/bioinfo5/scratch/11_Project/PlasticGenesJD417
prodigal -i JD417.fasta -a genome_proteins.faa -o genes.gbk -p meta
diamond makedb --in PlasticDB.fasta -d plasticdb
diamond blastp -d plasticdb -q genome_proteins.faa -o plastic_hits.tsv --evalue 1e-5 --id 30 --outfmt 6 qseqid sseqid pident length evalue bitscore stitle

#After looking at plastic_hits.tsv, pulled out the 7 laccase hits(only PE hit) across SemiBin_26 and the reference genomes to use for creating a tree
#there are no results to this but it is a preliminary step to get the laccase sequences for tree building. The next script phylo_tree_laccase.sh will build the tree using these sequences and a few more reference sequences from NCBI
cd /home/bioinfo5/scratch/11_Project/SignalP
python3 -c '
import glob
targets = {
    "k121_64088_12": "SemiBin26_PE_bead",
    "CP087159.1_478": "JD417_Sludge_1",
    "CP087159.1_4043": "JD417_Sludge_2",
    "CP087159.1_4101": "JD417_Sludge_3",
    "NZ_CP082965.1_4607": "IA_Human",
    "NZ_CP123364.1_427": "Y3_AnalSwab",
    "NZ_CADIJP010000015.1_56": "LMG_Human"
}
found = {}
for faa_file in sorted(glob.glob("*.faa")):
    if faa_file in {"top_candidates.faa", "all_laccases.faa", "ref_laccase.faa"}:
        continue
    current_id = None
    seq_lines = []
    with open(faa_file) as f:
        for line in f:
            if line.startswith(">"):
                if current_id in targets:
                    found[current_id] = "".join(seq_lines).replace("*", "")
                current_id = line[1:].split()[0]
                seq_lines = []
            else:
                seq_lines.append(line.strip())
        if current_id in targets:
            found[current_id] = "".join(seq_lines).replace("*", "")
with open("all_laccases.faa", "w") as out:
    for gene_id, label in targets.items():
        if gene_id in found:
            out.write(f">{label}_{gene_id}\n{found[gene_id]}\n")
        else:
            print(f"Could not find {gene_id} in any .faa file here.")
print(f"Found {len(found)}/7 laccase sequences to all_laccases.faa")
'