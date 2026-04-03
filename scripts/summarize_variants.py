#!/usr/bin/env python3

vcf_file = "results/variants/variants.vcf"

total = 0
snps = 0
indels = 0

with open(vcf_file, "r") as f:
    for line in f:
        if line.startswith("#"):
            continue

        total += 1
        columns = line.strip().split("\t")
        ref = columns[3]
        alt = columns[4]

        if len(ref) == 1 and len(alt) == 1:
            snps += 1
        else:
            indels += 1

print("Variant Summary")
print("-------------------")
print(f"Total variants: {total}")
print(f"SNPs: {snps}")
print(f"INDELs: {indels}")