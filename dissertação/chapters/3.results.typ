#import "temp_conf.typ": *
#import "../confs/utils.typ": *
#import "../etc/tables.typ": *

// acurácia não é tão bom, melhor intersection reunion, f1 score, precision

= Resultados
== Composição da paisagem e mudança no uso e cobertura do solo
A paisagem de estudo, com 148.092 ha, passou por uma reorganização expressiva entre 1985 e 2025 (@LULC-analysis). A cobertura de formação florestal declinou de 22,75% (33.698 ha) para 13,68% (20.252 ha), uma redução de 39,9%. Quase toda a queda ocorreu no primeiro intervalo: a formação florestal passou a 16,54% em 1990 e a 14,94% em 1995, e a partir de 2000 variou entre 12,9% e 14,1% da paisagem.

A silvicultura foi a principal mudança de uso da terra. Sua área cresceu cerca de 16 vezes, de 0,54% (806 ha) em 1985 para 8,66% (12.821 ha) em 2025, com a maior parte da expansão entre 2005 e 2015. A pastagem, classe matricial da paisagem, variou entre 55,9% e 65,3% ao longo da série, com pico em 1995 e redução para 56,5% em 2025. A agricultura (classe unificada reunindo soja e outras lavouras temporárias e perenes) também apresentou expansão expressiva, passando de 0,12% (177 ha) em 1985 para 3,06% (4.532 ha) em 2025 — um aumento de mais de 25 vezes, concentrado principalmente a partir dos anos 2000.

Somadas, as formações florestal e savânica, que representam a vegetação nativa arbórea, ocupavam 31,1% da paisagem em 1985, 21,8% em 1990 e 19,1% em 1995. Desde então a proporção se manteve entre 19,0% e 20,8%, e foi de 20,5% em 2025.

// #figtable(
//   caption: [Proporção (%) de cada classe de uso e cobertura do solo na paisagem de Pontinha em anos selecionados. Demais classes (água e mineração) não são apresentadas.],
//   columns: (auto, auto, auto, auto, auto, auto),
//   headers: ([*Classe*], [*1985*], [*1995*], [*2005*], [*2015*], [*2025*]),
//   [Formação florestal], [22,75], [14,94], [13,45], [13,81], [13,68],
//   [Formação savânica], [8,38], [4,20], [5,98], [6,45], [6,80],
//   [Formação campestre], [8,96], [8,94], [9,56], [8,84], [7,65],
//   [Silvicultura], [0,54], [3,02], [3,76], [7,99], [8,66],
//   [Pastagem], [55,87], [65,26], [63,00], [57,93], [56,52],
//   [Agricultura], [0,12], [0,14], [0,97], [1,79], [3,06],
//   [Área urbanizada], [2,42], [2,22], [1,92], [1,98], [2,20],
// ) <tab-composicao>

#figure(image("images/results/LULC_analysis.png"), caption: [Evolução da composição da paisagem de Pontinha (1985–2025), em proporção da área total (%).]) <LULC-analysis>

#nota([
  A transição 1985–1990 é a maior do período: formação florestal −27%, formação savânica −37%, pastagem +13%. Antes de submeter, verificar essa transição nos mapas anuais da Coleção 11 do MapBiomas, para descartar uma descontinuidade de classificação nos primeiros anos da série. Todas as tendências calculadas sobre 1985–2025 herdam esse intervalo.
])

== Dinâmica da floresta
A perda florestal foi maior no início da série. Ela diminuiu de 109,4 km² no intervalo 1985–1990 (32% dos 337,0 km² de floresta existentes em 1985) para 12,1 km² no intervalo 2020–2025, enquanto o ganho florestal variou entre 11,8 e 28,4 km² por intervalo (@forest-dinamics). A floresta persistente, presente desde 1985, reduziu-se continuamente de 92,9% da cobertura florestal em 1990 para 58,7% em 2025, e a floresta em regeneração, que resulta de ganhos posteriores a 1985, passou de 7,1% para 41,3%, ou 84 km² em 2025.

Em todos os intervalos, a pastagem foi o principal destino da floresta convertida, respondendo por 47% a 74% da perda. A silvicultura foi o segundo destino mais relevante entre 1990 e 2015, com 13% a 30% da perda em cada intervalo (@forest-transitions).

A perda passou a atingir cada vez mais a floresta em regeneração. A fração da perda que incidiu sobre floresta em regeneração foi nula em 1990, quando toda a floresta era persistente por definição, e aumentou continuamente para 31,5% em 2000, 54,6% em 2010 e 73,3% em 2025. Essa inversão acompanha o aumento da participação da floresta em regeneração no estoque florestal, e portanto não indica, por si só, que a floresta regenerada seja suprimida preferencialmente. Para isso, é necessário comparar a taxa de perda de cada categoria em relação à sua área disponível no início do intervalo. No intervalo 2020–2025, a perda foi de 3,2 km² sobre 122 km² de floresta persistente (2,7%) e de 8,9 km² sobre 81 km² de floresta em regeneração (11,0%), uma taxa cerca de quatro vezes maior. A diferença já existia nos intervalos anteriores (por exemplo, 6,9% contra 19,9% em 2005–2010).

#figure(image("images/results/forest_dynamics.png"), caption: [Dinâmica da cobertura florestal por intervalo. À esquerda, área estável, ganho e perda de floresta (km²). À direita, proporção da perda em floresta persistente e em regeneração, e proporção de floresta persistente e em regeneração.]) <forest-dinamics>

#figure(image("images/results/forest_transitions_analysis.png"), caption: [Destino da floresta perdida (acima) e origem da floresta ganha (abaixo), por intervalo. Valores internos às barras indicam a proporção de cada classe.]) <forest-transitions>

#nota([
  Todas as análises espaciais partem de rasters reclassificados e reprojetados uma única vez para EPSG:31983 com pixel de 30 m (`class_reclassify.r`), e as áreas usam a grade planar de 900 m² por célula, a mesma convenção do _landscapemetrics_. Com isso, a área florestal da análise de dinâmica coincide exatamente com a das métricas de paisagem (por exemplo, 245,01 km² em 1990). A perda em floresta em regeneração é calculada como $"Perda"_n times (1 - "Persistente"_(n-1))$, o que difere da Eq. 5 do artigo de referência ($"Perda"_n times "Ganho"_(n-1)$), que ignora a floresta regenerada em intervalos anteriores. Essa definição deve ser descrita nos Métodos.
])

== Estrutura das manchas florestais
O número de manchas florestais caiu de 2.499 em 1985 para 2.319 em 1990 e voltou a subir desde então, chegando a 2.559 em 2025 (+10,3% desde 1990). A distribuição de tamanho mudou de forma marcante. As manchas com mais de 400 ha passaram de 12 para 4, e a sua participação na área florestal caiu de 43,6% para 11,1% (@patches). A maior mancha florestal reduziu-se de 3.483 ha (1985) para 790 ha (2025), e a área ocupada pelas manchas acima de 400 ha caiu de cerca de 14.700 ha para cerca de 2.250 ha.

Em paralelo, a área florestal se deslocou para classes de menor tamanho. As manchas menores que 10 ha, que correspondem a 86,6% a 87,5% de todas as manchas em todos os anos, passaram de 13,0% para 21,8% da área florestal, enquanto as classes de 10–60 ha e 60–180 ha passaram de 17,3% para 31,3% e de 11,1% para 23,6%, respectivamente. Essa redistribuição indica fragmentação das manchas grandes, e não apenas perda de área.

// #figtable(
//   caption: [Número de manchas e proporção da área florestal por classe de tamanho, em 1985, 2010 e 2025.],
//   columns: (auto, auto, auto, auto, auto, auto),
//   headers: ([*Classe de área*], [*Manchas 1985*], [*Manchas 2025*], [*Área 1985 (%)*], [*Área 2010 (%)*], [*Área 2025 (%)*]),
//   [< 10 ha], [2.187], [2.226], [13,0], [22,0], [21,8],
//   [10–60 ha], [240], [271], [17,3], [31,1], [31,3],
//   [60–180 ha], [40], [47], [11,1], [25,0], [23,6],
//   [180–400 ha], [20], [11], [15,0], [11,8], [12,2],
//   [> 400 ha], [12], [4], [43,6], [10,1], [11,1]
// ) <tab-manchas>

#figure(image("images/results/patches.png"), caption: [Número de manchas florestais por classe de área (a, b) e proporção da área florestal ocupada por cada classe (c), 1985–2025. O painel b amplia as classes de maior área.]) <patches>

Quanto à forma, as manchas maiores são também mais recortadas. O índice de forma médio foi de cerca de 1,6 nas manchas menores que 10 ha, e de 6,4 a 7,7 nas manchas maiores que 400 ha. A forma ponderada pela área das manchas florestais caiu de 5,6 para 3,4, o que indica que os remanescentes grandes e complexos foram substituídos por manchas mais simples.

O isolamento das manchas menores (< 10 ha) aumentou entre 1985 e 1990: a distância média ao vizinho mais próximo passou de 139 m para 168 m, manteve-se entre 168 m e 172 m até 2010, e recuou para 159 m em 2025, ainda acima do valor inicial. A proporção de manchas florestais com vizinho a até 200 m caiu de 81,2% (1985) para 72,4% (2000) e recuperou-se parcialmente para 76,8% (2025), sem retornar ao nível inicial. A proporção com vizinho a até 100 m caiu de 58,4% para 46,1% em 2005, e foi de 49,4% em 2025. As manchas acima de 400 ha apresentam o menor valor possível de ENN (60 m, ou dois pixels) desde 1990, ou seja, as grandes manchas remanescentes têm vizinhas muito próximas.

Já a agregação da floresta diminuiu quase continuamente: o índice de agregação (AI) caiu de 87,7% para 83,2%, com estabilização após 2010 (83,4% em 2010 e 83,2% em 2025), e o índice de aglutinação (CLUMPY) caiu de 0,841 para 0,806 em todos os intervalos. Com apenas nove datas, essas tendências são apenas descritivas (correlação de Spearman ρ = −0,98 e −1,00).

#nota([
  As análises de manchas tratam floresta e savana como classes separadas. O artigo de referência (Morales & Valente, 2026) funde essas formações antes de calcular os remanescentes. A fusão pode alterar número, área e forma das manchas e deve ser feita antes de comparar com o artigo.
])

== Padrões nas demais classes e na paisagem
Outras classes mostraram trajetórias próprias. A formação campestre perdeu manchas de forma acentuada (de 1.655 para 524 manchas ao longo da série), enquanto a área média de cada mancha aumentou de 8,0 para 24,6 ha em 2015 e recuou para 21,6 ha em 2025, o que sugere consolidação seguida de perda de área, e não fragmentação. A silvicultura passou de 57 para 293 manchas, com formas cada vez mais compactas (AI de 88,4% para 94,1%). A agricultura aumentou de 4 manchas em 1985 para 310 manchas em 2025, com alto grau de agregação (AI de 91,4%), consolidando-se como um novo componente antrópico expressivo na paisagem. A formação savânica apresentou aumento de AI após 1995 (de 77,6% para 80,5%), mas sem tendência estatisticamente significativa (ρ de Spearman entre 0,17 e 0,38, p > 0,3).

Na escala da paisagem, o número total de manchas caiu de 7.165 em 1985 para 5.828 em 1995 e voltou a subir para 6.479 em 2025 (+11,2% desde 1995). A agregação da paisagem aumentou de 89,5% em 1985 para 91,7% em 1995 e permaneceu nesse patamar até 2010, voltando a cair para 90,7% em 2025, indicando que a matriz se tornou novamente mais fragmentada após 2010.

#[
  #bibliography("../refs.bib", style: "apa")
] <skip>
