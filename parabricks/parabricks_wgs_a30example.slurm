#!/bin/bash
########################################
# Job Identification & Runtime         #
########################################
#SBATCH --job-name=parabricks_WGS_a30example    # Job name
#SBATCH --account=<slurm_account_name>          # Account name
#SBATCH --time=00:20:00                         # Time limit (HH:MM:SS)
#SBATCH --partition=a30_normal_q                # Partition name
#SBATCH --output=job_output_%j.out              # Standard output file (%j = job ID)
#SBATCH --error=job_error_%j.err                # Standard error file

#######################################
# CPU and Node Configuration          #
#######################################
#SBATCH --nodes=1                               # Number of nodes
#SBATCH --ntasks-per-node=1                     # Number of tasks (processes) per node
#SBATCH --gres=gpu:2                            # Get two gpus
#SBATCH --gres-flags=enforce-binding            # Only allocate CPUs bound to assigned GPUs
#SBATCH --cpus-per-task=32                      # Number of CPUs per task (threading)
#SBATCH --mem=175G                              # Memory per node

# Description: SLURM job script to map whole genome sequencing (WGS) read to a genome and call variants with parabricks. 
# Usage: sbatch parabricks_wgs_a30example.slurm
# Expected duration and GPU usage: ~15 minutes, 80%-90% GPU utlization, GPU utilization can be checked using the $SLURM_JOBID.parabricks.wgs.a30.gpu.log file
# Note: Read groups should be modified for your specific study. 

# Track gpu usage
nvidia-smi --query-gpu=timestamp,name,pci.bus_id,driver_version,temperature.gpu,utilization.gpu,utilization.memory,memory.total,memory.free,memory.used --format=csv -l 3 > $SLURM_JOBID.parabricks.wgs.a30.gpu.log &

module reset

module load Parabricks

# Download data 
cd /scratch/$USER/

# Download the data
wget -O parabricks_sample.tar.gz https://s3.amazonaws.com/parabricks.sample/parabricks_sample.tar.gz

# Extract the data
tar -xf parabricks_sample.tar.gz && rm parabricks_sample.tar.gz

### Map WGS reads to a genome


pbrun fq2bam --num-gpus 2 --ref /scratch/$USER/parabricks_sample/Ref/Homo_sapiens_assembly38.fasta \
--in-fq /scratch/$USER/parabricks_sample/Data/sample_1.fq.gz /scratch/$USER/parabricks_sample/Data/sample_2.fq.gz "@RG\tID:sample.lib1\tLB:mylibrary\tPL:Illumina\tPU:NovaSeq6000\tSM:sample" \
--out-bam $TMPDIR/output.a30.example.bam \
--tmp-dir $TMPDIR \
--cigar-on-gpu \
--gpusort \
--gpuwrite


### Call variants 


pbrun haplotypecaller --num-gpus 2 --ref /scratch/$USER/parabricks_sample/Ref/Homo_sapiens_assembly38.fasta \
--in-bam $TMPDIR/output.a30.example.bam \
--out-variants $TMPDIR/variants.a30.example.vcf \
--tmp-dir $TMPDIR


# Move output bam file to your scratch directory
mv $TMPDIR/output.a30.example.bam /scratch/$USER/
mv $TMPDIR/variants.a30.example.vcf /scratch/$USER/

# Gzip vcf
gzip /scratch/$USER/variants.a30.example.vcf