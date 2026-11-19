== Mapas de 3x3m



=== Random Forest
matriz de confusão
acurácia: 81.40%
#figure(image("../images/results/RF_confusion_matrix.png", width: 50%)) <fig-confusao>
kappa score: 0,7873

- Há uma grande confusão de afloramento rochoso com área construída.
- Solo exposoto, água, e afloramento rochoso apresentam maior nível de confusão em geral, seguido de área construída e formação savânica.

=== VBGMM
#nota([O paper de #cite(<le2025>, form: "prose") entra mais em detalhe do método e em suas verficações.])
Para medir a melhoria na resolução espacial, e portanto no detalhamento do mapa comparado ao mapa de referência (mapbioma(30x30m)) utilizado, foi calculado a entropia para cada pixel @fig-entropy.
#figure(image("../images/results/vbgmm_entropy.png", width: 50%), caption: [
A entropia para determinando pixel é calculada a partir de sua vizinhança, refletindo a quantidade de incerteza na distribuição do valor do pixel de acordo com o que está próximo dele na imagem. #highlight([Ref: Hamrouni et al., 2021]).]) <fig-entropy>


