#!/bin/bash

for sample in LPS{1..9} LPSUK1; do

    echo "Extracting Non-Pass from ${sample}"
    bcftools view \
        -i 'FILTER!="PASS" && FILTER="weak_evidence"' \
        -Oz \
        -o LPS-somatic-analysis/01_candidate_variants/REVIEW/${sample}.weak_evidence.vcf.gz \
        varcall/mt2-filter/FilterMutectCalls/${sample}.filtered.vcf.gz

    bcftools view \
        -i 'FILTER!="PASS" && FILTER="clustered_events"' \
        -Oz \
        -o LPS-somatic-analysis/01_candidate_variants/REVIEW/${sample}.clustered_events.vcf.gz \
        varcall/mt2-filter/FilterMutectCalls/${sample}.filtered.vcf.gz

    bcftools view \
        -i 'FILTER!="PASS" && FILTER="haplotype"' \
        -Oz \
        -o LPS-somatic-analysis/01_candidate_variants/REVIEW/${sample}.haplotype.vcf.gz \
        varcall/mt2-filter/FilterMutectCalls/${sample}.filtered.vcf.gz

done
echo "Indexing all vcf.gz"
ls LPS-somatic-analysis/01_candidate_variants/REVIEW/*.vcf.gz | xargs -n 1 -P 4 bcftools index
echo "Extraction complete !!"
