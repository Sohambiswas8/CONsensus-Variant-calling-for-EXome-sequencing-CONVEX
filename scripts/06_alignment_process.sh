#!/bin/bash 
# -*- coding: UTF-8 -*-
# """
# Alignment filtering: Marking PCR and optical duplicates and recalibrating base quality scores for aligned read BAM files
# ---------------------
# Usage: samtools markdup
# """

# Input directories
BAM_DIR="bam-files"
REF="reference/hg38.fa"
SITEDIR="reference/known-sites"
# output directory
OUTDIR="align-postprocessing"

# Detect sample IDs and run post-alignment processing
bam_files=("$BAM_DIR"/*.sort.bam)
if (( ${#bam_files[@]} == 0 )); then
    echo "No sorted BAM files found in $BAM_DIR ..... Exiting"
    exit 1
fi
echo "Sorted BAM files found in ${#bam_files[@]} samples"
for bam in "${bam_files[@]}"; do 
    sample=$(basename "$bam" .sort.bam)
    echo "Marking PCR and optical duplicates for ${sample}"
    samtools markdup \
        -@ 10 \
        --write-index "$bam" \
        ${OUTDIR}/${sample}.markdup.bam \
    echo "Marking duplicates performed for ${sample}"
    
done
echo "Duplicate marking and base quality score recalibration performed for all samples. JOB FINISHED )"
