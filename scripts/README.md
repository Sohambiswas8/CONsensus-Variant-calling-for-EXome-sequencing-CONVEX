# About the scripts used by CONVEX

## **1. Quality check of raw FASTQ reads (01_raw_qc.sh)**
The first script `01_raw_qc.sh` is used to check the data integrity and read quality (e.g., Phred scores, adapter content, duplication level, poly-G/A tails, etc.) of raw fastq reads.

## **2. Trimming and quality of trimmed reads (02_read_trimming.sh & 03_read_trimmed_qc.sh)**
This step is optional. The scripts `02_read_trimming.sh` and `03_read_trimmed_qc.sh` find adapter content and remove it, and then check the quality of the trimmed reads, respectively. 
