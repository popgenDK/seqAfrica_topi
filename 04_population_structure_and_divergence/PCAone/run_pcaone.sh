#!/bin/bash

file=$1 # PLINK binary file prefix

# ancestry-aware pruning
PCAone -b $file -k 6 --ld -o ${file%}_adj
PCAone -B ${file%}_adj.residuals -f ${file%}_adj.mbim --ld-r2 0.2 --ld-bp 1000000 --out ${file%}_adj_k6
plink2 --bfile $file --make-bed --chr-set 29 --extract ${file%}_adj_k6.ld.prune.in --out ${file%}_adj_k6_r202_ldbp1e6_noLD

# Getting eigenvalues and eigenvectors for pruned plink
PCAone -b ${file%}_adj_k6_r202_ldbp1e6_noLD -o ${file%}_adj_k6_r202_ldbp1e6_noLD.pcaone
