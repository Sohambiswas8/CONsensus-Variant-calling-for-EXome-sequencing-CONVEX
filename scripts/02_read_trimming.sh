#!/bin/bash 
# -*- coding: UTF-8 -*-
# """
# Trim raw reads: Trimming of adapter and poly-G sequences from reads generate through Illumina NextSeq 2000 platform
# ---------------
# Usage: fastp <parameters> <reads>   
# """

# Input directories
FASTQ_DIR="reads"
TRIM_DIR="trim-reads"
TRIM_REPORT="trim-reports"

# Detect R1/R2 fastq reads and run trimming
r1_files=("$FASTQ_DIR"/*_R1.fastq.gz)
if (( ${#r1_files[@]} == 0 )); then
    echo "No Forward (R1) Fastq read file found in $FASTQ_DIR ..... Exiting"
    exit 1
fi
echo "Forward (R1) Fastq reads found in ${#r1_files[@]} samples"
for r1 in "${r1_files[@]}"; do 
    sample=$(basename "$r1" _R1.fastq.gz)
    r2=${FASTQ_DIR}/${sample}_R2.fastq.gz

    echo "Running adapter and poly-G trim for ${sample}"
    fastp --in1 "$r1" --in2 "$r2" \
          --out1 "${TRIM_DIR}/${sample}_R1_trim.fastq.gz" --out2 "${TRIM_DIR}/${sample}_R2_trim.fastq.gz" \
          --detect_adapter_for_pe \
          --trim_poly_g --poly_g_min_len 10 \
          --qualified_quality_phred 20 --unqualified_percent_limit 40 \
          --length_required 50 \
          --html "${TRIM_REPORT}/${sample}_fastp_report.html" --json "${TRIM_REPORT}/${sample}_fastp_report.json" \
          --report_title "${sample} Fastp Trimming Report"
    echo "Adapter and poly-G trimming completed for ${sample}"
done

echo "All samples processed. JOB FINISHED :)"
echo "Trimmed FASTQ files: $TRIM_DIR"
echo "Fastp reports:       $FASTP_REPORT"
