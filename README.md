Project: NGS Practice 1

Goal:
Learn basic NGS concept and learn how to do the quality control, trimming, reference-based alignment, and variant-calling on FASTQ files

**Project Overview**

This project records my first-hand-on experience doing a basic Next-Generation Sequencing (NGS) analysis workflow. This project is a technical practice 
of a basic reference-based NGS workflow for SARS-COV-2 using public data. The focus is on understanding data quality, alignment behavior, coverage 
characteristics, raw variant calling results. This project focuses on core technical proficiency and workflow execution, rather than variant annotation 
or biological interpretation. 

**Dataset**

- Sample: ERR5556343, SRR13500958, ERR5743893, ERR5181310 (All downloaded using SRA tools)
- Name: Severe acute respiratory syndrome coronavirus 2
- Data type: PCR amplicon sequencing
- Source: Public NCBI/SRA dataset
- Read type: Paired-end reads

**Workflow Summary**

1. Quality Control (QC)

   Tools:
    - FastQC
    - MultiQC
 
   Steps:
    - Performed quality assesment on raw FASTQ data
    - Evaluated base quality scores, sequence quality scores, GC content, adapter presences, and overrepresented sequences 

   Key observations:
    - Overall base quality was high (most bases > Q30)
    - No significant adapter contamination detected
    - Overrepresented sequences were observed and expected due to PCR amplicon sequencing

2. Trimming and Filtering
 
   Tools:
    - Fastp

   Trimming strategy:
    - Removed low-quality bases (Phred < 27)
    - Removed reads shorter than 30 bp
    - Keeped the zero N base reads
    - Automatically detected potential adapter sequences
 
   Result:
    - Only a small fraction of reads were removed
    - Overall data quality remained high
    - Trimming did not negatively affect the dataset

3. Alignment to Reference Genome (BWA and SAMTools)

   Tools:
    - BWA
    - SAMtools
 
   Steps:
    - Index the reference genome using 'bwa index'
    - Aligned trimmed reads to the reference using 'bwa mem'
    - Converted SAM to BAM format using 'samtools view'
    - Sorted BAM files by reference coordinate using 'samtools sort'
    - Indexed sorted BAM files for downstream analysis using 'samtools index'
 
   Output files:
    - Sorted BAM file (.sorted.bam)
    - BAM index file (.bai)

4. Aligment Quality Assesment

   Tools:
    - Samtools flagstat
    - Samtools depth
 
   Assessments:
    - Checked mapping statistics (mapped reads, properly paired reads)
    - Evaluated sequencing depth across reference genome positions
 
   Observation:
    - High proportion of mapped reads
    - Consistent coverage across target regions
    - The mean of coverage under 10x in all samples is under 1%

5. Variant-calling

   Tools:
    - Samtools mpileup
    - iVar variants

   Output files:
    - TSV file for each sample contains all variant (without filtering)

**Learning Outcome**

Through this project, I learned to:
   1. Understand the structure and limitation of FASTQ files
   2. Perform quality control using FastQC and MultiQC
   3. Apply trimming appropriately without over-filtering
   4. Perform basic read alignment using BWA
   5. Process and prepare BAM files for downstream analysis
   6. Interpret alignment statistics and sequencing depth
   7. Perform variant-calling using Samtools mpileup and iVar

**Current Limitation**

- Variant annotation and biological interpretation were not performed in this project


