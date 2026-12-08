## CONVEX Workflow

**CON**sensus **V**ariant calling for **EX**ome sequencing (CONVEX) is aimed at calling ClinVar-validated germline and somatic disease-specific variants by using the concept of consensus calling, generated from different variant callers. 

Consensus calling is achieved by intersecting the allele-aware alterations common between the variant callers. In CONVEX, we use
1. **freebayes**, a Bayesian haplotype-based variant detector (https://github.com/freebayes/freebayes)
2. **Bcftools**, a largely VCF manipulation tool, also used to call variants (https://samtools.github.io/bcftools)
3. **Vt**, a toolset for short variant discovery (https://genome.sph.umich.edu/wiki/Vt), and
4. **Varscan2**, a platform-independent variant caller built for identifying variants from whole-genome, whole-exome, and targeted sequencing (https://varscan.sourceforge.net).

The image below depicts a consensus calling strategy (for details, follow the deployment level instructions and scripts)

![Consensus variant identification by CONVEX](https://private-user-images.githubusercontent.com/99062865/244950145-157b0fee-ac11-48c9-b6ac-f35d17c9f25a.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3OTY3MTI4NzAsIm5iZiI6MTc5NjcxMjU3MCwicGF0aCI6Ii85OTA2Mjg2NS8yNDQ5NTAxNDUtMTU3YjBmZWUtYWMxMS00OGM5LWI2YWMtZjM1ZDE3YzlmMjVhLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNjEyMDglMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjYxMjA4VDA2NDkzMFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWE4MWM1NjE5NDkzNDhjZDgxMzA3NGFhYzJlODE2ODdiNGQ3Y2ZiNmM1ODkzNDAwOWZiZDY0YjE2MTBiOGQzMjAmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JnJlc3BvbnNlLWNvbnRlbnQtdHlwZT1pbWFnZSUyRnBuZyJ9.Rl3hYUkoWd1FxUttZxhRDEDXA3HD7GCwIYEub-NJ0y0)
