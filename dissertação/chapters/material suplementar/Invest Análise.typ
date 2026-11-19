// Metadadados do documento ===================================
#set document(
  title: [Analizando a InVEST Model Suite],
  author: "João Pedro Machado Rodrigues",
)

// Configurações da página
#set page(numbering: "1",

  // number-align: right
  )



// Configurações do texto ======================================
#set text(lang: "pt",
region: "BR")
#set par(justify: true) // Texto justificado
#show link: underline

#set quote(block: true) // Deixando code block on por padrão pq gosto

#set heading(numbering: "1. ",
  supplement: [Modelo])

// Figuras ======================================

// Definindo a legenda das figuras como justificadas
#show figure.caption: set align(left) // Necessário por que o Typst ignora justificação em textos alinhados ao centro
#show figure.caption: set par(justify: true) // Justifica a caption da figura


// Siglas pra digitar menos
#let RLULC = [Raster de Uso e Cobertura do Solo]
#let LULC = [Uso e Cobertura do Solo]


// =============== TABELAS ========================//

// Definir posiçao da legenda das tabelas em cima
#show figure.where(
  kind: table
): set figure.caption(position: top)

// Definindo tabela estilo paper
#let pptable(columns: 3, header: (), footer: none, ..cells) = {
  let num-cols = if type(columns) == array { columns.len() } else { columns }   // Descobre dinamicamente o número de colunas
  
  let footer-content = if type(footer) == array { footer.join() } else { footer }  // / Garantia caso o rodapé for passado acidentalmente como array, conversão para (content..

    table(
      columns: columns,
      align: left + top,      
      stroke: none,
      table.hline(), // linha grossa padrão para o topo do header
      table.header(..header),
      table.hline(stroke: 0.5pt), // linhas finas pra baixo do header
      
      ..cells,  // resto das células da tabela
      
      table.hline(stroke: 0.5pt),
      
      if footer != none {  // O bloco if garante que o rodapé só será desenhado se não for 'none' 
        table.footer(table.cell(colspan: num-cols, footer-content)) 
      }
    )
}

// Definindo o footer para tabelas de dados
#let dados_footer = [Sem asterisco são necessárias;\ \*\*: são opcionais; \ \*: são condicionalmente opcionais.]

// Início do documento ======================================

#title()
#outline(
  title: "Sumário",
  depth: 1
)
// Coisas de contagem de linha
// #set par.line(numbering: "1") // define a contagem
// #show figure: set par.line(numbering: none) //desativa contagem p/ figuras
// #show heading: set par.line(numbering: none) // Desativa contagem p/ headings

= Annual Water Yield
#quote(highlight(
  [Parece ser bem voltado à geração de energia hidroelétrica, não tenho tanta certeza se encaixa],
))
O modelo estima as relativas contribuições do rendimento de água para diferentes partes da paisagem, oferece insigths em como a mudança no uso e cobertura do solo afetam o rendimento de água. É calculado a contribuição relativa de cada parcela de solo para a produção de energia de reservatórios.


== Como funciona?
O modelo roda numa grid e possui três partes. Primeiro estima o escoamento de água, e em seguida a quantidade da água disponível para produção de energia hidroelétrica, e o valor dela.

+ Determina a quantidade de água escoada por cada pixel como:
#align(center)[#(highlight($"precipitação" - "água_evapotranspirada"$))];
o modelo então soma e tira a média do rendimento de água para a subacia, realizando o cálculo à nível de pixel; o que permite representar a heterogeneidade dos fatores que influenciam o rendimento da água, como tipo de solo, precipitação, tipo de vegetação, entre outros, como demonstrado no diagrama abaixo (@diagramaAWY.)

#quote(highlight("O modelo não diferencia entre escoamento superficial, subterrâneio nem de base, assume que todas irão chegar à subbacia de alguma maneira"))
2. Além do escoamento médio anual, o modelo calcula a proporção de água superficial disponível subtraindo pelo consumo para outros usos.
+ Com isso ele estima a energia produzida pela água que chega à reserva da hidrelética, e o valor dessa energia ao longo do tempo.

#figure(image("imagens_anotações/watercycle.png"), caption: [Diagrama conceitual do método de balanço de água utilizado pelo modelo. Aspectos coloridos são incluidos no modelo, os em cinza não são.]) <diagramaAWY>

=== Modelo de rendimento de água
Baseado na curva de Budyko e precipitação média anual, utilizando a seguinte fórmula para cada pixel: \
$ Y(x) =(1- "AET"(x) / P(x)) . P(x) $
onde:\
$Y(x)$ = Rendimento anual de cada pixel na paisagem x;
$"AET"(x)$ = Evapotranspiração anual para cada pixel x;
$P(x)$ = Precipitação anual para cada pixel x.


Para tipos vegetados a o cálculo da evapotranspiraçao $"AET"(x)/P(x)$ é baseado na curva de Budyko proposta detalhada por #highlight("FU (1981) e Zhang et al. (2004)"), mas que basicamente define os dados necessários para rodar o modelo, que estão listados na @tabela1 .

== Limitações
+ Sendo baseado na média anual, negligência extremos e dimensões temporais;
+ Não considera a distribuição espacial da distribuição de LULC. Não recomendada para usos complexos de LULC;
+ Simplifica bastante demanda e consumo, e não captura esses aspectos de forma adequada em padrões temporais;
+ Transferência por irrigação não são muito bem capturadas.


== Dados necessários
#figure(caption: [Dados necessários para o modelo _Annual Water Yield_],pptable(columns: 2, header: ([Dados], [Notas]), footer: dados_footer,


[Raster de referência de evapotranspiração], [-],
[Raster da altura do solo que restringe crescimento das raízes], [Acredito que já vi alguma definição dessa altura para plantas do cerrado, talvez em até algum paper utilizando esse modelo],
[Raster de água disponível para as plantas], [Fração que pode ser armazenada no perfil do solo],
[#RLULC], [-],
[Polígono de bacias e sub-bacias\*], [-],
[Tabela de parâmetros biofísicos para cada classe de #LULC], [
  - Código
  - Tipo de vegetação
  - Tamanho máximo das raíze
  - Coeficiente da cultura (cálculo de evapotranspiração)],
[Parâmetro Z], [Fator da sazonalidade, representa características hidrogeológicas e distribuição sazonal da preciciptação],
[Tabela de demanda de água\*\*], [Necessária para o cálculo de consumo, baseada no código de #LULC \
- Consumo anual (m³/pixel*ano)],
[Tabela de valuação para energia hidroelética\*\*], [Não se aplica pro nosso caso],
)) <tabela1>

== Meu veredito pessoal
Parece legal, mas não sei o quão útil e o quão agarrado seria arrumar esses dados, para utilizar talvez 1/3 do modelo. Também não tenho certeza se compreendi a escala em que este modelo deve ser usada. O que são bacias e sub-bacias nesse caso?

= Carbon Storage and Sequestration <estoque_carbono>
Considera #LULC e quatro fontes de carbono para calcular o estoque e o sequestro(@sequestroestoqueC):
- Biomassa sobre o solo (materia orgnânica viva)
- Biomassa sob o solo (raízes)
- Serrapilheira 
- Carbono orgânico do sedimento (componente do solo)
Opcionalmente pode utilizar o valor de mercado/social do sequestro de carbono, o vlaor de mudança anual e a taxa de desconto(_?_)

#figure(image("imagens_anotações/CarbonStorage_carbon_pools.png")) <sequestroestoqueC>

== Como funciona?
O modelo mapeia a densidade dos estoques de carbono para #RLULC que incluem classes como florestas, pastos e terra usada para agricultura. O modelo então sumariza os resultados e gera, em raster, o resultado do estoque, sequestração e valor, bem como totais agregados. O valor é dado em toneladas métricas por de carbono por hectare. \
Cada tipo de #LULC o modelo demanda uma estimativa da quantidade de carbono em pelo menos uma das 4 fontes de carbono listadas, em toneladas por hectare(t/ha). Quanto mais dados, mais completa. \
É possível fornecer um mapa base e um mapa alternativo, e assim pode ser calculado o delta da mundança do estoque e sequestro carbono sobre o tempo.

A fórmula da valoração do sequestro de carbono para uma dada parcela de terra $x$ é:

$ "value_seq"_x = V s_x/(q-p) sum_(t=0)^(q-p-1) 1/((1+ r/100)^t (1+c/100)^t) $

onde: 
$V$ é o preço da tonelada métrica de carbono \
$s_x$ é a quantidade de carbono, em toneladas métricas, sequestradas na parcela x \
$q$ é o ano alternativo \
$p$ é o ano base \
$r$ é o desconto de mercado anual para o preço de carbono \
$c$ é a taxa anual da mudança do preço de carbono

== Limitações e simplificações
+ O modelo é uma simplificação do ciclo do carbono. Não leva em conta sucessão natural, ou recuperação de antigo uso de solo para pasto. 
  - Pode ser resolvido separando parcelas em classes de idades como outras classes de #LULC
+ Estoques de carbono variam entre #LULC, mas também variam _dentre_. Isso pode ser capturado pelo modelo também realizando uma classificação de LULC que leva em conta variações do ambiente como temperatura, elevação, precipitação, idade desde perturbação, etc.
+ Não captura o fluxo de carbono de um estoque para outro (ex. árvores morreram e caíram).
+ O sequestro de carbono costuma ocorrer de maneira não linar, enquanto o modelo assume uma mudança linear.

== Dados necessários
#figure(caption: [Dados necessários para rodar o modelo de Carbon Storage and Sequestration],
  pptable(columns: 2, header:([Dados], [Comentário]), footer: dados_footer, 
  [#RLULC base], [Mapa para o cenário base, deve ocorrer antes do cenário alternativo. Todos os valores nesse raster devem ter entradas correspondentes na tabela de fontes de carbono],
  [#RLULC alternativo\*\*], [Mapa para o cenário alternativo, deve ocorrer após o cenário base. Necessário para o calculo de sequestro.],
  [CSV das fontes de Carbono], [Tabela que mapeia cada código de #LULC à fonte de carbono para aquele tipo de LULC.],
  [Preço, taxa de desconto e mudança de preço anual do carbono\*\*],
  [Necessários se quiser ter valoração. Mais informações de valores padrões e como obter esses dados fornecidas no #link("Carbon Price and Discount Rates")[manual de usuário do InVEST]])
)

== Meu veredito pessoal
Calcular o carbono é realmente necessário/um bom argumento para saber que precisamos manter florestas em pé ou que o território da Pontinha tem que ser da Pontinha? 
Para regressão, dados para apenas algumas poucas culturas estão disponíveis. 




= Crop Production: Percentil e regressão
Estima o rendimento e o valor de nutrientes de diferentes culturas de acorco com o #RLULC. 
Rendimento é primariamente dado pelo clima, mas se níveis de fertilização estiverem disponíveis, também podem ser utilizados pelo modelo de regressão.

== Como funciona?
É utilizado os data sets fornecidos pelo modelo:
- _Rendimento com base no clima_: Disponível como percentil e regressão
- _Valor nutricional das culturas_: Tabela com valor nutricional


=== Modelo de percentil
Estima o rendimento para 172 culturas baseado em datasests da _Food Agriculture Organization_ (FAO) das nações unidas, em toneladas métricas por hectare, bem como seu valor nutricional. \ Usado para explorar os níveis de intensificação.


=== Modelo de regressão
Disponível apenas para as seguintes culturas: cevada, milho, palma-de-óleo, batata, arroz, soja, beterraba sacarina, cana-de-açúcar, girassol e trigo. Usado para explorar níveis de fertilização nessas 10 culturas.

== Dados necessários
Basicamente todos os dados são fornecidos, só é necessário um #RLULC associando aos diferentes tipos de cultura.

== Meu veredito
Não parece ser muito útil para ser honesto. 
#quote([O modelo *não* é capaz de ver a variação de produtividade que ocorre em paisagens heterogêneas  . \
Se for pra ser utilizado, seria apenas para medir o quanto que ta valendo a cobertura de solo que é utilizada para isso dentro da paisagem no Quilombo da Pontinha.])

= Forest Carbon Edge Effect
Um update ao @estoque_carbono de estoque de carbono, considerando o efeito de borda em florestas tropicais. Florestas de interior podem chegar a estocar até 3x mais do que floresta de borda. Método descrito em #highlight( 
[Chaplin-Kramer et al. 2015]), é uma série de modelos de regressão entre densidade da biomassa e distância da borda da floresta, em uma grid de 100km x 100km em todo os pantrópicos.


== Como funciona?
Modelos de regressão entre densidade de biomassa florestal (Mg/ha) e distância da borda da floresta (km) em uma grid de 100km x 100km em todo os pantrópicos.

Os três modelos de regressão são
+ Assintótico: $"Biomassa" = #sym.theta _1 - #sym.theta _2 . "exp"(-#sym.theta _3 . "Distância") $
+ Logaritimico: $"Biomassa" = #sym.theta _1 + #sym.theta _2 . ln("Distância")$
+ Linear: $"Biomassa" = #sym.theta _1 + #sym.theta _2 . "Distância"$

O modelo calcula então, para cada célula da grid, o coeficiênte de determinação $r^2$ de cada modelo para ver qual representa melhor a relação entre a densidade e distância da borda. Em geral, o modelo 1 é o ótimo.

== Limitações e simplificações
+ Disponível apenas para os trópicos
+ Disponível apenas para carbono sobre o solo
+ Resolução de 100km x 100km, se quiser uma resolução diferente será necessário criar.

== Dados necessários
Basicamente são os do modelo 


== Meu veredito
Pessoalmente sou meio cético de toda essa história de carbono, não sei se é algo interessante mesmo para fazer. Ademais, os dados fornecidos estão apenas na resolução de 100x100km. Seria necessário modificar os dados para que funcionam na resolução local que queremos.

=  Habitat Quality
Modela a qualidade e raridade de habitats como proxy para biodiversidade. Estima a extensão dos habitats e dos tipos vegetais ao longo da paisagem, e seu nível de degradação. Busca ver como atividades humanas impactam a biodiversidade. Qualidade e raridade de habitat são uma função de quatro fatores:
- O impacto relativo de cada ameaça;
- A sensibilidade relativa de cada tipo de habitat à cada tipo de ameaça;
- A distância entre habitats e as fontes de ameaças;
- O nível de proteção da terra.
O modelo assume que a proteção da terra é legal e eficaz, e que todas as ameaças à paisagem são aditivas.

Pode ser utilizado apenas com o mapa atual, mas pode ser fornecido um mapa basa (anterior) e um mapa futuro.


== Como funciona?
O modelo roda usando um raster de LULC, onde cada célula é atribuida uma classe de LULC. A princípio há duas classes, classes naturais (sem manejo) e classes manejadas. O nível de detalhamento da classificação fica por conta do usuário.
O usuário define então quais tipos de LULC podem servir de habitat para o propósito da conservação. Então $H_j$ indica a viabilidade do habitat para classe LULC $j$.
Pode ser utilizado para avaliar qualidade de habitat para alguma espécie ou guilda específica, se dados sobre as relações do objeto de conservação e os habitats estiverem disponíveis. Ou pode ser aplicado para biodiversidade em geral.
As classes podem ser tratadas de forma binária (habitat adequado ou não), ou ser tratados em níveis variando de 0 a 1, criando um espectro de adequação, permitindo avaliar a qualidade do ambiente de forma holística, ou considerar a importância das parcelas manejadas.
Além da definição da qualidade dos habitats em um mapa de #LULC, é necessário informar dados da densidade das ameaças e seus efeitos na qualidade do habitat. Ameaças são em geral tipos de LULC antropogênicos, que podem causar fragmentação de habitat, efeito de borda, e degradação nos habitats adjacentes. Essas ameaças devem ser mapeadas num raster, e cada célula deve ter o valor da intensidade que aquela célula sofre. A medida da intensidade deve ser a mesma para todas as ameaças, seja ela um valor de densidade na célula (por exemplo, porcentagem da área que ocupa) ou apenas como presença/ausência.
O impacto das ameaças no habitat em cada célula do grid é mediada por quatro fatores: 
+ *Impacto relativo de cada ameaça*: Diferentes ameaças impactam habitas de maneiras diferentes (ex. área urbana vs área de agricultura). Cada ameaça é atribuída um peso de degradação $w_r$, indicando seu impacto para todos os habitats, que varia de 0 a 1. 
#align(center, block["Os pesos das ameaças são normalizados para que a soma de todos os pesos são 1".])
2. *Distância entre o habitat e a ameaça*: O impacto de uma ameaça diminui a medida que se distanciamos da fonte. A função de decaimento que mede essa diferença do impacto ao longo do espaço pode ser definida como linear ou exponencial. \
Sendo o impacto de uma ameaça $r$, originaria da célula $y$, o $r_y$ numa célula de habitat $x$ é dada por $i_"rxy"$, e é representada pelas seguintes equações:
$ i_"rxy" = 1-(d_"xy"/d_r "max") "se linear" $ \
$ i_"rxy" = "exp"(-(2,99/d_r "max")d_"xy") "se exponencial" $
onde:\
$d_"xy"$: distância lenar entre os células x e y no grid; \
$d_r "max"$: é a distância máxima efetiva da ameaça $r$ ao longo do espaço
#align(center, block[Para decaimento exponêncial, a constante de 2.99 reduz o impacto da ameaça por 95% na distância máxima efetiva, além dela, o impacto é definido como 0.])
3. *Nível legal/institucional/social/físico de proteção*: 
O modelo assume que células protegidas experienciarão um nível menor de degradação, independente da ameaça. Sendo $beta_x in [0,1]$ o nível de acessibilidade em célula  $x$, onde 1 indica completa acessibilidade. A medida que a acessibilidade diminui o impacto das ameaças diminui linearmente. Ameaças como fragmentação de habitas, efeito de borda, poluição do ar ou da água não são mitigados por a não ser que tenham _algum mecanismo com propriedade legal, institucional, social ou físico_ de mitigar esses habitats. 
+ *Sensibilidade relativa dos pares habitat|ameaça*: Sendo $S_"jr" in [0,1]$ a sensibilidade do habitat $j$ à ameaça $r$ onde valores próximos à 1 indicam maior sensibilidade. Quanto mais sensível, maior a intensidade de degradação daquela habitat por aquela ameaça.
Referências para argumentar sobre isso [Pasta de Ecologia da Paisagem]

Dessa forma, o nível de ameaça em cada célua $x$ com o tipo de habitat $j$ é dado por $D_"xj"$,
#text(size: 14pt, $ D_"xj" = sum_(r=1)^ R sum_(y=1)^Y_r (omega_r/(sum_(r=1)^R omega_r))r_y i_"rxy" beta_x S_"jr" $)
onde:
$y$: indexa todas as grids no raster $r$; \
$Y_r$ indica o conjunto de células no grid do mapa $r$.

Essa mágica toda faz com que todos as ameaças são normalizadas até somar 1, fazendo com que $D_"xj"$ como a média ponderada de todas os níveis de ameaça na célula do grid X. O mapa resultante muda de acordo com as #highlight("diferenças relativas") entre os pesos usados para cada ameaça.

Esse valor de degradação é traduzido em valor de qualidade do habitat usando umas função de meia saturação, onde o usuário determina o valor dessa meia saturação, qualidade e degradação sendo inversamente proporcionais. \
Sendo a qualidade do habitar em parcela $x$ que está no habitat $j$ dada por $Q_"xj"$ onde,
$ Q_"xj" = H_j (1-(D_"xj"^z / (D^z_"xj" + k^z))) $ 
e $z$ (hard coded $z = 2,5$) e $k$ ($k = 0,05$ por padrão) são constantes (parâmetros de escala). 

Quando $H_j = 0$, $Q_"xj"$ é igual a 0. $Q_"xj"$ aumenta em $H_j$ e diminui em $D_"xj"$.

A constante $k$ é a constante de meia saturação, controlada pelo usuário, e ela se igual ao valor de $D$ quando $1- (D_"xj"^z / (D^z_"xj" + k^z) = 0,5)$. #highlight([Esse valor de $k$ deve ser o mesmo para todos os cenários (presente, baseline, futuro)])
Em geral, esse valor deve ser a metade do valor de degradação mais auto na paisagem. Para fazar a calibração do modelo, primeiro deve ser rodado o modelo para encontrar o valor de degração, e então definir o vlaor de $k$.

== Dados necessários
- #highlight([Necessário um .tif para cada ameaça listada])

== Meu veredito
#emoji.star Sim #emoji.sparkles



= Habitat Risk Assessment
Modela os riscos cumulativos à habitats e espécies por atividades humanas, e explora suas consequências.
Em comparação ao de qualidade de habitat, o modelo HRA é melhor para ver o risco atual e futuro que as atividades humanas representam para priorizar decisões de manejo.

= Nutrient Delivery Ratio
O modelo mapeia fontes de nutrientes na bacia e o transporte deles para o rio. Essa informação pode ser usada para avaliar o serviço de retenção de nutrientes pela vegetação natural.
Esse serviço de retenção é de particular interesse para problemas de qualidade de água superfiial é pode ser dado um valor em termos econômicos e sociais, como diminuição de custos de tratamento ou melhor segurança hídrica por meio de acesso à água potável.

O modelo estima a contribuição da paisagem na purificação da água vinda de fontes de poluição não pontuais (fertilizantes usados na agricultura). A vegetação e o solo ajudam a manter e degradar essas poluentes antes que eles acessem o curso d'agua. Primariamente projetado para modelar #emph([nitrogênio e fósforo]), pode ser utilizado para outros contaminantes de dados de carga e filtração do poluente de interesse for conhecido.

== Como funciona?
O modelo usa um método de balanço de massas, descrevendo o movimento de uma massa de nutriente pelo espaço. Não representa detalhes do ciclo de nutriente, representando o fluxo constante a longo prazo. As fontes de nutriente (também chamadas de carga de nutrientes), são determinadas com base no #RLULC e suas taxas de carga. Nutrientes então são divididos naqueles que se ligam ao sedimento e suas partes dissolvidas, que então são transportadas de forma superficial e subterrânea (opcional), respectivamente, parando quando chega à um curso d'água. Em um segundo passo, fatores de entrega são computados para cada pixel baseado nas propriedades do pixel pertencente ao mesmo caminho do fluxo (o ângulo de inclinação e a eficiência de retentenção do tipo de LULC). O nutriente exportado para a bacia é então a soma das contribuições a nível de pixel.

#figure(caption: [Representação conceitual do modelo NDR. Cada pixel $i$ é caracterizado pela sua carga de nutrientes, $"load"_i$, e por seu nutrient delivery ratio (NDR), que é uma função da área da área acima, e o fluxo do caminho pra baixo( em particular as eficiências de retenção dos tipos de LULC). A exportação à nível pixel e baseada nesses dois fatores, e a exportação ao nível da bacia é a soma das exportações a nível de pixel.], image("imagens_anotações/nutrient_delivery.png"))


== Meu veredito
Legal, mas não sei se é tão relevante, e parece potencialmente induzente ao erro.

= Crop Pollination
Foco em abelhas como polinizadores, e estima a disponibilidade de nest sites e recursos florais dentre o alcance de voo de abelhas para criar um índice de abundância de abelhas repousando em cada célula. Então usa os recursos florais de cada célula, atividade de forrageamento e alcance de voo para construir um índice de abelhas visitando cada célula.

= Scenario Generator: Proximity Based


= Scenic Quality



= Sediment Delivery Ratio
Quantifica e mapeia a geração de sedimento e sua deposição para o corpo d'água.


= Seasonal Water Yield

