# following -https://htmlpreview.github.io/?https://github.com/aalbrechtsen/LDdecay/blob/master/LDdecay-exported.html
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
#-----------------------------------------------------------------------------------------------------------------------
args = commandArgs(trailingOnly=TRUE)
chrom_num = args[1]
nsamp = args[2]
in_pref = args[3]
thin = args[4]
#-----------------------------------------------------------------------------------------------------------------------

plink <-
function(plinkFile){
    pl <- snpStats::read.plink(plinkFile)   # Read PLINK .bed/.bim/.fam

    ind <- pl$fam[,1]                      # Individual IDs
    snp <- pl$map[,2]                      # SNP IDs

    # Convert genotype object to numeric matrix (0,1,2)
    geno <- as.integer(as.integer(pl$genotypes)-1)
    dim(geno) <- c(length(ind), length(snp))

    # Replace missing values (-1) with NA
    geno[geno == -1] <- NA

    # Assign row/column names
    rownames(geno) <- ind
    colnames(geno) <- colnames(pl)

    # Read BIM and FAM files explicitly
    bim <- read.table(paste0(plinkFile,".bim"), as.is=TRUE, header=FALSE)
    fam <- read.table(paste0(plinkFile,".fam"), as.is=TRUE, header=FALSE)

    # Return everything as a list
    list(geno=geno, bim=bim, fam=fam, pl=pl)
}

# bin LD decay statistics
makeBin <- function(x, max=1, n=100) {

    res <- x$r2   # r² results from LDdecay

    # Create sequence of distance bins
    seq <- seq(0, max, by=max/n)

    # Assign each SNP pair to a bin based on distance
    bin <- cut(as.numeric(res[,3]) - as.numeric(res[,2]), seq)

    # Compute mean r² per bin
    r2bin <- tapply(as.numeric(res[,1]), bin, mean, na.rm=TRUE)

    # Return binned values and bin boundaries
    list(r2bin=r2bin, seq=seq[-1])
}


#-----------------------------------------------------------------------------------------------------------------------
run_ld_decay<-function(inp, pref){

pop1geno <- pl$geno[popInfo==unique(popInfo)[inp],]
ld.pop <- LDdecay(pop1geno,pos=pl$bim[,4]/1e6,chr=pl$bim[,1],maf=0.05,mis=0.01,depth=18000)
ylabr2 <- expression(paste("mean r"^"2"))

# pairwise distances between SNPs
dist <- as.numeric(ld.pop$r2[,"pos2"]) - as.numeric(ld.pop$r2[,"pos1"])

# for each SNP get maximum distance observed
maxDist <- tapply(dist, ld.pop$r2[,"pos1"], max)

# max plotting distance
target <- 22

pop <- unique(popInfo)[inp]

bitmap(file = paste0("output/",pref,"/",pop,"_",nsamp,".curve1.png"), h=5, w=5, res=300)
plot(ld.pop$SNPr2,type="l",lwd=3,col="darkred",ylab=ylabr2 ,xlab="distance (Number of SNPs)")
dev.off()


# histogram of LD distances
bitmap(file = paste0("output/",pref,"/",pop,"_",nsamp,".density.png"), h=5, w=5, res=300)
hist(ifelse(maxDist > target, target, maxDist))
dev.off()

assign(paste0(pop, ".Bin"), makeBin(ld.pop, max=22, n=2000))

paste0(pop, ".Bin") %>%
    save(list=., file=paste0("output/",pref,"/",pop,"_",nsamp,".result.RData"))

}

#-----------------------------------------------------------------------------------------------------------------------
# done
#-----------------------------------------------------------------------------------------------------------------------
plinkFile = paste0("input/subset/plink/thinned/",in_pref,"_chr",chrom_num,"_n",nsamp)
pl <- plink(plinkFile)
popInfo <- pl$fam[,2]
table(popInfo)
#popInfo
#     Alaska BanksIsland   Ellesmere SouthBaffin 
#          5           5           5           5 

outdir=paste0("chr",chrom_num,"_",thin)

lapply(1:length(table(popInfo)), run_ld_decay, pref=outdir)

#-----------------------------------------------------------------------------------------------------------------------

