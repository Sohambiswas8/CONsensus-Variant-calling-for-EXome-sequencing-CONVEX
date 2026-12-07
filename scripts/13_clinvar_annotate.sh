#!/bin/bash

# rename chromosome map file
echo "Creating map file"
REF="reference/hg38.fa"
awk '
$1 ~ /^chr([0-9]+|X|Y|M)$/ {
    print substr($1,4), $1
}' "${REF}.fai" > LPS-somatic-analysis/02_annotation/resource/clinvar_to_chr.map

# rename chromosome
echo "Changing CHR names"
bcftools annotate \
    --rename-chrs LPS-somatic-analysis/02_annotation/resource/clinvar_to_chr.map \
    -Oz \
    -o LPS-somatic-analysis/02_annotation/resource/clinvar_grch38.chr.vcf.gz \
    LPS-somatic-analysis/02_annotation/resource/clinvar_grch38.vcf.gz

bcftools index -t LPS-somatic-analysis/02_annotation/resource/clinvar_grch38.chr.vcf.gz

# annotate sample VCFs with clinvar
# echo "Annotating PCa samples with ClinVar"
for sample in LPS{1..9} LPSUK1; do

    echo "Annotating ${sample}"
    bcftools annotate \
        -a LPS-somatic-analysis/02_annotation/resource/clinvar_grch38.chr.vcf.gz \
        -c INFO/ALLELEID,INFO/CLNDN,INFO/CLNHGVS,INFO/CLNSIG,INFO/CLNSIGSCV,INFO/CLNVI,INFO/GENEINFO \
        -Oz \
        -o LPS-somatic-analysis/02_annotation/clinvar/${sample}.clinvar.vcf.gz \
        LPS-somatic-analysis/01_candidate_variants/NORMALIZED/${sample}.norm.vcf.gz

    bcftools index -t \
        LPS-somatic-analysis/02_annotation/clinvar/${sample}.clinvar.vcf.gz

done
echo "JOB DONE !!"
