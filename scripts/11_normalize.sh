#!/bin/bash

REF="reference/hg38.fa"
echo "Left-aligning Indels and normalizing multi-allelic sites"

for sample in LPS{1..9} LPSUK1; do

    bcftools norm \
        -f "${REF}" \
        -m -any \
        --check-ref e \
        LPS-somatic-analysis/01_candidate_variants/PASS/${sample}.PASS.vcf.gz \
        -Oz \
        -o LPS-somatic-analysis/01_candidate_variants/NORMALIZED/${sample}.norm.vcf.gz

    bcftools index -t \
        LPS-somatic-analysis/01_candidate_variants/NORMALIZED/${sample}.norm.vcf.gz

done
