# update plink fam file to carry region info (all samples in file from same popn)
#-----------------------------------------------------------------------------------------------------------------------
args = commandArgs(trailingOnly=TRUE)
inp = args[1]
Region = args[2]
#-----------------------------------------------------------------------------------------------------------------------
#inp<-'ForLD_Botswana_chr1_n6'
#Region<-"Botswana"
kept_samples<-read.table(paste('input/subset/plink/thinned/',inp,'.fam',sep=''), header = F, sep=' ')
new_fam <- cbind(kept_samples[,1], Region, kept_samples[,c(3:ncol(kept_samples))])
#-----------------------------------------------------------------------------------------------------------------------
write.table(new_fam, 
  file=paste("input/subset/plink/thinned/",inp,".new.fam", sep=""), 
    quote = FALSE, sep = " ",row.names = FALSE,col.names = FALSE)
#-----------------------------------------------------------------------------------------------------------------------
