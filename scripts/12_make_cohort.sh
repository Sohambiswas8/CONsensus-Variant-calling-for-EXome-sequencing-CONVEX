#1/bin/bash

bcftools merge \
    --force-samples \
    -m all \
    LPS-somatic-analysis/01_candidate_variants/NORMALIZED/LPS1.norm.vcf.gz \
    LPS-somatic-analysis/01_candidate_variants/NORMALIZED/LPS2.norm.vcf.gz \
    LPS-somatic-analysis/01_candidate_variants/NORMALIZED/LPS3.norm.vcf.gz \
    LPS-somatic-analysis/01_candidate_variants/NORMALIZED/LPS4.norm.vcf.gz \
    LPS-somatic-analysis/01_candidate_variants/NORMALIZED/LPS5.norm.vcf.gz \
    LPS-somatic-analysis/01_candidate_variants/NORMALIZED/LPS6.norm.vcf.gz \
    LPS-somatic-analysis/01_candidate_variants/NORMALIZED/LPS7.norm.vcf.gz \
    LPS-somatic-analysis/01_candidate_variants/NORMALIZED/LPS8.norm.vcf.gz \
    LPS-somatic-analysis/01_candidate_variants/NORMALIZED/LPS9.norm.vcf.gz \
    LPS-somatic-analysis/01_candidate_variants/NORMALIZED/LPSUK1.norm.vcf.gz \
    -Oz \
    -o LPS-somatic-analysis/01_candidate_variants/cohort/LPS.cohort.vcf.gz

bcftools index -t \
    LPS-somatic-analysis/01_candidate_variants/cohort/LPS.cohort.vcf.gz
