#!/bin/bash 
# -*- coding: UTF-8 -*-
# """
# Quality control (QC): Checking quality of raw fastq reads generated through Illumina NextSeq 2000 platform
# ---------------------
# Usage: fastqc <parameters> <sample1_R1.fastq.gz> <sample1_R2.fastq.gz> ..... <sampleN_R{1/2}.fastq.gz>
# """

# Input directories
FASTQ_DIR="reads"
QC_REPORT="qc-metrics"

# Detect R1/R2 fastq reads and run QC
r1_files=("$FASTQ_DIR"/*_R1.fastq.gz)
if (( ${#r1_files[@]} == 0 )); then
    echo "No Forward (R1) Fastq read file found in $FASTQ_DIR ..... Exiting"
    exit 1
fi
echo "Forward (R1) Fastq reads found in ${#r1_files[@]} samples"
for r1 in "${r1_files[@]}"; do 
    sample=$(basename "$r1" _R1.fastq.gz)
    r2=${FASTQ_DIR}/${sample}_R2.fastq.gz

    echo "Running quality check on ${sample}"
    fastqc "$r1" "$r2" --outdir ${QC_REPORT}
    echo "Quality check performed for ${sample}"
done

# Aggregate all quality reports into one file/report
echo "Aggregating all QC reports through MultiQC"
multiqc --filename ${QC_REPORT}/aggregated_multiqc_report.html \
        --outdir ${QC_REPORT} --title "Multiqc Report for cohort samples" ${QC_REPORT}/*
echo "QC aggregation performed for all samples. JOB FINISHED ):"
