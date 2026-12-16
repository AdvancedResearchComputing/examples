#!/bin/bash
########################################
# Job Identification & Runtime         #
########################################
#SBATCH --job-name=bam2cram_example_single      # Job name
#SBATCH --account=<slurm_account_name>          # Account name
#SBATCH --time=00:05:00                         # Time limit (HH:MM:SS)
#SBATCH --partition=normal_q                    # Partition name
#SBATCH --output=job_output_%j.out              # Standard output file (%j = job ID)
#SBATCH --error=job_error_%j.err                # Standard error file

#######################################
# CPU and Node Configuration          #
#######################################
#SBATCH --nodes=1                               # Number of nodes
#SBATCH --ntasks-per-node=1                     # Number of tasks (processes) per node
#SBATCH --cpus-per-task=16                      # Number of CPUs per task (threading)
#SBATCH --mem=75G                               # Memory per node

# Description: SLURM job script to compress a BAM file to CRAM format using samtools. See this article (https://gatk.broadinstitute.org/hc/en-us/articles/360035890791-SAM-or-BAM-or-CRAM-Mapped-sequence-data-formats) for more information.
# Usage: sbatch bam2cram_example_singleinput.slurm
# Expected duration: <1 minute, compressed a 3.9 GB BAM file to a 2 GB CRAM file.
# Note: Retain the reference you use to compress the BAM file to CRAM format, as it will be required for decompression.


module load SAMtools/1.21-GCC-13.3.0

# Set @ to 15 because we have 16 CPUs allocated to this job, and the @ is number of additional threads to use for compression.  The total number of threads used will be 1 + @ = 16 threads. 
samtools view -@ 15 -T /home/$USER/parabricks/example_data/parabricks_sample/Ref/Homo_sapiens_assembly38.fasta -C -o sample1.cram sample1.bam


