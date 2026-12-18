if(require(here) == F) install.packages("here"); require(here)
if(require(bibliometrix) == F) install.packages("bibliometrix"); require(bibliometrix)
if(require(tidyverse) == F) install.packages("tidyverse"); require(tidyverse)
if(require(splitstackshape) == F) install.packages("splitstackshape"); require(splitstackshape)



setwd(here("dados"))

M <- convert2df(c("savedrecs.bib"),
                dbsource = "wos",
                format = "bibtex")
ggplot(M, aes(x = TC)) +
  geom_histogram()

mean(M$TC)
sample(M$TC, 100)


a <- replicate(1000, mean(sample(M$TC, 100)))

b <- data.frame(a)


ggplot(b, aes(x = a))+
  geom_histogram(fill = "purple",
                 color = "black",
                 binwidth = 100)+
  
  
  theme_classic() +
  labs(x = "quantidade de citações",
                       y = "contagem")


# scatterplot

per <- M |> group_by(SO) |> 
  summarise(art = n(),
            cit = sum(TC)) |> 
  arrange(-art)

ggplot(per, aes(x = art, y = cit)) +
  geom_point(size = 3, color = "dark green",
             shape = 1) +
  geom_smooth(method = "lm",
              linewidth = .5,
              color = "black")
  theme_dark() +
  labs(x = "Artigos", y = "Citações")
  
  summary(starwars$height)
  
  #boxplot
  
  ggplot(per,aes(y = art)) +
    geom_boxplot()

  starwars <- starwars |> 
    filter(species == "Human" |
             species == "Droid")

  
  ggplot(starwars, aes(y = height)) +
    geom_boxplot(aes(fill = species))
  
#gráfico de barras    
  
  
  
  #aula 23-10
  
  if(require(here) == F) install.packages("here"); require(here)
  if(require(tidyverse) == F) install.packages("tidyverse"); require(tidyverse)
  if(require(readxl) == F) install.packages("reasxl"); require(readxl)
  if(require(ggrepel) == F) install.packages("ggrepel"); require(ggrepel)  
  if(require(GGally) == F) install.packages("GGally"); require(GGally)  
  if(require(sjPlot) == F) install.packages("sjPlot"); require(sjPlot)  
  
  
  setwd(here("dados"))
  
  vdem <- readRDS("vdem_data.RDS")
glimpse(vdem)  


cand1 <- read_xlsx("consulta_cand_1998_RS.xlsx")
cand2 <- read_xlsx("consulta_cand_2010_RS.xlsx")
cand3 <- read_xlsx("consulta_cand_2022_RS.xlsx")

theme_set (theme_bw())

#histograma

ggplot(cand2)
ggplot(cand2, aes(x = NR_IDADE_DATA_POSSE)) +
  geom_histogram(fill = "pink",
                 colour = "black", 
                  breaks = seq(18, 90, 5)) +
  scale_x_continuous(breaks = seq(18, 90, 5)) +
  labs(x = "idade", y = "contagem") +
  facet_wrap("DS_GENERO", , scale = "free")

glimpse(cand2)  

#gráfico de barras

cand_fem <- cand2 |> 
  filter(DS_GENERO == "FEMININO") |> 
  group_by(SG_PARTIDO) |> 
  summarise(quantidade = n())

ggplot(cand_fem, aes(x = reorder(SG_PARTIDO, quantidade),
                     y = quantidade)) +
  geom_col() + 
  coord_flip() +
  labs(x = "partido")+
geom_text(aes(label = quantidade),
          size = 3)

#scatter plot

vdem_2010 <- vdem |> filter(year == 2010) |> 
  mutate(e_regionpol_6C = as.character( e_regionpol_6C))

ggplot(vdem_2010, aes(x = v2x_gender,
                 y = v2x_polyarchy)) + 
  geom_point() +
  geom_text_repel(aes(label = country_name),
                  size = 2)

vdem_brasil <- vedem |> filter(country_name)
