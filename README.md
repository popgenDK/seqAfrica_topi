# seqAfrica_topi

This is the repository for scripts used to analyse genomes for the topi project. There are several main analysis:

## 1. Mapping and sample QCing
The paleomix pipeline used for mapping the sequencing reads of topi.

## 2. Genotype calling
The snakemake pipeline to obtain VCF files used in downstream analyses.

## 3. Site filtering
The snakemake pipeline for obtaining site filters based on excess heterozygosity and depth.

## 4. Population structure and divergence
Scripts for analyses of population structure, i.e. PCA, ADMIXTURE, evalAdmix, IBS tree, TT, DXY, and FST

## 5. Gene flow analysis
Scripts for analyses of gene flow within the topi populations, i.e. D-statistics using R package admixtools.

## 6. Genetic diversity analysis
Snakemake pipeline and scripts to calculate genome-wide heterozygosity including and excluding ROH.

## 7. Demography
Scripts to infer demography of topi populations, i.e. PSMC, PopSizeABC, and GONe2.

## 8. Relative deleterious burden
Scripts to calculate relative deleterious burden in topi genome.
