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
- `Grupo1_SaludMental.html`: informe ya generado.
- `secciones/`: secciones del análisis, de la exploración de los datos a la discusión.
- `R/`: configuración común (paquetes, semilla) y funciones auxiliares.
- `data/`: conjunto de datos original y, en `data/generados/`, los datos ya preprocesados.
- `resultados/`: tablas de resultados del informe en CSV.
- `presentacion/`: diapositivas de la defensa (PDF y PowerPoint).
- `seguimientos/`: entregas de las clases de seguimiento (R Markdown y HTML).
- `docs/`: material de la asignatura y rúbrica de evaluación.

## Requisitos

R y RStudio, con estos paquetes:

```r
install.packages(c("tidyverse", "caret", "corrplot", "cluster", "glmnet", "rpart", "rpart.plot",
                   "factoextra", "arules", "pROC", "knitr", "rmarkdown", "randomForest"))
```

El informe se ha generado con R 4.6.1 y estas versiones: tidyverse 2.0.0, caret 7.0.1, corrplot 0.95, cluster 2.1.8.2, glmnet 5.2, rpart 4.1.27, rpart.plot 3.1.5, factoextra 2.2.0, arules 1.7.15, pROC 1.19.1, knitr 1.52, rmarkdown 2.32, randomForest 4.7.1.2. Con otras versiones, algunas cifras podrían variar ligeramente.

## Cómo generar el informe

1. Descargar el proyecto completo. `Grupo1_SaludMental.Rmd` no funciona por separado, porque necesita las carpetas `secciones/`, `R/` y `data/`.
2. Instalar los paquetes del apartado anterior.
3. Abrir `FID-SaludMental.Rproj` en RStudio.
4. Abrir `Grupo1_SaludMental.Rmd` y pulsar *Knit*. Las secciones no se compilan por separado.

La compilación entrena todos los modelos desde cero, así que puede tardar unos 15 minutos. La semilla está fijada en `R/configuracion.R` para obtener siempre los mismos resultados, y todas las rutas son relativas a la carpeta del proyecto.

También se puede generar desde la consola de R, con la carpeta del proyecto como directorio de trabajo:

```r
rmarkdown::render("Grupo1_SaludMental.Rmd")
```

Al compilar se vuelven a crear:

- `Grupo1_SaludMental.html`: informe.
- `data/generados/`: conjuntos de datos preprocesados.
- `resultados/`: tablas de resultados en CSV.
