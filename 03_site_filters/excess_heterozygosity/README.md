# Excess heterozygosity filter based on genotype calls

The excess heterozygosity filter is made from genotypes in plink format that will later ran with `pcangsd` to get `-inbreeding_sites` (inbreeding coefficient per site) and use that to identify sites with significant excess heterozygosity, then remove regions around these sites. It creates `good.bed` and `bad.bed`, with regions not showing excess heterozygosity and showing it, respectively. It also make some plots of how the sites looks locally and a PCA.

The genotypes are made using the `02_genotype_calling` pipeline that resulted on a `.bcf.gz` file. The `gt` pipeline were done after removing problematic samples that did not pass the first step of QC (based on the results of `make all_3_qc`). To make PLINK files from the resulting raw `.bcf.gz`, we need to limit the number of variants due to 2 reasons: (1) PLINK cannot process more than certain billions of variants we usually obtain from the raw `.bcf.gz` and (2) excess heterozygosity should be counted on biallelic sites as the method relies on Hardy-Weinberg principle that model biallelic sites. 

Thus, a bcf with the filter flag should be made first within the `gt` pipeline to have smaller biallelic `.bcf.gz`:
```
snakemake results/{ingroup}/vcf/Animal_{group}_variable_nomultiallelics_noindels.bcf.gz --configfile configs/{ingroup}.yaml -j 20
```

Then we run the resulting bcf with this following pipeline after modifying the config: 
`snakemake --snakefile excess_het.snakefile --configfile config.yaml -j 10`.

Note that the config file (`config.yaml`) should first be modified to include the correct path to the files needed where each parameters are described as follows:
- `info`: a file with the .bam filename in the first column and population assignment in the second column, and path to bamfile. Population is just for visualization, if unknown can be set to arbitrary value for all. 
- `scriptsdir`: path to directory with required scripts (no need to change this)
- `chroms`: path to file with list of chromosomes to use. This file is a `.txt` file with a single column and the chromosome to use for the analysis (eg. autosomes)
- `ref`: path to reference (eg: /projects/seqafrica/data/mapping/genomes/SusScrofa11_1.fasta)
- `outmain`: path to main output
- params:
  - `pcangsd`: `e`: list of number principal components to try for hwe filter, if don't know set to 0 and pcangsd infers it
  - `filter`: `w`: size in kb of window to remoe around "bad" site
              `minF`: F below which significantly deviating loci are removed
              `lrt`: likelihood ratio test statistic threshold to assign signficiance (e.g. lrt 24 equivales pvalue of 1e-6)
- `keepinds`: a tab-delimited file needed by PLINK to know which individuals to keep (to feed to `--keep` option on the PLINK rule in `snakemake`), where the first column is individual ID and second column is family ID. When Sample ID contains a `_`, the option `--const-id` in PLINK did not work though, so if the Sample IDs contain such character, we need to change the `--const-id` to `--double-id` to make it work (due to this [problem](https://stackoverflow.com/questions/43862482/plink-error-no-people-remaining-after-keep)).      
