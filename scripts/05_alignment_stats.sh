#!/bin/bash 
# -*- coding: UTF-8 -*-
# """
# Alignment statistics: Generating alignment statistics for aligned read BAM files
# ---------------------
# Usage1: samtools flagstat
# Usage2: samtools depth
# Usage3: mosdepth
# """

PICARDJARPATH="/home/Software/picard.jar"
# Input directories
BAM_DIR="sam-files"
BAM_STATS_DIR="align-stats"

# Output file for mean depth
outfile="${BAM_STATS_DIR}/mean_depth.txt"
printf "Sample\tMean_Depth\n" > "$outfile"

# Detect sample IDs and run alignment statistics
bam_files=("$BAM_DIR"/*.sort.bam)
if (( ${#bam_files[@]} == 0 )); then
    echo "No sorted BAM files found in $BAM_DIR ..... Exiting"
    exit 1
fi
echo "Sorted BAM files found in ${#bam_files[@]} samples"
for bam in "${bam_files[@]}"; do 
    sample=$(basename "$bam" .sort.bam)
    echo "Generating alignment statistics for ${sample}"
    # Generate flagstats
    samtools flagstat "$bam" > ${BAM_STATS_DIR}/${sample}.flagstat.txt
    # Calculate average depth and coverage
    echo "Calculating AVG depth and coverage"
    mean_depth=$(samtools depth -@ 10 -a "$bam" |
        awk '{sum += $3; cnt++} END {
            if (cnt > 0) printf "%.3f", sum/cnt;
            else printf "NA"
        }')
    printf "%s\t%s\n" "$sample" "$mean_depth" >> "$outfile"
    echo "Calculating insert size"
    java -Xmx4g -jar $PICARDJARPATH CollectInsertSizeMetrics \
        -I "$bam" \
        -O ${BAM_STATS_DIR}/${sample}.insert_size_metrics.txt \
        -H ${BAM_STATS_DIR}/${sample}.insert_size_histogram.pdf \
        -M 0.05
    echo "Calculating genomic depth by Mosdepth"
    /home/Software/mosdepth -t 10 -b reference/hg38.chrom.sizes.bed \
        ${BAM_STATS_DIR}/${sample} "$bam"
done
