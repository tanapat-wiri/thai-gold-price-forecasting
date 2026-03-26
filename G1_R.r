#library
library(fpp2)
library(urca)
library(ggplot2)
library(tseries)
library(forecast)
library(TTR)

#Prepare data
data <- read.csv("Data.csv",header = TRUE)
# แปลงข้อมูลในคอลัมน์ Total เป็นตัวเลข
data$Price <- as.numeric(gsub(",", "", data$Price))
# สร้าง time series object จากข้อมูล
data_ts <- ts(data$Price, start = c(2557), frequency = 12)
data_ts
autoplot(data_ts)+xlab("Year")+ylab("Price")+ggtitle("ราคาทองคำต่อน้ำหนัก 1 บาทของประเทศไทย ตั้งแต่เดือนมกราคม 2557 ถึง เดือนธันวาคม 2566")

#Divided data
train<-window(data_ts,start=c(2557),end=c(2564,12))
train
test<-window(data_ts,start=c(2565))
test

#decomposition
#forecast
train_mean<-meanf(train,24)
autoplot(train_mean)

#check residual
checkresiduals(train_mean)
shapiro.test(train_mean$residuals)

#plot
autoplot(train_mean,lag=24)
autoplot(data_ts,series = "ราคาทองคำแท่ง")+guides(colour=guide_legend(title = "พยากรณ์"))+autolayer(meanf(train,h=24),PI=F,series = "Mean")+ggtitle("พยากรณ์ราคาทองคำแท่งต่อน้ำหนัก 1 บาทของประเทศไทยรายปี ตั้งแต่ปี 2557-2566")+ylab("Price")+xlab("year")
#Accuracy
accuracy(train_mean,lag=24,test)

#Simple moving average
#forecast
sma<-SMA(train,n=3)[length(train)]
sma
sma1<-SMA(train,n=3)
sma1

#check residual
n<-length(train)
k<-3
ma3fit<-vector()
ma3fit[(1+k):n]<-SMA(train, n=3)[k:(n-1)]
etsma3<-train[(k+1):n]-ma3fit[(k+1):n]
Box.test(etsma3, lag = 10, type = "Lj")
shapiro.test(etsma3)
#plot
autoplot(data_ts,series = "ราคาทองคำแท")+autolayer(ts(rep(sma,3),start=c(2565)),series = "SMA(3)")+ggtitle("พยากรณ์ราคาทองคำแท่งต่อน้ำหนัก 1 บาทของประเทศไทยรายปี ตั้งแต่ปี 2557-25661")+ylab("Price")
autoplot(data_ts,series = "ราคาทองคำแท")+autolayer(ts(rep(sma,3),start=c(2565)),series = "SMA(3)")+ggtitle("พยากรณ์ราคาทองคำแท่งต่อน้ำหนัก 1 บาทของประเทศไทยรายปี ตั้งแต่ปี 2557-25661")+ylab("Price")+xlab("year")+autolayer(meanf(train,h=24),PI=F,series = "Mean")
#Accuracy
accuracy(rep(sma,24),test)

