#!/bin/bash

evalAdmix=/maps/projects/bos/apps/evalAdmix/evalAdmix 
prefix=$1
K=$2
seed=$3

$evalAdmix -plink ${prefix%} -fname ${prefix%}.${K%}.P_${seed%} -qname ${prefix%}.${K%}.Q_${seed%} -o ${prefix%}_evalAdmixOutK${K%}seed${seed%}.corres &> evalAdmixOutK${K%}seed${seed%}.log &
