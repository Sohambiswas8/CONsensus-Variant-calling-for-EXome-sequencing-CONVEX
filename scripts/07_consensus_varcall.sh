#!/bin/bash 
# -*- coding: UTF-8 -*-
# """
# Variant calling: Variant calling using Freebayes, BCFtools, Vt and Varscan with consensus callng
# ---------------------
# Usage1: freebayes
# Usage2: bcftools
# Usage3: vt discover
# Usage4: varscan mpileup2snp
# Usage5: varscan mpileup2indel
# """

# Input directories
FINAL_BAM_DIR="align-postprocessing"
REF="reference/hg38.fa"
SITEDIR="reference/known-sites"

# Output directory
OUTDIR="varcall"
OUTFILTER="varcall/consensus"
FB="varcall/freebayes"
BCF="varcal/bcftools"
VT="varcall/Vt"
VSSNP="varcall/varscan_snp"
VSIND="varcall/varscan_indel"
CONS="varcall/consensus"

# Detect sample IDs and run mutation calling
in_bam_files=("$FINAL_BAM_DIR"/*.final.bam)
if (( ${#in_bam_files[@]} == 0 )); then
    echo "No sorted BAM files found in $FINAL_BAM_DIR ..... Exiting"
    exit 1
fi
echo "Sorted BAM files found in ${#in_bam_files[@]} samples"
for bam in "${in_bam_files[@]}"; do 
    sample=$(basename "$bam" .final.bam)
    echo "Calling variants through freebayes for ${sample}"
    /home/Software/freebayes/freebayes \
        -f "$REF" \
        -i "$bam" \
        > ${FB}/${sample}_freebayes.vcf
    echo "Freebayes initial calls performed for ${sample}"
    echo "Calling variants through BCFtools for ${sample}"
    /home/Software/bcftools/bcfools call \
        -I ${REF} \
        -Ov \
        -o ${BCF}/${sample}_bcftools.vcf
    echo "Call complete for ${sample}"
done
echo "JOB FINISHED :)"
