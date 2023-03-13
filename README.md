# Tiago Rodrigues - 22004242
## Sreenshots Principais da APP
Dashboard

<img width="425" alt="dashBoard" src="https://user-images.githubusercontent.com/79157915/224773595-986b2f20-b35b-4373-96b8-7280b7b95624.png">

Listagem de Registos

![Listagem](https://user-images.githubusercontent.com/79157915/224774104-d48baa2c-8665-4cb8-ae3a-9e043ef226c1.png)

Registar

![Registar](https://user-images.githubusercontent.com/79157915/224774530-49c09b30-a5f9-452c-b5b0-ddf1a2c43a75.png)

DashBoard - Visualizar Evento no dia 20 ( exemplo de um dia ao selecionar no calendario em cima)

![calendario 20](https://user-images.githubusercontent.com/79157915/224774768-8dd80c6a-bb60-41d3-8954-edfd65574800.png)

Editar Registo

![ScreenEditarRegisto](https://user-images.githubusercontent.com/79157915/224775693-d4aa136a-bda9-492a-a0f2-0c9094497cf1.png)

Consultar Registo

## Identificacao das Funcionalidades
Foi possivel realizar todas as funcionalidades identificadas pela grelha de avaliacoes apenas contenho uma forma diferente ilustras as proximas avaliacoes dentro dos 7 dias utilizando um widget calendario que permite selecionar o dia e visualizar as avaliacoes que terei desse mesmo dia tendo os fim de semanas com uma cor diferente dos dias normais presentes no calendario. Mais a frente entenderá que as avaliacoes durante o dia estaram diferentes entre si pela identificacao dos dados e por sua vez estara por ordem crescente. Passo a demonstrar e citar as funcionalidades implementadas por screenshots e explicando o codigo que foi implementado.

DashBoard - 
É possivel visualizar os dados das medias dos proximos 7 dias e dos 14 dias aonde o meu codigo contem duas funcoes para extrar duas listas que identifiquem registos de avaliacoes dentro de 7 dias e 14 dias atraves de funcoes isBefore() e isAfter() em relacao ao dia registo e o dia atual atraves do DateTime.now() nao esquecendo que conta tambem a hora registada pois o DateTime implenta a juncao de data e hora.
Através do Calendario é permitido o utilizador visualizar avaliacoes que ira conter no dia selecionado sendo por defeito que o dia "default" seja o dia atual atraves do widget CalendarTime e da funcao que obtem os registos do dia selecionado. Alem disso sera possivel o utilizador ter 
uma nocao quantas avaliacoes tem em cada dia pois o widget conta o numero de eventos registados e ilustra atraves do desenho de uma bola abaixo do dia relacionado sendo que caso seja mais 1 evento terá um maior numero de bolas.

![Captura de ecrã 2023-03-13, às 17 30 22](https://user-images.githubusercontent.com/79157915/224781254-b4cfeafa-6562-4cbc-97df-913aa4ffb64f.png)

Lista de Avaliacoes-
Neste ecrã é possivel editar e apagar os registos de avaliacoes atraves do botoes editar e eliminar representado por icones percetiveis como tambem é possivel eliminar um registo de avaliacao pelo um swipe da direita para esquerda. 

![Listagem](https://user-images.githubusercontent.com/79157915/224774104-d48baa2c-8665-4cb8-ae3a-9e043ef226c1.png)

Caso o utilizador escolha editar será direcionado para uma pagina sendo possivel editar os uma vez ja registados mostrando os dados anteriormente preenchidos para que o utilizador nao escrever de novo e para submeter tera de carregar no botao editar e será direcionado para a pagina listagem de novo.

![ScreenEditarRegisto](https://user-images.githubusercontent.com/79157915/224775693-d4aa136a-bda9-492a-a0f2-0c9094497cf1.png)

Caso o utilizador tente apagar ou editar o registo de avaliacao recebera uma mensagem avisar que nao consegue alterar nem apagar um registo que passou da data atual apenas futuras. Foi desativado swipe de apagar avaliacoes pela mesma razao anteriomente referida.

Foi implementada um pop-up para eliminacao de registos de avaliacoes por cumprir com boas regras da cadeira de IHM uma vez que essa operacão é critica perante a nossa APP. Para apagar devera confirmar no botao confirmar e caso queria cancelar basta carregar no botao cancelar.

É possivel visualizar os detalhes de um registo atraves do toque por cima da "carta" do registo ou entao carregar no icone "tres pontos" a direita do titulo do registo de aviliacao.






Mensagem Alteração Indisponivel

![erroEditar](https://user-images.githubusercontent.com/79157915/224775042-719991f7-a453-4646-a457-ed65ea101ec6.png)

Mensagem Eliminação Indisponivel

![ErroEliminar](https://user-images.githubusercontent.com/79157915/224775204-d8584b54-ddcb-4cad-86de-f99a3c628da2.png)

