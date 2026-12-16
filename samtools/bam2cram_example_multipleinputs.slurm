#!/bin/bash
########################################
# Job Identification & Runtime         #
########################################
#SBATCH --job-name=bam2cram_example_multiple             # Job name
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

# Description: SLURM job script to compress a directory of BAM files to CRAM format using samtools and parallel. See this article (https://gatk.broadinstitute.org/hc/en-us/articles/360035890791-SAM-or-BAM-or-CRAM-Mapped-sequence-data-formats) for more information.
# Usage: sbatch bam2cram_example_multipleinputs.slurm
# Expected duration: ~1 minute, compressed two 3.9 GB BAM files to two 2 GB CRAM files in parallel.
# Note: Retain the reference you use to compress the BAM files to CRAM format, it will be required for decompression.


module load SAMtools/1.21-GCC-13.3.0
module load parallel/20240722-GCCcore-13.3.0

# Get the number of cores we have to work with
CORES=$(nproc)

# We want 8 cores per compression job
CORES_PER_JOB=8

# Determine the number of jobs we can run based on the number of cores available and the number of cores per job
PARALLEL_JOBS=$(((CORES + CORES_PER_JOB - 1)/CORES_PER_JOB))

# Determine the number of threads to use for each samtools command based on the number of cores per job
SAMTOOLS_THREADS=$((CORES_PER_JOB - 1))


# Run compression in parallel for all BAM files in the current directory. Replace the reference genome path (-T) with your own reference genome path if needed.
# Want to see what the parallel command will do before running it? Uncomment the line below to perform a dry run.
# parallel --dry-run -j "$PARALLEL_JOBS" "samtools view -@ "$SAMTOOLS_THREADS" -T "/home/$USER/parabricks/example_data/parabricks_sample/Ref/Homo_sapiens_assembly38.fasta" -C -o {.}.cram {}" ::: *.bam

parallel -j "$PARALLEL_JOBS" "samtools view -@ "$SAMTOOLS_THREADS" -T "/home/$USER/parabricks/example_data/parabricks_sample/Ref/Homo_sapiens_assembly38.fasta" -C -o {.}.cram {}" ::: *.bam


