# Parte 1 · R e RStudio: o mínimo
# Minicurso "Relatórios e apresentações com Quarto no RStudio" · Lab MESTRE UFU
#
# Para rodar uma linha: coloque o cursor nela e aperte Ctrl + Enter
# (no Mac, Cmd + Enter).

# Contas -----------------------------------------------------------------

2 + 2
10 / 3
sqrt(144)

# Objetos ----------------------------------------------------------------

peso <- 72
altura <- 1.75
imc <- peso / altura^2
imc

# Vetores e funções ------------------------------------------------------

notas <- c(7.5, 8, 6.5, 9, 10)
mean(notas)
round(mean(notas), 1)
length(notas)
summary(notas)

# Dados ------------------------------------------------------------------

# Scripts .R rodam a partir da pasta do projeto, por isso o caminho
# começa em "dados/", mesmo que este arquivo esteja em checkpoints/.
pinguins <- read.csv("dados/pinguins.csv")
head(pinguins)
nrow(pinguins)

mean(pinguins$massa_g)                # NA: há valores faltantes
mean(pinguins$massa_g, na.rm = TRUE)  # ignora os NA
table(pinguins$especie)

# Gráficos ---------------------------------------------------------------

library(ggplot2)

ggplot(pinguins, aes(x = nadadeira_mm, y = massa_g, color = especie)) +
  geom_point()

# Sua vez: histograma e boxplot
ggplot(pinguins, aes(x = massa_g)) +
  geom_histogram()

ggplot(pinguins, aes(x = especie, y = bico_comp_mm)) +
  geom_boxplot()
