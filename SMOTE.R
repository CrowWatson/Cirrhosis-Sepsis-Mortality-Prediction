library(pbapply)
library(rlang)
library(tidyverse)
library(reshape2)
library(openxlsx)
library(DALEX)
library(readr)
library(gbm)
library(dplyr)
library(caret)
library(ggplot2)
library(pROC)
library(rms)
library(rmda)
library(dcurves)
library(Hmisc)
library(ResourceSelection)
library(DynNom)
library(survey)
library(caret)#RF来自这个包
library(foreign)
library(plotROC)
library(survival)
library(shapper)
library(iml)
library(e1071)
library(ROCR)
library(corrplot)
library(lattice)
library(Formula)
library(SparseM)
library(survival)
library(riskRegression)
library(pheatmap)
library(fastshap)
library(naivebayes)
library(ingredients)
library(mlr3)
library(table1)
library(tableone)
library(adabag)
library(RColorBrewer)
library(VIM)
library(mice)
library(autoReg)
library(cvms)
library(tibble)
library(plotROC)
library(pROC)
library(ggplot2)
library(cvms)
library(tibble)
library(corrplot)
library(data.table)
library(pheatmap)
#install.packages("BiocManager")
#BiocManager::install("ComplexHeatmap")
library(ComplexHeatmap)
library(RColorBrewer)
library(circlize)
library(ROSE)
library(DMwR)
library(scales)
library(catboost)
library(lightgbm)
library(plotROC)
library(pROC)
library(ggplot2)
library(kernelshap)  
library(shapviz)










#(VN图的共有变量放到下面var)  
var=c("Result",
      "BODYTEMPERATURE")

#重新读入数据保证数据为数值状态
data=read.csv("data.csv",header = T,encoding = "GBK")
colnames(data)
#只将结局变量因子化
data$Result = factor(data$Result,levels = c(0,1),labels = c('No','Yes'))

inTrain = createDataPartition(y=data[,"Result"], p=0.7, list=F)
traindata = data[inTrain,]#训练集数据
testdata = data[-inTrain,]#内部验证集数据

dev = traindata#训练集（70%）
vad = testdata#内部验证集（30%）

###########################################################################
#添加外部验证集
validdata = read.csv("valid.csv",header = T,encoding = "GBK")#mimic iii   eicu   nwicu
validdata$Result = factor(validdata$Result,levels = c(0,1),labels = c('No','Yes'))
extra = validdata#外部验证集
###########################################################################

#提取有意义变量
dev = dev[,var]

table(dev$Result)


#平衡训练集数据   平衡到1:1  #
newData = SMOTE(Result ~ ., 
                dev,
                k=7,
                perc.over = 203,
dev = newData
table(dev$Result)


