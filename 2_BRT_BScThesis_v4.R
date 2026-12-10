#  BOOSTED REGRESSION TREE
#  This script is used for Boosted Regression Tree for the B.Sc thesis
# "Habitat Suitability of Asian elephants (Elephas maximus) and its interaction 
#  with people in Parsa Wildlife Reserve and its adjoining area."

# Thesis by: Puja Sharma
# Agriculture and Forestry University
# Faculty of Forestry,Hetauda

# Co-supervised by: Hari Adhikari 
# UNIVERSITY OF HELSINKI

#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*

#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#
#*#* PACKAGES ####
#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#

### If you dont have admin right on the computer
### .libPaths("C:/PSapp/R-Packages") # Create your own directory
install.packages("beepr") 
install.packages("dismo") 
install.packages("gbm") 
install.packages("survival") 
install.packages("raster")
install.packages("rgdal")
install.packages("maptools")

library("beepr")
library("dismo")
library("gbm")
library("survival")
library("raster")
library("rgdal")
library("maptools")

sessionInfo()
#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*
#*#* SET WORKING DIRECTORY (Data) ####
#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*
setwd("C:/PS-Data/SHARMA/Habitat_Suitability_PujaSharma/PredictorVariables")

model.data <- read.csv("model.data.csv")

#### Learning rate 0.001 and tree complexity 5 
set.seed(3)  

#### Interaction between variables # learning rate 0.008 and tree complexity 7 
Parsa.tc5.lr001 <- gbm.step(data=model.data, 
                            gbm.x = 3:14, 
                            gbm.y = 2,
                            family = "bernoulli", 
                            tree.complexity = 5,
                            learning.rate = 0.001, 
                            bag.fraction = 0.5)

#*#* Save R data 
save(Parsa.tc5.lr001, file = "lr0.001tc5bf0.5.RData")

#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*
#*#* READ DATA ####
#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*
# Parsa.tc5.lr001<- get(load("lr0.001tc5bf0.5.RData"))
# Parsa.tc5.lr001[[29]]
# Parsa.tc5.lr001$cv.statistics

#mean total deviance = 1.266 
#mean residual deviance = 1.059 
#estimated cv deviance = 1.233 ; se = 0.025 
#training data correlation = 0.607 
#cv correlation =  0.213 ; se = 0.092 
#*#* TotalExplainedDeviance<-   (1.266 -1.059)/1.266
#*#*   0.1635071

#*#*#*#*#*#*#*#*#*#*#*#*#*#*#
#*#* BAR PLOT / Summary #####
#*#*#*#*#*#*#*#*#*#*#*#*#*#*#
summary(Parsa.tc5.lr001)
#                                        var    rel.inf
#Dominant.Species             Dominant.Species 27.8792785
#Altitude                             Altitude 17.9790751
#Habitat.Preference         Habitat.Preference 12.2485428
#Temperature                       Temperature 11.6787644
#Precipitation                   Precipitation  9.2927423
#Segment.type                     Segment.type  7.7567086
#Aspect                                 Aspect  6.4478077
#Slope                                   Slope  3.2654715
#Ground.cover                     Ground.cover  1.5411531
#Crown.cover.                     Crown.cover.  1.5318063
#Substrate.Condition       Substrate.Condition  0.3786497
#Land.cover.of.the.plot Land.cover.of.the.plot  0.0000000

#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#**#*#*
#*#* GBM SIMPLIFY / Number of drops #####
#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*#**#*#*
set.seed(2)
tiff("ndrop_lr0.001tc5bf0.5.tiff",width = 5, height = 4, units = 'in', compression = 'lzw', res = 300)
Parsa.simp <- gbm.simplify(Parsa.tc5.lr001, n.drops = 5)
dev.off()

Parsa.tc5.lr001$n.trees

set.seed(3) 
Parsa.tc5.lr001.simp <- gbm.step(model.data, 
                                 gbm.x = Parsa.simp$pred.list[[1]], 
                                 gbm.y = 2, 
                                 tree.complexity = 5, 
                                 learning.rate = 0.001)

#mean total deviance = 1.266 
#mean residual deviance = 1.024 
#estimated cv deviance = 1.237 ; se = 0.021 
#training data correlation = 0.715 
#cv correlation =  0.209 ; se = 0.104 
#*#* TotalExplainedDeviance<-   (1.266 - 1.024)/1.266
#*#*  0.1911532

summary(Parsa.tc5.lr001.simp)

#                                  var    rel.inf
#Dominant.Species       Dominant.Species 29.6405851
#Temperature                 Temperature 17.1003830
#Altitude                       Altitude 15.4509576
#Habitat.Preference   Habitat.Preference 11.4454693
#Precipitation             Precipitation 10.0484978
#Segment.type               Segment.type  7.8410993
#Aspect                           Aspect  4.1666001
#Slope                             Slope  2.4933083
#Ground.cover               Ground.cover  1.3255738
#Crown.cover.               Crown.cover.  0.3387136
#Substrate.Condition Substrate.Condition  0.1488121

#*#*#*#*#*#*#*#*#*#*#*#*#*#*#
#*#* Relative influence #####
#*#*#*#*#*#*#*#*#*#*#*#*#*#*#
tiff("summary_lr0.001tc5bf0.5.tiff",width = 25, height = 10, units = 'in', compression = 'lzw', res = 300)

rel.inf <- summary(Parsa.tc5.lr001.simp)$rel.inf
var     <-  summary(Parsa.tc5.lr001.simp)$var

barplot(rel.inf, horiz=F, col= "blue", 
        xlab = "Predictor variables",
        ylab = "Relative influence %",
        names.arg=var, cex.names = 1.3, cex.axis = 1.3, cex.lab=1.5)
dev.off()

#dump(ls(pattern="Parsa"), "scratch.R") 
#source("scratch.R")
#save.image("C:/brt/.RData")

tiff("GBMPLOT_lr0.001tc5bf0.5.tiff",width = 20, height = 12, units = 'in', compression = 'lzw', res = 300)
par(mai = c(0.55, 0.65, 0.15, 0.15)) #y.label=" "
gbm.plot(Parsa.tc5.lr001.simp,  smooth=TRUE, common.scale=T,show.contrib=T,write.title = F,plot.layout=c(3, 4),cex.lab = 2, cex.axis=1.6, las=1) #y.label=" ",x.label=NULL,
dev.off()

# This shows "FITTED VALUE" for fitted model function.
tiff("GBMPLOTFITS_lr0.001tc5bf0.5.tiff",width = 12, height = 9, units = 'in', compression = 'lzw', res = 300)
par(mai = c(0.55, 0.65, 0.15, 0.03)) #y.label=" "
gbm.plot.fits(Parsa.tc5.lr001.simp)
dev.off()

#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*
#*#* PAIRWISE INTERACTION ####
#*#*#*#*#*#*#*#*#*#*#*#*#*#*#*

#Parsa.tc5.lr001 <- get(load("lr0.0018tc5bf0.5With_CropLand_Plantation.RData"))
#* 1. 6 Interaction #### 
find.int <- gbm.interactions(Parsa.tc5.lr001.simp)
find.int$interactions
find.int$rank.list
#str(find.int)

#gbm.perspec(Parsa.tc5.lr001.simp, 11, 9, z.range=c(0.3,0.45), main="(a)", cex.names = 1.3,  cex.lab=1.5) #, y.range=c(0,100)
#gbm.perspec(Parsa.tc5.lr001.simp, 6, 1, z.range=c(0,180), main="(b)", cex.names = 1.3,  cex.lab=1.5) # y.range=c(0,17),
#gbm.perspec(Parsa.tc5.lr001.simp, 2, 1, z.range=c(0,180),main="(c)", cex.names = 1.3,  cex.lab=1.5) #, y.range=c(0,50)
#gbm.perspec(Parsa.tc5.lr001.simp, 3, 2, z.range=c(0,180), main="(d)", cex.names = 1.3,  cex.lab=1.5) #, y.range=c(0,100)
