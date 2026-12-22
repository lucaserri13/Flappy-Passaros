--> 031 - Resolução do desafio

Lembre-se que variáveis podem ter "_" no nome, incluindo variáveis temporárias.

Exemplo: 
pontos_necessarios = ''';
var _pontos_necessarios = "";

//////////////////////////////////////////////////////////////////////////////////////////

--> 032 - Aumentando a dificuldade do jogo

Próxima atividade, resetar as fases
e destruir as instâncias de obstáculos quando saírem da tela.

//////////////////////////////////////////////////////////////////////////////////////////

--> 033 - Resetando o level e destruindo os obstaculos

Nós vamos fazer um sistema de coletáveis, para isso será feito:

- variável global dos coletáveis 
- sprite dos coletáveis 
- exibir a quantidade de coletáveis na tela 
- criar o objeto coletável
- fazer ele ir para a esquerda

//////////////////////////////////////////////////////////////////////////////////////////

--> 034 - Resolução da atividade.

É possível inverter a imagem de uma sprite indo no editor de sprites dela,
clicando no botão "image" e depois clicar em mirror para x ou flip para y

//////////////////////////////////////////////////////////////////////////////////////////

--> 035 - Destruindo o coletável

Quando você está no evento de colisão a instância com quem você colidiu
fica salva na palavra "other"

//////////////////////////////////////////////////////////////////////////////////////////

--> 036 - Efeito de coleta do coletável

A layer na qual uma instância específica está localizada
é salva em uma variável chamada "layer"

Se você for fazer algo crescer em mesma proporção você pode fazer "image_xscale += 0.1"
e em seguida fazer "image_yscale = image_xscale"

(PARA IMAGE_YSCALE É APENAS = E NÃO +=)

Lerp vai aproximar dois valores, 
ela vai ver qual é o primeiro valor, e qual é o segundo valor

(sendo o segundo valor o valor no qual você quer que o primeiro valor chegue)

O terceiro valor é valor do utilizado para determinar o quanto que, de pouco em pouco,
o primeiro valor vai se aproximando do segundo

Ele utiliza porcentagem, sendo por exemplo: 

- 0 = 0% 
- 0.5 = 50%
- 1 = 100%
- 1.5 = 150%

//////////////////////////////////////////////////////////////////////////////////////////

--> 037 - Introdução ao lerp

Lerp é uma função de aproximação, 
ele vai pegar um valor e vai aproximar de outro valor de uma porcentagem

Digamos que valor 1 = 0 e quero aproximar ele do valor 2 que é 10
Aí tenho minha porcentagem de 10% 
O lerp vai ver qual é a diferença entre os dois valores (a diferença é 10)
E depois irá ver que valor corresponde a uma porcentagem específica dessa diferença
Nesse caso a porcentagem é 10%, e 10% de 10 é 1, logo ele retornará 1

Ele serve para suavizar a aproximação de um valor com outro, 
isso é principalmente útil se um dos valores constantemente muda com cada lerp

Exemplo em step event: image_index = lerp(image_index, 0, 0.1)
A cada frame o valor de image_index muda e isso afeta o lerp no próximo frame também

//////////////////////////////////////////////////////////////////////////////////////////

--> 038 - Finalizando o efeito do coletável

Caso vá utilizar um condicional afetado por lerp sempre utilize um número próximo
do valor esperado na condição, já que como o lerp se aproxima de pouco em pouco de um valor
ele pode muitas vezes não chegar em dito valor.

Por exemplo, se eu fizer um condicional para caso algo tenha um valor 0 mas o valor
a chegar no 0 é afetado por lerp o condicional deve ser adaptado a um valor próximo de 0.

Logo ao invés de fazer "valor <= 0" é bom fazer "valor <= 0.1" porque assim você
tem maiores chances de prevenir o lerp de não atingir a condição.

Por acaso fiz sentido? Na prática você vai ver...

Atividade para próxima aula: gerar automaticamente o coletável
(já fiz faz tempo kkkk)

//////////////////////////////////////////////////////////////////////////////////////////

--> 039 - Resolução da atividade

Caso acabe os alarmes de um objeto (você criar todos os eventos de alarme disponíveis)
você ainda pode fazer alarmes através de código.

Próxima atividade: fazer o background mover mais rápido com cada level
(também já fiz)

//////////////////////////////////////////////////////////////////////////////////////////

--> 040 - Resolução do desafio

Próximo desafio: fazer o ícone dos coletáveis nas infos do canto superior esquerdo

//////////////////////////////////////////////////////////////////////////////////////////

FIM DAS AULAS, AS PRÓXIMAS AULAS ESTARÃO NO DOCUMENTO "nt_aula_05"