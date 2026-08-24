# Projeto 3 – Determinando a taxa de sobrevivência entre tratamentos oncológicos

1. Objetivo

Comparar a sobrevida de pacientes em dois tratamentos oncológicos – imunoterapia e quimioterapia convencional – e quais fatores podem afetar a curva de sobrevivência.

2. Metodologia

Uma amostra de 150 pacientes divididos aleatoriamente entre os tratamentos, em idades entre 40 e 80 anos e em diferentes estágios (II, III e IV) do câncer.
Os dados são, então, modelados com a biblioteca Survival com censura, ou seja,considerando os eventos que não apresentam o desfecho de interesse até o final do experimento. Então, os dados são analisados pela Curva de Kaplan-Meier e com o Modelo de Regressão de Cox, os fatores de risco são identificados.

3. Resultados

O gráfico da <b>Curva de Kaplan-Meier</b> indica que a taxa de sobrevida é alta para os dois tratamentos, sendo um pouco maior para a quimioterapia. Após aproximadamente 30 meses, a taxa muda mostrando que a imunoterapia apresenta melhor probabilidade de sobrevida do que a quimioterapia convencional.
Com a Regressão de Cox, os fatores que afetam são a idade e o estágio em que o câncer se encontra.

4. Discussão e Conclusão

Este estudo demonstrou que a quimioterapia tem 17% mais risco de óbito do que imunoterapia e que o câncer nos estágios III e IV tem pior prognóstico do que o II. A idade também parece influenciar nos tratamentos.

5. Bibliotecas utilizadas

- [Tidyverse](https://tidyverse.org/)
- [Survival](https://cran.r-project.org/web/packages/survival/refman/survival.html)

6. Autor

Este caso foi retirado do curso "Análise de dados" do [campus Virtual da Fiocruz](https://cursosqualificacao.campusvirtual.fiocruz.br/) e editado por [Cristina T. Iwassaki](https://www.linkedin.com/in/cristina-iwassaki/).
