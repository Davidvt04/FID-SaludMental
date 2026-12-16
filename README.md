# FID-SaludMental

**Salud mental y estilo de vida: análisis de la *Global Mental Health & Lifestyle Survey***

Proyecto de la asignatura **Fundamentos de Ingeniería de Datos (FID)**.

## Autores (Grupo 1)

- Elena de los Santos Barrera
- David Valencia Toscano
- Beatriz Vela Moscoso

## Objetivo

Estudiar qué circunstancias personales, laborales, de estilo de vida y del entorno social se relacionan con la probable presencia de un problema de salud mental. Para ello se aplica el proceso de extracción de conocimiento visto en la asignatura: exploración y preprocesado de los datos, aprendizaje supervisado y no supervisado, y evaluación de los resultados.

## Conjunto de datos

- **Nombre:** Global Mental Health & Lifestyle Survey
- **Fuente:** [Kaggle](https://www.kaggle.com/code/lalit7881/global-mental-health-lifestyle-survey-92-15/input?scriptVersionId=294778087)
- **Fichero:** `data/mental_health.csv`
- **Importante:** son datos simulados, por lo que los resultados no pueden extrapolarse a la población real.

## Estructura del repositorio

- `Grupo1_SaludMental.Rmd`: documento principal, que reúne todas las secciones del informe.
- `secciones/`: secciones del análisis, de la exploración de los datos a la discusión.
- `R/`: configuración común (paquetes, semilla) y funciones auxiliares.
- `data/`: conjunto de datos original.
- `seguimientos/`: entregas de las clases de seguimiento (R Markdown y HTML).
- `docs/`: material de la asignatura y rúbrica de evaluación.

## Requisitos

R con estos paquetes:

```r
install.packages(c("tidyverse", "caret", "corrplot", "cluster", "glmnet", "rpart", "rpart.plot",
                   "factoextra", "arules", "pROC", "knitr", "rmarkdown", "randomForest"))
```

## Cómo generar el informe

Abrir `FID-SaludMental.Rproj` en RStudio y pulsar *Knit* en `Grupo1_SaludMental.Rmd`. Las secciones no se compilan por separado. La compilación entrena todos los modelos desde cero, así que puede tardar unos 15 minutos.

Además de `Grupo1_SaludMental.html`, se crean dos carpetas:

- `data/generados/`: conjuntos de datos preprocesados.
- `resultados/`: tablas de resultados en CSV.
