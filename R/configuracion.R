# Configuración del proyecto

# Librerías necesarias en el proyecto. INCLUIR LAS QUE NECESITÉIS QUE NO ESTÉN YA
library(tidyverse)   
library(caret)       
library(corrplot)
library(cluster)
library(glmnet)
library(rpart)
library(rpart.plot)
library(factoextra)
library(arules)
library(pROC)
library(knitr)

set.seed(2026)

dir.create("data/generados", showWarnings = FALSE, recursive = TRUE)
dir.create("resultados", showWarnings = FALSE)

# Numero con 3 decimales y coma en vez de punto
fmt <- function(x, d = 3) format(round(x, d), nsmall = d, decimal.mark = ",", big.mark = ".")

# Mostrar porcentajes con un decimal y el símbolo de porcentaje
pct <- function(x, d = 1) paste0(fmt(100 * x, d), " %")
