#!/bin/bash
for sample in LPS{1..9} LPSUK1; do
    echo "Getting statistics for ${sample}"
    bcftools stats \
        LPS-somatic-analysis/01_candidate_variants/PASS/${sample}.PASS.vcf.gz \
        > LPS-somatic-analysis/01_candidate_variants/PASS/${sample}.stats.txt

done
for sample in LPS{1..9} LPSUK1; do
    echo "Collecting evidence for each PASS site in ${sample}"
    printf "CHROM\tPOS\tREF\tALT\tFILTER\tTLOD\tDepth\tGT\tAD\tAF\tDP\n" > LPS-somatic-analysis/01_candidate_variants/PASS/${sample}.evidence.tsv
    bcftools query \
        -f '%CHROM\t%POS\t%REF\t%ALT\t%FILTER\t%INFO/TLOD\t%INFO/DP\t[%GT\t%AD\t%AF\t%DP]\n' \
        LPS-somatic-analysis/01_candidate_variants/PASS/${sample}.PASS.vcf.gz \
        >> LPS-somatic-analysis/01_candidate_variants/PASS/${sample}.evidence.tsv

done
echo "COMPLETE !!"
