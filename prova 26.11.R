#PROVA 06.11 - JENIFER LENCINI JAVARES
if(require(tidyverse) == F) install.packages("tidyverse"); require(tidyverse)
if(require(ggrepel) == F) install.packages("ggrepel"); require(ggrepel)
if(require(readxl) == F) install.packages("readxl"); require(readxl)
if(require(here) == F) install.packages("here"); require(here)

#ATIVIDADE 1 - Carregue o banco 1 e 2 no R
setwd ("C:/Users/jenif/OneDrive/Área de Trabalho/rstudio/prova")

meu_banco2 <- read_xlsx("banco 2.xlsx")
bancoRDS <- readRDS("banco 1.RDS")

#ATIVIDADE 2 - Use a função left_join() para adicionar a coluna país no banco 1.
bancoRDS <- bancoRDS |>  left_join( meu_banco2) 
#18 COLUNAS

#ATIVIDADE 1.1 - ver o número de linhas e de colunas e o tipo de cada variável.
glimpse(bancoRDS)
#Quantas entrevistas o banco tem? 19.205 ENTREVISTAS
#Quantas variáveis o banco tem? 18 VARIAVEIS


#ATIVIDADE 1.2 - ver as primeiras e as últimas linhas do banco.
# Qual país das primeiras linhas? Argentina
#E das últimas? Venezuela

head(bancoRDS)
bancoRDS |> tail(3)

#ATIVIDADE 1.3Use unique() em pais para ver quais países estão no banco. 
#São quantos países? 17 PAISES
unique(bancoRDS$pais)

#2.1 ATIVIDADE - Crie o objeto brasil, que contenha apenas as entrevistas feitas no Brasil.
#Quantas entrevistas foram feitas no Brasil? 1204 entrevistas

brasil <- bancoRDS |> filter(pais == "Brasil")

#2.2 ATIVIDADE- Crie o objeto jovens, com todos os respondentes com menos de 29 anos. 
#Quantas linhas ele tem? 5.415 LINHAS

jovens <- bancoRDS |> filter(edad < 29)

#3.1 ATIVIDADE - No banco geral, crie a variável confianca_media, que é a média das quatro variáveis de confiança (trust_congress, trust_jud, trust_elec e trust_pres), arredondada para 2 casas decimais com round().
# confiança média = 2

bancoRDS <- bancoRDS |> mutate (confianca_media = 
                                 round((trust_congress + trust_jud + trust_elec + trust_pres)/4),2)

#3.3 ATVIDADE - No banco geral, crie a variável faixa_etaria com case_when(), usando as categorias “16-24”, “25-39”, “40-59” e “60+”. Use o .default para a última categoria.
                                
bancoRDS <- bancoRDS |> mutate(faixa_etaria = 
                                 case_when(.default = 16-24 + 25-39 +
                                            40-59 + 60 ))
bancoRDS <- bancoRDS |>
  mutate(faixa_etaria = case_when(
    edad <= 24 ~ "16-24" +
    edad <=39 & edad <25 ~ "25-39" +
    edad <= 59 & edad <40 ~ "40- 60" +
    edad <= 60 & edad < "60"
    .default ))
    