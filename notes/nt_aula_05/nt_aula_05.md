041 - Resolução do desafio

Há duas formas de esticar o draw de uma sprite, sendo esses:

- "draw_sprite_stretch"
- "draw_sprite_ext"

Entretanto há uma diferença entre esses dois em como eles esticam a sprite.

"Stretch" muda o Height(H) e o Width(W) de uma sprite, o que significa que se você
for fazer H = 2 e W = 2 a sprite sairá minúscula.

"Ext" muda o "Image_Xscale" e o "Image_Yscale" de uma sprite, essas escalas funcionam
como um multiplicador, o que significa que se você for fazer Image_Xscale = 2 e 
"Image_Yscale" = 2 a sprite dobrará de tamanho em comparação com o tamanho normal da sprite
(o tamanho normal da sprite sendo baseada no tamanho do canvas da sprite)

//////////////////////////////////////////////////////////////////////////////////////////

042 - Começando a tela inicial do jogo

Sequencias são basicamente um jeito de criar animações
no gamemaker de forma bem prática.

//////////////////////////////////////////////////////////////////////////////////////////

043 - Introdução a sequences

A parte de baixo de uma sequence (onde está o dope sheet e o track panel) é a timeline,
é o que eu uso para poder editar o tempo da sequência, servindo como a animação de fato tipo
o que ela vai fazer no começo dela, no meio, no final.

Na parte de cima está um visualizador da animação, 
no canto superior esquerdo do quadro branco (canvas) você consegue ver o nome e o tamanho dela.

No canto superior direito da tela do visualizador você pode ver um botão com um quadrado branco
chamado "Toggle canvas frame", no botão a direita está o "canvas frame settings" que permite
modificar o canvas e ver suas configurações

Nas sequences o Origin X e Origin Y, que vêem como 0 por padrão, fazem o ponto de origem do canvas
ser no centro dele, que é diferente de como coordenadas de origin 0 tendem a ser no gamemaker
onde 00 é o canto superior esquerdo (tome como exemplo as rooms).

Logo caso você queira fazer um
sprite origin para o lado direito inteiro do canvas você pega o tamanho do canvas e divide pela metade.
Caso queira fazer uma sprite origin para o lado esquerdo você coloca o mesmo valor anterior (metade)
e torna ela em um valor negativo.

O exemplo acima serve para o origin X, mas a mesma lógica é aplicada para o origin Y.

(HÁ UMA COISA MUITO IMPORTANTE A LEVAR EM CONSIDERAÇÃO, O GAMEMAKER SÓ CONSIDERA COMO SEQUÊNCIA O
QUE ESTIVER PREENCHENDO O CANVAS, LOGO ORIGINS EM ESPAÇOS VAZIOS SÃO DESCONSIDERADOS)

Para resolver esse problema basta colocar uma sprite de "background" que tenha o tamanho do canvas
e depois deixar esse sprite transparente para então os problemas de origin serem resolvidos.

As camadas que a gente usa para colocar sequências são asset layers,
a mesma layer para colocar sprites

//////////////////////////////////////////////////////////////////////////////////////////

044 - Criando a sequence inicial

Quando for colocar textos em sequences é possível dar efeitos especiais neles através do SDF Effects

Há uma opção chamada "wrap" no inspector de textos do sequence, ela permite alinhar textos e espaçar
caracteres, porém não é mais possível esticar textos

/////////////////////////////////////////////////////////////////////////////////////////////

045 - Criando a animação do texto

A barra amarela mostra onde que estou na timeline

Há dois "60", um na esquerda e outro na direita, o da esquerda é FPS 
enquanto o da direita é a duração da animação (por exemplo se o número a esquerda está como 60 fps
e eu quero uma animação de dois segundos então o número na direita deve ser 120)

Para a esquerda do fps terá um botão com um símbolo de + chamado record key, ele que será
utilizado para animações, também tem um botão para remover keys

Você pode ver as propriedades de cada key ao por a barra amarela em cima delas

/////////////////////////////////////////////////////////////////////////////////////////////

046 - Iniciando os botões

Nine Slice funciona melhor se os valores de left forem iguais aos valores de right
e se os valores de top forem iguais aos valores de bottom.

Atividade:
- Fazer o botão se desenhar
- Fazer uma fonte para o botão
- Fazer o botão desenhar o texto dele
- Use a fonte no texto do botão

/////////////////////////////////////////////////////////////////////////////////////////////

047 - Resolução da atividade

No alinhamento horizontal de um draw (draw_set_halign): 
- "0" é esquerda
- "1" é centro
- "2" é direita

No alinhamento vertical de um draw (draw_set_valign): 
- "0" é em cima
- "1" é meio
- "2" é em baixo

Para resetar um draw_set basta colocar o valor como "-1".

Atividade: faça com que o draw set font use a variável "fonte" que foi criada no variable definition

/////////////////////////////////////////////////////////////////////////////////////////////

049 - Iniciando o efeito do botão

Para multiplicar um valor por uma porcentagem basta apenas usar números quebrados.

Se eu quiser adicionar o valor a uma porcentagem eu aumento o valor com o número quebrado 
(por exemplo se quero aumentar 20% eu faço valor * 1.2, já que 1 é o valor normal 100%
e 0.2 é o que serve como os 20% a mais)

Se eu quiser subtrair o valor a uma porcentagem eu diminuo o valor e o torno em um número quebrado
(por exemplo se quero subtrair 20% eu faço valor * 0.8, já que 1 - 0.2 é 0.8)

Atividade: diminuir a escala Y em 30%

/////////////////////////////////////////////////////////////////////////////////////////////

050 - Melhorando o efeito do botão

Atividade: quando eu clicar no botão ele vai ter o efeito inverso do efeito de passar o mouse por cima.

//////////////////////////////////////////////////////////////////////////////////////////

FIM DAS AULAS, AS PRÓXIMAS AULAS ESTARÃO NO DOCUMENTO "nt_aula_06"