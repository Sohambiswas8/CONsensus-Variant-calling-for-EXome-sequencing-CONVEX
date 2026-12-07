#!/usr/bin/env bash
set -euo pipefail

INPUT="varcall/mt2-filter/FilterMutectCalls"
OUT="LPS-somatic-analysis/01_candidate_variants"

mkdir -p "${OUT}/PASS" "${OUT}/REVIEW"

samples=(LPS{1..9} LPSUK1)

for sample in "${samples[@]}"; do

    echo "Processing ${sample}"

    bcftools view \
        -f PASS \
        -Oz \
        -o "${OUT}/PASS/${sample}.PASS.vcf.gz" \
        "${INPUT}/${sample}.filtered.vcf.gz"

    bcftools index -t \
        "${OUT}/PASS/${sample}.PASS.vcf.gz"

done

echo "PASS extraction completed."
