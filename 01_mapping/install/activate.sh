#!/bin/bash

# README:
#   To activate, run (if using bash)
#     source /projects/seqafrica/people/zlc187/mapping/install/activate.sh
#   The `return` statements ensures that `make` aborts if any of these commands fail

module load python/3.9.9 || return

module use --prepend /maps/projects/seqafrica/apps/modules/modulefiles/ || return

# Used for adapter identification only
# module load adapterremoval/3.0.0-alpha1 || return

# Used by mapping pipeline
module load adapterremoval/2.3.2 || return
module load bwa/0.7.17 || return
module load bwa-mem2/2.2.1 || return
module load samtools/1.11 || return

# Used for ancient DNA with mapDamage
module load gcc/13.2.0 || return
module load openjdk/20.0.0 || return
module load R/4.5.0 || return

# Used for post-filtering QC
module load winsfs/0.7.0-ff3104f || return

# Python environment for scripts
module prepend-path PATH /maps/projects/rlab/people/mdn487/QCSeq/mapping/install/scripts.venv/bin || return
# Bin containing paleomix, snakemake, etc.
module prepend-path PATH /maps/projects/rlab/people/mdn487/QCSeq/mapping/install/bin || return
