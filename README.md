# SemiBin26-MAG-Analysis
# This repository contains a reproducible pipeline that was used to identify and evaluate the uniqueness of accessory genes potentially associated with polyethylene(PE) degradation of an Achromobacter mucicolens MAG "SemiBin26" isolated from a metagenomic sample taken from a PE bead in the York River (VA, USA)

## Scripts
- Metagenome raw quality assesment: ['fastqc.sh](./Prelim/FastQC.sh)

- SemiBin26 MAG assembly: ['prelim](./Prelim)
    - [`spades_megahit_assembly.sh`](./Prelim/MAG%20Assembly/spades_megahit_assembly.sh)
    - [`QUAST.sh`](./Prelim/MAG%20Assembly/QUAST.sh)
    - [`bowtie2_mapping.sh`](./Prelim/MAG%20Assembly/bowtie2_mapping.sh)
    - [`binning.sh`](./Prelim/MAG%20Assembly/binning.sh)
    - [`checkm2_genome_quality.sh`](./Prelim/MAG%20Assembly/checkm2_genome_quality.sh)
    - [`coverm_gtdbtk_tax.sh`](./Prelim/MAG%20Assembly/coverm_gtdbtk_tax.sh)
    
- SemiBin26 PE related gene analysis: [PE_gene_analysis](./PE_gene_analysis/)
    - [`plasticDB.sh`](./PE_gene_analysis/plasticDB.sh)
    -  [`phylo_tree_laccase.sh`](./PE_gene_analysis/phylo_tree_laccase.sh)
    - [`accesory_genes`](./PE_gene_analysis/accesory_genes/)
        - [`acc_gene_extract.sh`](./PE_gene_analysis/accesory_genes/acc_gene_extract.sh)
        - [`NCBI_compare.sh`](./PE_gene_analysis/accesory_genes/NCBI_compare.sh)
        - [`anvio_pangenome.sh`](./PE_gene_analysis/accesory_genes/anvio_pangenome.sh)


PlasticsDB
SignalP 6.0
Phylogenetic tree of laccase

Pangenome
Accessory genes analysis and extraction
Comparing catabolic island to N=17 A. mucicolens NCBI genomes
