# SemiBin26-MAG-Analysis
# This repository contains a reproducible pipeline that was used to identify and evaluate the uniqueness of accessory genes potentially associated with polyethylene(PE) degradation of an Achromobacter mucicolens MAG "SemiBin26" isolated from a metagenomic sample taken from a PE bead in the York River (VA, USA)

## Scripts
- Metagenome raw quality assesment: ['fastqc.sh](./Prelim/FastQC.sh) - Runs FastQC on the raw paired-end PE28C reads to check read quality, GC content, duplication levels, and adapter content.

- SemiBin26 MAG assembly: ['prelim](./Prelim)
    - [`spades_megahit_assembly.sh`](./Prelim/MAG%20Assembly/spades_megahit_assembly.sh) - Assembles the raw metagenomic reads into contigs using both metaSPAdes v3.15.5 and MEGAHIT.
    - [`QUAST.sh`](./Prelim/MAG%20Assembly/QUAST.sh) - Evaluates and compares the SPAdes and MEGAHIT assemblies with MetaQUAST
    - [`bowtie2_mapping.sh`](./Prelim/MAG%20Assembly/bowtie2_mapping.sh) - Maps the raw reads back to the selected MEGAHIT assembly with Bowtie2
    - [`binning.sh`](./Prelim/MAG%20Assembly/binning.sh) - Bins contigs into MAGs using MetaBAT2, CONCOCT, MaxBin2, and SemiBin2, then deduplicates and consolidates them with DASTool
    - [`checkm2_genome_quality.sh`](./Prelim/MAG%20Assembly/checkm2_genome_quality.sh) - Assesses MAG completeness and contamination with CheckM2 and assigns High, Medium, or Low quality tiers based on MIMAG standards.
    - [`coverm_gtdbtk_tax.sh`](./Prelim/MAG%20Assembly/coverm_gtdbtk_tax.sh) -  Assigns taxonomy to each MAG using GTDB-Tk and calculates coverage depth and relative abundance with CoverM.
    
- SemiBin26 PE related gene analysis: [PE_gene_analysis](./PE_gene_analysis/)
    - [`plasticDB.sh`](./PE_gene_analysis/plasticDB.sh) - Compares the SemiBin26 proteome and reference A. mucicolens proteomes against PlasticDB to identify plastic degrading enzymes.
    -  [`phylo_tree_laccase.sh`](./PE_gene_analysis/phylo_tree_laccase.sh) - Aligns the SemiBin26 multicopper oxidase  with Achromobacter orthologs
    - [`accesory_genes`](./PE_gene_analysis/accesory_genes/) - 
        - [`acc_gene_extract.sh`](./PE_gene_analysis/accesory_genes/acc_gene_extract.sh) - xtracts and annotates the SemiBin26 specific accessory gene bin from the pangenome 
        - [`NCBI_compare.sh`](./PE_gene_analysis/accesory_genes/NCBI_compare.sh) - Screens the SemiBin26  island against the predicted proteomes of the 17 NCBI A. mucicolens reference genomes using DIAMOND blastp at different thresholds
        - [`anvio_pangenome.sh`](./PE_gene_analysis/accesory_genes/anvio_pangenome.sh) - Builds the 18-genome A. mucicolens pangenome in anvi'o v9 

