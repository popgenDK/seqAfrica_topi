#-----------------------------------------------------------------------------------------------------------------------
#module load R/4.2.2 R-packages
library(dplyr)
library(devtools)
#install_github("aalbrechtsen/relate", lib="~/R/x86_64-pc-linux-gnu-library/4.2.2") # done
.libPaths(c("~/R/x86_64-pc-linux-gnu-library/4.2.2", .libPaths()))
library(Relate)
#if (!require("BiocManager", quietly = TRUE))
#    install.packages("BiocManager")
#BiocManager::install("snpStats")
library(snpStats)
# load custom LD decay function
source("LDdecay/LDdecay.R")
#-----------------------------------------------------------------------------------------------------------------------
args = commandArgs(trailingOnly=TRUE)
chrom_num = args[1]
thin = args[2]
nsamp=args[3]
pref = paste0("chr",chrom_num,"_",thin)

#pref='chr1_0.1'
#nsamp=6
load(paste0("output/",pref,"/Botswana_",nsamp,".result.RData"), verbose=TRUE)
load(paste0("output/",pref,"/Kenya_",nsamp,".result.RData"), verbose=TRUE)
load(paste0("output/",pref,"/TanzaniaUgalla_",nsamp,".result.RData"), verbose=TRUE)

ylabr2 <- expression(paste("mean r"^"2"))

# will need to check the xlims, ylims needed
pdf(paste0("output/",pref,"/",pref,"_allpops_n",nsamp,"_ldcurves_1.pdf"))
plot(Botswana.Bin$seq,Botswana.Bin$r2bin,type="l",lwd=3,col="#E41A1C",ylab=ylabr2,xlab="distance (Mb)", 
	ylim=c(0,(max(c(Botswana.Bin$r2bin, Kenya.Bin$r2bin, TanzaniaUgalla.Bin$r2bin)) + 0.1) ), 
	xlim=c(0, (max(c(Botswana.Bin$seq, Kenya.Bin$seq, TanzaniaUgalla.Bin$seq)) + 0.5) ))
lines(Kenya.Bin$seq,Kenya.Bin$r2bin,lwd=3,col="#4DAF4A")
lines(TanzaniaUgalla.Bin$seq,TanzaniaUgalla.Bin$r2bin,lwd=3,col="#984EA3")
legend("topright",fill=c("#E41A1C","#4DAF4A","#984EA3"),c("Botswana","Kenya","TanzaniaUgalla"))
dev.off()
#-----------------------------------------------------------------------------------------------------------------------
#Botswana        DlunBCh_2230    "#E41A1C"
#Kenya   DlunKMM__771    "#4DAF4A"
#TanzaniaUgalla  DlunTUE_3539    "#984EA3"

