if(require(tidyverse) == F) install.packages("tidyverse"); require(tidyverse)
starwars <-  starwars
glimpse(starwars)
humanos <- starwars |> filter(species == "Human")
humanos <- humanos |> mutate(height=height/100,
                             imc= mass/height^2) |> 
  mutate(imc_quali = ifelse(imc < 18.4, "magro demais",
                             ifelse(imc >= 18.4 & imc<= 24.9, "saudável",
                                    ifelse (imc>=24.9 & imc<= 29.9, "gordinho",
                                            "gordo demais"))))
humanos |> group_by(imc_quali) |> 
  summarise(quantidade=n())
