#import "temp_conf.typ": *
#import "../confs/utils.typ": *

// acurácia não é tão bom, melhor intersection reunion, f1 score, precision

= Resultados
== Análise da Mudança de uso e Cobertura do Solo
A estrutura da paisagem sofreu mudanças significativas de 1985 para 2025 (@LULC-analysis). A porcentagem de cobertura florestal na área declinou de 22,79% (33.746,22 ha) em 1985 para 13,72% (20.317,61 ha) em 2025, enquanto a silvicultura aumentou em 16 vezes, passando de 0,54% da área total (807,65 ha) em 1985 para 8,66% da área total (12.821,78 ha) em 2025.
#figure(image("images/results/LULC_analysis.png")) <LULC-analysis>

== Análise da dinâmica florestal


#figure(image("images/results/forest_dynamics.png")) <forest-dinamics>

#figure(image("images/results/forest_transitions_analysis.png")) <forest-transitions>
- Em todos os anos, a maior parte da floresta perdida é convertida pastagem.


== Análise das manchas
#figure(image("images/results/patches.png")) <patches>
- O número de fragmentos acima de 400 ha caiu de 11 para 4, e a porcentagem de área que estes fragmentos representam caiu de 41,6% para 11,2%, representando uma significativa redução na área florestal não fragmentada.




#[
  #bibliography("../refs.bib", style: "apa")
] <skip>
