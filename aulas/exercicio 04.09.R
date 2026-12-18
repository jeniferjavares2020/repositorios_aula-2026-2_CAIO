#Jenifer Lencini Javares#

temperatura <- c(22, 25, 28, 27, 24, 26, 29)
temperatura[1]
temperatura[7]

#exercicio 2# crie um vetor chamado vendas:  120, 150, 130, 170 e 200

vendas <- c(120, 150, 130, 170, 200)
sum(vendas)
mean(vendas)
max(vendas)
min(vendas)

#exercicio 3# crie um vetor com nomes contendo Ana, Bruno, Carla, Daniel e Elisa

nome <- c( "Ana", "Bruno", "Carla", "Daniel", "Elisa")
nome[2]
nome[4]
nome[1:3]

#crie um vetor chamado notas 7.5 8 6.5 9 8.5
notas <- c(7.5, 8 ,6.5, 9, 8.5)
max(notas)
min(notas)
mean(notas)

#crie uma matriz chamada numeros com valores de 1 a 12 com 3 linhas e 4 colunas

numeros <- matrix(1:12, nrow=3, ncol=4)
numeros
nummeros[2,3]
numeros[2,3]
numeros[1,]


#crie um dataframe chamado produtos
produto <- data.frame(produto=c("caderno", "caneta", "mochila", "borracha"),
                      preço=c(15, 3, 120, 2))
produto                      
mean(produto$preço)
max(produto$preço)
min(produto$preço)
