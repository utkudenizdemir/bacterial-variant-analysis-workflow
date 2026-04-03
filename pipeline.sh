#!/bin/bash

set -e

REF="data/reference/reference.fasta"
READ1="data/reads/sample_R1.fastq.gz"
READ2="data/reads/sample_R2.fastq.gz"

QC_DIR="results/qc"
ALIGN_DIR="results/alignment"
VARIANT_DIR="results/variants"

echo "Starting bacterial variant analysis workflow..."

echo "Step 1: Running FastQC..."
fastqc "$READ1" "$READ2" -o "$QC_DIR"

echo "Step 2: Indexing reference genome..."
bwa index "$REF"
samtools faidx "$REF"

echo "Step 3: Aligning reads to reference..."
bwa mem "$REF" "$READ1" "$READ2" > "$ALIGN_DIR/aligned.sam"

echo "Step 4: Converting SAM to BAM..."
samtools view -Sb "$ALIGN_DIR/aligned.sam" > "$ALIGN_DIR/aligned.bam"

echo "Step 5: Sorting BAM..."
samtools sort "$ALIGN_DIR/aligned.bam" -o "$ALIGN_DIR/aligned_sorted.bam"

echo "Step 6: Indexing sorted BAM..."
samtools index "$ALIGN_DIR/aligned_sorted.bam"

echo "Step 7: Generating alignment statistics..."
samtools flagstat "$ALIGN_DIR/aligned_sorted.bam" > "$ALIGN_DIR/flagstat.txt"

echo "Step 8: Calling variants..."
bcftools mpileup -Ou -f "$REF" "$ALIGN_DIR/aligned_sorted.bam" | \
bcftools call -mv -Ov -o "$VARIANT_DIR/variants.vcf"

echo "Step 9: Summarising variants..."
python3 scripts/summarize_variants.py > "$VARIANT_DIR/variant_summary.txt"

echo "Pipeline completed successfully."