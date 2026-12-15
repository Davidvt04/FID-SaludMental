# Funciones auxiliares de modelos: validación cruzada, entrenamiento y evaluación en test.
# Usan objetos que se crean más adelante (folds, trainX, ytrain, ytest), pero R los busca
# en el momento de llamarlas, no al definirlas.

# Entrena el modelo que recibe en 'expr' y lo devuelve. 'nombre' solo sirve para identificarlo.
# No guarda nada en disco: así cada compilación entrena todos los modelos desde cero.
con_cache <- function(nombre, expr) expr

# Configuración de la validación cruzada con las particiones fijas 'folds'. 'sampling' permite
# aplicar submuestreo o sobremuestreo DENTRO de cada partición (solo a su parte de entrenamiento).
control_cv <- function(sampling = NULL) {
  trainControl(method = "cv", number = 5, index = folds,
               classProbs = TRUE,                    # necesario para calcular el AUC
               summaryFunction = twoClassSummary,    # ROC, sensibilidad y especificidad
               savePredictions = "final",            # guarda las predicciones fuera de partición
               sampling = sampling)
}

# Extrae las métricas de validación cruzada del mejor ajuste de un modelo
metricas_cv <- function(modelo, nombre) {
  r <- modelo$results
  if (!is.null(modelo$bestTune) && ncol(modelo$bestTune) > 0 && !"parameter" %in% names(modelo$bestTune))
    r <- merge(r, modelo$bestTune)
  tibble(Modelo = nombre, AUC = r$ROC[1], Sensibilidad = r$Sens[1], Especificidad = r$Spec[1],
         `Balanced acc.` = (r$Sens[1] + r$Spec[1]) / 2)
}

# Entrena una regresión logística con un subconjunto de columnas one-hot
glm_con <- function(nombre, columnas) con_cache(nombre, {
  set.seed(2026)
  train(trainX[, columnas, drop = FALSE], ytrain, method = "glm", family = "binomial",
        metric = "ROC", trControl = control_cv())
})

# AUC en test de un modelo a partir de su probabilidad de "Si"
auc_test <- function(prob_si) {
  as.numeric(auc(roc(ytest, prob_si, levels = c("No", "Si"), direction = "<", quiet = TRUE)))
}

# Métricas en test de un modelo a partir de su probabilidad de "Si" y un umbral
evaluar_test <- function(prob_si, nombre, umbral = 0.5) {
  pred <- factor(ifelse(prob_si >= umbral, "Si", "No"), levels = c("Si", "No"))
  cm <- confusionMatrix(pred, ytest, positive = "Si")
  tibble(Modelo = nombre, Umbral = umbral, AUC = auc_test(prob_si),
         Accuracy = cm$overall[["Accuracy"]], Kappa = cm$overall[["Kappa"]],
         Sensibilidad = cm$byClass[["Sensitivity"]], Especificidad = cm$byClass[["Specificity"]],
         `Balanced acc.` = cm$byClass[["Balanced Accuracy"]])
}
