#!/bin/bash 
# -*- coding: UTF-8 -*-
# """
# Reference alignment: Aligning the reads against the reference genome (hg38)
# ---------------------
# Usage: bwa-mem2 mem <parameters> <sample1_R1.fastq.gz> <sample1_R2.fastq.gz> <reference_genome.fa> > -o <sample1_aligned.sam>
# """

# Input directories
TRIM_FASTQ_DIR="trim-reads"
BAM_DIR="bam-files"

# Detect R1/R2 fastq reads and run QC
r1_files=("$TRIM_FASTQ_DIR"/*_R1_trim.fastq.gz)
if (( ${#r1_files[@]} == 0 )); then
    echo "No Forward (R1) Fastq read file found in $TRIM_FASTQ_DIR ..... Exiting"
    exit 1
fi
echo "Forward (R1) Fastq reads found in ${#r1_files[@]} samples"
for r1 in "${r1_files[@]}"; do 
    sample=$(basename "$r1" _R1_trim.fastq.gz)
    r2=${TRIM_FASTQ_DIR}/${sample}_R2_trim.fastq.gz
    id=${sample}
    lib=${id}
    sm=${id}

    echo "Running reference alignment on ${sample}"
    bowtie2 -x ${BOWTIE2_INDEX} -1 ${r1} -2 ${r2} --rg-id "00${sample}" --rg "SM:${sample}" --rg "PL:ILLUMINA" \
    --threads 20 -t -b "${BAM_DIR}/${sample}.bam"
    echo "Alignment performed for ${sample}"
    echo "Sorting and indexing BAM for sample ${sample}"
    samtools sort -@ 10 -O BAM -o ${BAM_DIR}/${sample}.sort.bam ${BAM_DIR}/${sample}.bam
    samtools index ${BAM_DIR}/${sample}.sort.bam
    echo "Sorted and indexed BAM file created for ${sample}" 
done

echo "Alignment, sorting and indexing performed for all samples. JOB FINISHED ):
