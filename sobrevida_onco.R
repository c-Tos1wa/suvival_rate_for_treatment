# sobrevida em pacientes oncológicos
#dados de pacientes
library(tidyverse)
library(survival)

set.seed(789)
n <- 150

data <- tibble(
  id = 1:n,
  treatment = sample(c("quimio", "imuno"), n, replace = TRUE),
  age = round(pmin(pmax(rnorm(n, 60, 10), 40), 80)),
  stage = sample(c("II", "III", "IV"), n, 
                 replace = TRUE, prob = c(0.3,0.4,0.3))
) %>% 
  mutate(
    rate = ifelse(treatment == "imuno", 0.02, 0.03) *
      case_when(
        stage == "II" ~ 0.6,
        stage == "III" ~ 1,
        TRUE ~ 1.5
      ),
    event = rexp(n, rate = rate),
    censor = runif(n, 24, 60),
    time_obs = pmin(event, censor),
    # 1 -> evento 0 -> censurado
    status = as.integer(event <= censor)
  )
View(data)

#distribuição por tratamento
table(data$treatment)
table(data$status)
table(data$treatment, data$status)
# resultado: maior quantidade de eventos em ambos os tratamentos

# modelo sobrevida
survival <- Surv(
  time = data$time_obs,
  event = data$status
)

#curvas de kaplan-meier por tratamento
km <- survfit(survival ~ treatment, data = data)
print(km)

#grafico das curvas
plot(
  km,
  main = "Curva de Kaplan-Meier de pacientes por tratamento",
  xlab = "meses",
  ylab = "probabilidade de sobrevida",
  col = c("red", "blue"),
  lwd = 2
)
legend(
  "bottomleft",
  legend = c("imuno", "quimio"),
  col = c("red", "blue"),
  lwd = 2
)

#log-rank
survdiff(
  survival ~ treatment,
  data = data
)

# modelo de cox
cox <- coxph(
  survival ~ treatment + age + stage,
  data = data
)
summary(cox)


#teste estatistico de proporcionalidade
prop = cox.zph(cox)
plot(prop)

exp(coef(cox)) # mostra só os HR
# resultado
# A quimioterapia tem 17% a mais de risco de óbito do que imuno
# Idade: apresenta um pequeno risco à medida q a idade avança
# Estágios III e IV tem mais riscos que II, indicando pior prognóstico
