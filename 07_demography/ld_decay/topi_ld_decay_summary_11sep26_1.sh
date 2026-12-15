# Fri Sep 11 09:14:03 CEST 2026
# make ld decay curves topi 3 popns, at diff n n6,n8,n10
# calculate ld decay per chrom, chr1, 0.1 thinning
ls -lhtr ${indir}/Topi/goatBased/ForLDcurve
#-----------------------------------------------------------------------------------------------------------------------
# 0) add snp ids - already have snp ids
(base) [xcj768@scarbpop04fl ~]$ head ${indir}/Topi/goatBased/ForLDcurve/ForLD_TanzaniaUgalla_n6_thin10p.bim
1	1_6106_G_A	0	6106	G	A
1	1_8905_C_T	0	8905	T	C
1	1_9246_C_T	0	9246	T	C
#-----------------------------------------------------------------------------------------------------------------------
# 1) make soft links to input data in format expected by my script -
#https://github.com/h-pawar/arctic_wolf/blob/main/4_popstructure/ld_decay/lddecay_20apr26.R
#plinkFile = paste0("input/subset/plink/thinned/",in_pref,"_chr",chrom_num,"_n",nsamp)

mkdir -p ${mydir}/topi_ld_decay/output/chr1_0.1
mkdir -p ${mydir}/topi_ld_decay/input/subset/plink/thinned/

# make soft links
for n in 6 8 10;
do
for ID in ForLD_Botswana ForLD_Kenya ForLD_TanzaniaUgalla;
do
ln -s ${indir}/Topi/goatBased/ForLDcurve/${ID}_n${n}_thin10p.bim ${ID}_chr1_n${n}.bim
ln -s ${indir}/Topi/goatBased/ForLDcurve/${ID}_n${n}_thin10p.fam ${ID}_chr1_n${n}.fam
ln -s ${indir}/Topi/goatBased/ForLDcurve/${ID}_n${n}_thin10p.bed ${ID}_chr1_n${n}.bed
ln -s ${indir}/Topi/goatBased/ForLDcurve/${ID}_n${n}_thin10p.log ${ID}_chr1_n${n}.log
ln -s ${indir}/Topi/goatBased/ForLDcurve/${ID}_n${n}_thin10p.nosex ${ID}_chr1_n${n}.nosex
done
done

rm ForLD_Botswana_chr1_n6*
# botswana n6 is called diff -  ${indir}/Topi/goatBased/ForLDcurve/ForLD_BotswanaChobe_n6_thin10p.bed

for n in 6;
do
for ID in ForLD_Botswana;
do
ln -s ${indir}/Topi/goatBased/ForLDcurve/${ID}Chobe_n${n}_thin10p.bim ${ID}_chr1_n${n}.bim
ln -s ${indir}/Topi/goatBased/ForLDcurve/${ID}Chobe_n${n}_thin10p.fam ${ID}_chr1_n${n}.fam
ln -s ${indir}/Topi/goatBased/ForLDcurve/${ID}Chobe_n${n}_thin10p.bed ${ID}_chr1_n${n}.bed
ln -s ${indir}/Topi/goatBased/ForLDcurve/${ID}Chobe_n${n}_thin10p.log ${ID}_chr1_n${n}.log
ln -s ${indir}/Topi/goatBased/ForLDcurve/${ID}Chobe_n${n}_thin10p.nosex ${ID}_chr1_n${n}.nosex
done
done
#-----------------------------------------------------------------------------------------------------------------------
# 2) copy scripts - then send to run for 1 pop first, then for rest & for all ns, then plot
cd ${mydir}/topi_ld_decay/
module load R/4.2.2 R-packages
scp -r ${mydir}/arctic_wolf/ld_decay/lddecay_20apr26.R .
scp -r ${mydir}/arctic_wolf/ld_decay/plot_lddecay_23apr26.R .
scp -r ${mydir}/arctic_wolf/ld_decay/LDdecay .
#-----------------------------------------------------------------------------------------------------------------------

(base) [xcj768@scarbpop04fl topi_ld_decay]$ head  input/subset/plink/thinned/ForLD_Botswana_chr1_n6.fam
DlunBCh_2230 DlunBCh_2230 0 0 0 -9
DlunBCh_2231 DlunBCh_2231 0 0 0 -9
DlunBCh_2232 DlunBCh_2232 0 0 0 -9

# add pop info to the fam files **
(base) [xcj768@scarbpop04fl topi_ld_decay]$ head ${mydir}/arctic_wolf/ld_decay/input/subset/plink/thinned/alberta_infosc0.8_maf0.01_chr38_n5.fam
SRR12075094 Alberta 0 0 0 -9
SRR12075093 Alberta 0 0 0 -9
SRR12075090 Alberta 0 0 0 -9

# update the fam files with pop info
cd input/subset/plink/thinned/
mkdir -p original_fam
#-----------------------------------------------------------------------------------------------------------------------
# 3) update fam files with pop id (all ids in plink file belong to same pop here)
for ID in Kenya TanzaniaUgalla Botswana;
do
Rscript --vanilla update_famfile_allsamepop.R "ForLD_"$ID"_chr1_n10" $ID
Rscript --vanilla update_famfile_allsamepop.R "ForLD_"$ID"_chr1_n8" $ID
Rscript --vanilla update_famfile_allsamepop.R "ForLD_"$ID"_chr1_n6" $ID
done

# mv orig files
cd input/subset/plink/thinned/
for ID in ForLD_Botswana_chr1_n10.fam ForLD_Kenya_chr1_n10.fam ForLD_TanzaniaUgalla_chr1_n10.fam ForLD_Kenya_chr1_n6.fam ForLD_TanzaniaUgalla_chr1_n6.fam ForLD_Botswana_chr1_n8.fam ForLD_Kenya_chr1_n8.fam ForLD_TanzaniaUgalla_chr1_n8.fam;
do
mv $ID original_fam
done

for ID in ForLD_Botswana_chr1_n10 ForLD_Kenya_chr1_n10 ForLD_TanzaniaUgalla_chr1_n10 ForLD_Kenya_chr1_n6 ForLD_TanzaniaUgalla_chr1_n6 ForLD_Botswana_chr1_n8 ForLD_Kenya_chr1_n8 ForLD_TanzaniaUgalla_chr1_n8;
do
mv $ID.new.fam $ID.fam
done
#-----------------------------------------------------------------------------------------------------------------------
# 4) calc ld curves per scenario
module load R/4.2.2 R-packages
cd ${mydir}/topi_ld_decay
# test
n=6
inpref="ForLD_Botswana"
Rscript --vanilla lddecay_20apr26.R 1 $n $inpref 0.1
## added n to the output naming

for n in 6 8 10;
do
for inpref in ForLD_Kenya ForLD_TanzaniaUgalla;
do
Rscript --vanilla lddecay_20apr26.R 1 $n $inpref 0.1
done
done

for n in 8 10;
do
for inpref in ForLD_Botswana;
do
Rscript --vanilla lddecay_20apr26.R 1 $n $inpref 0.1
done
done

#-----------------------------------------------------------------------------------------------------------------------
# colour codes for pops
for inpref in Botswana Kenya TanzaniaUgalla;
do
grep $inpref ${indir}/Topi/goatBased/topi68inds.poplist | head -n 1
done
Botswana        DlunBCh_2230    "#E41A1C"
Kenya   DlunKMM__771    "#4DAF4A"
TanzaniaUgalla  DlunTUE_3539    "#984EA3"


# 5) make plots
for n in 6 8 10;
do
echo $n
Rscript --vanilla plot_topi_ld_decay_11sep26.R 1 0.1 $n
done
#-----------------------------------------------------------------------------------------------------------------------
