
# 01_explorar_dados.R
# Caso 1 : resposta a dexametasona (GSE52778)

library (airway)
library (DESeq2)


data (airway)


# 1 Tabela de contagens : gene x amostra


contagens <- assay(airway) 

dim (contagens)
contagens[1:5, ]


# 2 Informações das amostras : doador x tratamento

amostras <- as.data.frame(colData(airway))
amostras[, c('cell', 'dex')]

# 3 Total de leituras por amostra

colSums(contagens)
