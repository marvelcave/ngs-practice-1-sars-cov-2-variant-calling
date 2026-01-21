**Notes for Alignment**

The alignment of trimmed FASTQ files was performed into the reference genome in FASTA format. The alignment process was done using tools BWA dan samtools.
There are several steps in the alignment process. 

First, BWA tool was used to build an index for the reference genome. This index is important because during aligment, the tool matches the sequence 
read to the reference genome. The index helps make the alignment faster and more efficient. 

Second, BWA tool with option 'mem' was used to align the trimmed FASTQ reads to the indexed reference genome, the output of this step is SAM file. The SAM file 
is text-based file, so it requires more memory and processing time. 

Next, the SAM file was converted into the BAM file using SAMtools 'view' option. The BAM files are binary form, the compressed version of SAM file, so 
they use less storage spaces and faster to process. After convertion, the BAM file was sorted using SAMTools again with 'sort' option. Sorting is 
important for next analysis steps. Then the sorted BAM file was indexed using SAMTools 'index' option. Indexing makes it easier and faster for the 
computer to access the data during downstream analysis. 

After that, the SAMtools 'flagstat' option was used to summarize mapping read quality and SAMtools 'depth' option to see the coverage of mapping reads per 
position.

**Notes for Variant-calling**

Variant-calling was performed using samtools mpileup and iVar. Before the variant-calling process, i have to make sure that the primer used for amplicon 
sequencing was removed, because the primer can make the interpretation bias in reads and will affect the accuracy of variant-calling. the primer was removed
using iVar trim, with ARTIC V3 as primer-bed.

After the primer removed, the variant-calling was performed using samtools mpileup and iVar variant. iVar tools cannot do the variant-calling alone, but can 
detect any variants that was called by samtools mpileup. The file outputs contains all variants was saved in Tab-Separated Values (.tsv) file format for
downstream inspection.