#!/usr/bin/env bash

# set variable
refgen=$1
env1=alignment

# indexing reference genome using BWA (for alignment)
mamba run -n $env1 bwa index $refgen 

# indexing reference genome using samtools (for variant calling)
mamba run -n $env1 samtools faidx $refgen