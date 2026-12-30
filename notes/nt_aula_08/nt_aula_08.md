071 - Música de fundo do jogo

Músicas Royalty-Free (Kevin Macleod):
- https://incompetech.com

Todas as músicas podem ser utilizadas, porém é necessário dar os crédito

Os créditos estão na parte de "Attribution Code", na descrição da música	

//////////////////////////////////////////////////////////////////////////////////////////

072 - Resolução do desafio

Feito

//////////////////////////////////////////////////////////////////////////////////////////

073 - Resolução da atividade

Site para criação de Efeitos Sonoros (SFX)
- https://www.bfxr.net

Versão executável para download (porém desatualizada)
- https://www.bfxr.net/v1/

//////////////////////////////////////////////////////////////////////////////////////////

074 - Melhorando o efeito do coletavel

Feito.

//////////////////////////////////////////////////////////////////////////////////////////

075 - Destruindo o coletável ao sair da tela

O "instance_destroy" possui duas coisas, o ID (lugar onde você fala qual instância
será destruída) e o execute_event_flag (que define caso você queira ou não que o
destroy event rode ao destruir a instância.

Entretanto o "Clean Up" event, apesar de agir de forma idêntica ao destroy
(roda quando a instância é destruida), ela sempre roda não importa o que,
logo você pode até negar um destroy event de rodar ao definir
o "execute_event_flag" do "instance_destroy" como false, mas o cleanup
rodará não importa se estiver false ou true

//////////////////////////////////////////////////////////////////////////////////////////

Adendo sobre filtros e efeitos

Caso os efeitos não apareçam para você basta ir no botão "Windows"
e clicar em "Prefab Library", depois clicar em "Package Manager
alí você poderá encontrar vários efeitos e instalá-los 

Você pode filtrar o que quer instalar, nesse caso efeitos visuais estariam
no filter de "IDE Prefabs"

Você só pode baixar os Prefabs um por um...

Atualmente ela não é muito boa mas será bem útil no futuro

//////////////////////////////////////////////////////////////////////////////////////////

076 - Filtros e efeitos no jogo

Você pode adicionar efeitos diretamente em uma layer ou criar uma layer de efeito

Uma layer de efeito afetará tudo abaixo dela

//////////////////////////////////////////////////////////////////////////////////////////

077 - Efeito nos inimigos

Feito

//////////////////////////////////////////////////////////////////////////////////////////

078 - Efeito de folhas

Feito

//////////////////////////////////////////////////////////////////////////////////////////

079 - Efeito de brilho

//////////////////////////////////////////////////////////////////////////////////////////

080 - Debug overlay

Você pode ver o framerate do jogo usando o código "show_debug_overlay(true)". 
Ele faz aparecer um "hudzinho" dentro do jogo que fica por cima de tudo, e nele
você pode pegar várias informações para debug, como quantos frames o jogo
está alcançando.

Efeitos podem pesar bastante no framerate, logo usar esse comando permite fazer
testes para ver que efeito pesa mais e qual não é tão impactante, permitindo
otimizar o jogo.

//////////////////////////////////////////////////////////////////////////////////////////

FIM DAS AULAS, AS PRÓXIMAS AULAS ESTARÃO NO DOCUMENTO "nt_aula_09"