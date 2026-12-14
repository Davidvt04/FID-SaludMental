# Funciones auxiliares de datos: contrastes univariantes y correspondencia entre las
# columnas one-hot y las variables originales.
# Usan objetos que se crean más adelante (predictoras, numericas, train, trainX, folds, ytest),
# pero R los busca en el momento de llamarlas, no al definirlas.

# Contraste univariante de cada predictora frente a la objetivo.
# - Numéricas: Wilcoxon-Mann-Whitney; efecto = (media en clase 1 - media en clase 0) / DE
# - Categóricas y binarias: chi-cuadrado; efecto = V de Cramér
contrastes_univariantes <- function(df, y) {
  clase <- factor(df[[y]])
  map_dfr(setdiff(predictoras, y), function(v) {
    x <- df[[v]]
    if (v %in% numericas) {
      medias <- tapply(x, clase, mean)
      tibble(Variable = v, Contraste = "Wilcoxon",
             p_valor = wilcox.test(x ~ clase)$p.value,
             Efecto  = unname((medias[2] - medias[1]) / sd(x)),
             Medida  = "d (dif. medias / DE)")
    } else {
      tab <- table(x, clase)
      prueba <- suppressWarnings(chisq.test(tab))
      tibble(Variable = v, Contraste = "Chi-cuadrado",
             p_valor = prueba$p.value,
             Efecto  = unname(sqrt(prueba$statistic / (sum(tab) * (min(dim(tab)) - 1)))),
             Medida  = "V de Cramér")
    }
  }) %>%
    mutate(p_ajustado = p.adjust(p_valor, method = "BH"),   # corrección por comparaciones múltiples
           Significativa = p_ajustado < 0.05) %>%
    arrange(p_valor)
}

# Columnas one-hot que corresponden a cada variable original (para pasar de una a otra)
columnas_de <- function(vars) {
  unlist(lapply(vars, function(v) {
    if (is.factor(train[[v]])) {
      candidatas <- make.names(c(paste0(v, levels(train[[v]])), paste(v, levels(train[[v]]), sep = ".")))
      intersect(candidatas, names(trainX))
    } else v
  }))
}

# De columnas one-hot a variable original
original_de <- function(columnas) predictoras[sapply(predictoras, function(v) any(columnas_de(v) %in% columnas))]
