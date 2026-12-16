#!/bin/bash
#SBATCH --job-name=genomeQC
#SBATCH --nodelist=bioinfo5
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=calvin.cote-lheureux1@marist.edu
#SBATCH --nodes=1                   # One node per task
#SBATCH --ntasks=1                  # One task per job
#SBATCH --cpus-per-task=6          # Threads
#SBATCH --time=4:00:00             # Extra time just in case
#SBATCH -e genomeQC.err
#SBATCH -o genomeQC.out

# 1 - Load any necessary conda environments

source ~/miniconda3/bin/activate checkm2

# 2 - Configure Paths [CHANGE THESE!!!]

GENOMES=/home/bioinfo5/scratch/05_BINNING/dastool/PE28C_DASTool_DASTool_bins
OUTPUT_DIR=/home/bioinfo5/scratch/06_GTDB_CHECKM2

# 3 - Pipeline

checkm2 predict \
--threads $SLURM_CPUS_PER_TASK \
--input $GENOMES \
--output-directory $OUTPUT_DIR/CHECKM2_OUTPUT \
--database_path /mnt/classroom_shared/workspace/CheckM2_Database/uniref100.KO.1.dmnd \
-x fa   # Change this if necessary
