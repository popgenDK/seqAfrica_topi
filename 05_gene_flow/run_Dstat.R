library(admixtools)
prefix<-"Goat_Topi_goodSites_Indv.Goat"
jimela<-c("Kenya","TanzaniaUgalla","TanzaniaKigosi","Uganda")
tiang<-c("EthiopiaSW", "EthiopiaW")
topi<-"KenyaCoast"
zambia<-"Zambia"
north<-c(tiang,topi)

p1=topi # or jimela 
p2=tiang # or jimela, or north
p3=jimela # or tiang or zambia
p4='Goat'

rrs <- qpdstat(prefix, pop1 = p1, pop2 = p2, pop3 = p3, pop4 = p4, f4mode=FALSE, blgsize = 5e6, unique_only = TRUE)
