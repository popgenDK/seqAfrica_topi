import yaml
import sys
import os

#import pandas


dic = {
    "HET_DIR": "/maps/projects/bos/apps/psmc/psmc",
    "BCFTOOLS": "/opt/software/bcftools/1.21/bin/bcftools",
    "VCFUTILS": "/opt/software/bcftools/1.21/bin/vcfutils.pl",
    "ALLELE_SUPPORT": 2,
    "MIN_MQ": 25,
    "MIN_BQ": 30,

    "OUTDIR": "results",
    "REF": "",
    "GOODBED": "",
    
    "SAMPLES":{},
    "DEPTHS":{},
}

# infofile needs to be three column 1. sample id 2. path to bam file 3. avg sample depth
infofile=sys.argv[1]

mindep=6
if len(sys.argv) > 2:
    mindep = int(sys.argv[2])

with open(infofile,'r') as fh:
    for line in fh:
        s = line.rstrip().split()[0]
        bam = line.rstrip().split()[1]
        d = float(line.rstrip().split()[2])
        min_depth = max(mindep, d//3)
        max_depth = int(2*d)
        dic["SAMPLES"][s] = bam
        dic["DEPTHS"][s]= [min_depth, max_depth]

with open("config_psmc.yaml", 'w') as fh:
    fh.write(yaml.safe_dump(dic, default_flow_style=False, sort_keys=False))
