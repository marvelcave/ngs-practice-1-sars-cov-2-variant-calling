**Notes for FASTQ QC and Trimming**

Dataset 
- Sample: ERR5556343, SRR13500958, ERR5743893, ERR5181310 (All downloaded using SRA tools)
- Name: Severe acute respiratory syndrome coronavirus 2 (SARS-CoV-2)
- Data type: PCR amplicon sequencing (SARS-CoV-2)
- Source: Public NCBI/SRA dataset
- Read type: Paired-end reads

# FastQC and MultiQC #

The quality assesment was done using FastQC dan MultiQC tools. The purpose of quality assesment was to check quality of raw FASTQ file that will be processing. 
FastQC tools was used for quality assesment of 1 file FASTQ, whereas MultiQC was used to combine all of FastQC results into 1 summary FastQC file. After doing 
FastQC and MultiQC, the result was showed in 10 parametres:

 - Basic Statistics
 - Per base sequence quality
 - Per sequence quality scores
 - Per base sequence content
 - Per sequence GC content
 - Per base N content
 - Sequence Length Distribution
 - Sequence Duplication Levels
 - Overrepresented sequences
 - Adapter Content

There are several field that has [WARNING] and [FAIL] sign in FastQC results. for the PCR amplicon, it considered expected to be shown in sequencing result. 
It because the PCR amplicon sequencing has a smaller range of sequence than Whole-Genome Sequencing, so it will give some error in statistic point of view 
(because the FastQC report gives insight in statistics, not in biological interpretation). However, the overall sequence quality was still considered 
acceptable, but it needs to be cleaned through trimming to ensure that there are no low-quality reads, adapters, or artifact in reads 

# Triming #

Trimming was performed on the FASTQ files. Trimming was done for trimming the adapter, bad quality reads, too-short reads, so that the alignment results
become more accurate. the FASTP tool was used for triming the FASTQ files. Several qualification to filter reads in FASTQ files were:
   - The quality phred/threshold is set to Q30
   - The minimum length of reads is 30 bp
   - The N base is zero in reads
   - The adapter detection for paired-end was activated (because the data is establishes in paired-end sequencing method)

FastQC was performed both before and after trimming to confirm removal of adapters and low-quality bases. All the results showed that less significant 
amount of reads were removed.

