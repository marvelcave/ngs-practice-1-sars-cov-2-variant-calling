#!/usr/bin/env bash

set -e

# this bash script is for amplicon and paired-end sequencing
# before running this script, make sure that your reference genome (in the form of fasta) file was indexed (using 01_refgen_indexing.sh)
# and your fastq file was trimmed and cleaned from adapter, noise, artifact, etc

env1=alignment 		# the environment where the alignment tools was installed
env2=vc			# the environment where the variant-calling tools was installed
refgen=$1	  	# the indexed reference genome location path in the first argument
readdir=$2		# the location of trimmed fastq sample in the second argument
primerbed=$3		# the primer bed using in this sample
samplename=$4	    	# the .txt file location path contains the name of samples in the third argument

# while loop to iterate each name of trimmed FASTQ file in file named sample.txt
while IFS= read sample
do
	name=${sample}
    	r1="$readdir""$sample"_1.trimmed.fastq.gz     # read1 location path
	r2="$readdir""$sample"_2.trimmed.fastq.gz     # read2 location path

	echo "Name: $name"
	echo "R1: $(basename $r1)"
	echo "R2: $(basename $r2)"
	
	echo "=========================="
	echo "alignment processing......"
	echo "=========================="

	# alignment of fix sampel of fastq (with or without trimming) into reference genome (final output: .sorted.bam)
	mamba run -n $env1 bwa mem "$refgen" "$r1" "$r2" | mamba run -n $env1 samtools view -@ $(nproc) -b \
	| mamba run -n $env1 samtools sort -@ $(nproc) -o $name.sorted.bam

	# indexing the sorted .bam file
	mamba run -n $env1 samtools index $name.sorted.bam

	# basic statistic of sorted bam
	mamba run -n $env1 samtools flagstat $name.sorted.bam > $name-flagstat.txt

	# coverage of sorted bam
	mamba run -n $env1 samtools depth $name.sorted.bam > $name-coverage.txt

	echo "================================"
	echo "variant-calling processing......"
	echo "================================"

	trimname=$name.trimmed

	# trimming the primer from read using ivar trim
	mamba run -n $env2 ivar trim -i ${name}.sorted.bam -b ${primerbed} -p $trimname -m 30

	# sort the primer trimmed reads using samtools
	mamba run -n $env2 samtools sort -@ $(nproc) $trimname.bam > $trimname.sorted.bam

	# variant-calling using samtools mpileup and ivar variants
	mamba run -n $env2 samtools mpileup -aa -A -d 0 -B -Q 0 \
	--reference $refgen $trimname.sorted.bam | mamba run -n $env2 ivar variants -p $name -q 20 -t 0.03 -m 10

done < ${samplename}                                # the .txt file location path contains the name of samples

echo "the process is done!!!"