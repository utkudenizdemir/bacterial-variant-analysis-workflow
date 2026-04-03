# bacterial-variant-analysis-workflow

A small workflow for bacterial sequencing data analysis.

This project follows a simple NGS analysis path starting from raw reads and going through:

- quality control
- reference alignment
- BAM processing
- basic variant calling

The aim of this project is not to build a large production pipeline, but to understand the logic of a standard bacterial variant analysis workflow and turn it into a clean, reproducible GitHub project.

## Workflow

Raw paired-end FASTQ files were processed through the following steps:

1. Quality control with FastQC
2. Reference genome indexing
3. Read alignment with BWA
4. SAM to BAM conversion with samtools
5. BAM sorting and indexing
6. Variant calling with bcftools

This setup was kept intentionally simple to focus on the core logic of a standard bacterial variant analysis workflow.

## Tools used

- FastQC
- BWA
- samtools
- bcftools

## Project structure

```bash
bacterial-variant-analysis-workflow/

The repository is organised to keep raw data, analysis outputs and scripts separated for reproducibility and clarity.

├── data/
│ ├── reads/ # Raw sequencing reads (not included in repo)
│ └── reference/ # Reference genome files
│
├── docs/ # Optional documentation
│
├── results/
│ ├── qc/ # FastQC output
│ ├── alignment/ # Alignment outputs and statistics
│ │ └── flagstat.txt
│ └── variants/
│ ├── variants.vcf
│ └── variant_summary.txt
│
├── scripts/
│ └── summarize_variants.py # Variant summary script
│
├── pipeline.sh # Main pipeline script
├── README.md
└── .gitignore

## Results

The pipeline completed successfully and produced a variant call set from the aligned bacterial reads.

Summary of detected variants:

- Total variants: 2354
- SNPs: 2282
- INDELs: 72

These results show that the workflow was able to process raw paired-end reads, align them to the selected reference genome and identify sequence variation in VCF format.