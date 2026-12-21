module load bedtools

globe=/maps/projects/seqafrica/people/mdn487/Topi/goatBased/Goat.siteQC.good.mappable.goodDepth.noExcessHet.bed

while read LINE
do
    file=$(basename $LINE)
    sample=${file%_OHE05_chrRenamed.hom}
    echo $sample
    cat $LINE | tail -n+2 | sed 's/[[:blank:]]\+/\t/g'|  cut -f4,7,8 | awk '{print $1"\t"$2-1"\t"$3}' > ${sample}.ROH.BED
    bedtools subtract -a $globe -b ${sample}.ROH.BED > ${sample}.exclud.ROH.bed
done < ROH.chrRenamed.hom 
