library(car)        
library(corrplot) 
library(lmtest)    
library(olsrr)
library(psych)
library(estimatr)


# Tahap 1: EDA, data cleansing (cek format data & cek outlier)
dataku <- read.csv("E:/BUKU STATISTIKA/DATA/Dataset/Boston.csv")
str(dataku)
summary(dataku)
describe(dataku)
boxplot(dataku$crim, main = "Cek Outlier Crim", col = "skyblue")
boxplot(dataku$medv, main = "Cek Outlier Medv", col = "orange")

# Tahap 2: Tidak perlu uji normalitas dalam kasus ini

# Tahap 3: Uji multikolinieritas
data_chas0 <- dataku[dataku$chas == 0, ]
model_chas0_fix <- lm(crim ~ . - chas, data = data_chas0)
vif(model_chas0_fix)

# Tahap 4: Pemilihan variabel
seleksi_model0 <- ols_step_all_possible(model_chas0_fix)
print(seleksi_model0)

# Tahap 5: Uji heteroskedasticity
library(lmtest)
bptest(model_chas0_fix) #terjadi heteroskedastisitas kesalahan rata-rata

install.packages("estimatr") #menggunakan library estimatr robust standard error
library(estimatr)

# Tahap 6: Kesimpulan
model_fin_chas_0_robust <- lm_robust(crim ~ .,data = dataku[dataku$chas == 0, c("crim", "zn", "indus", "dis", "rad", "black", "medv")],se_type = "HC3")

summary(model_fin_chas_0_robust)