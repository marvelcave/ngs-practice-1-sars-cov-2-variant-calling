#!/usr/bin/env bash

env1=ngs-core
inputdir_fastq=$1          # the directory location of fastq files
outputdir_trimmed=$2   	   # an output directory for trimmed fastq results
samplename=$3              # the file .txt contains the name of samples

# trimming and cleaning the reads using fastp
while read trim
do

    name="${trim}"
    r1="${inputdir_fastq}""${name}"_1.fastq.gz           # read1 location path
    r2="${inputdir_fastq}""${name}"_2.fastq.gz           # read2 location path

    name_r1_output="${name}"_1.trimmed.fastq.gz
    name_r2_output="${name}"_2.trimmed.fastq.gz

    echo "Name: "$name""

    mamba run -n "${env1}" fastp -i "${r1}" -o "${outputdir_trimmed}""${name_r1_output}" \
    -I "${r2}" -O "${outputdir_trimmed}""${name_r2_output}" \
    --detect_adapter_for_pe \
    --qualified_quality_phred 27 \
    --n_base_limit 0 \
    --length_required 30 \
    --json "${outputdir_trimmed}""${name}"_fastp.json \
    --html "${outputdir_trimmed}""${name}"_fastp.html

done < "${samplename}"
