*** Settings ***
Library      SeleniumLibrary


*** Variables ***
#Dados do teste
${NomedaMusica}       Diego e Victor Hugo - Tubarões 

#Variáveis de configuração
${URL}    https://www.youtube.com/
${Browser}   chrome

#Elementos 
${input_Pesquisa}    //input[@class="ytSearchboxComponentInput yt-searchbox-input title"]
${button_Pesquisa}   //button[@class="ytSearchboxComponentSearchButton"]
${Primeiro}          //yt-formatted-string[@class="style-scope ytd-video-renderer"]

*** Keywords ***
Dado que acesso o site youtube
    Open Browser    ${URL}   ${Browser}
    Sleep    3s


Quando digito o nome da música 
    Input Text    ${input_Pesquisa}    ${NomedaMusica} 


E clico no botão buscar
    Click Element    ${button_Pesquisa}

E clico na primeira opção da lista 
    Wait Until Element Is Visible    ${Primeiro}
    Click Element    ${Primeiro}  



Então o vídeo é executado 
    Sleep    20s
    Close Browser

*** Test Cases ***
Cenário 1: Executar vídeo no site do youtube
   Dado que acesso o site youtube
   Quando digito o nome da música 
   E clico no botão buscar
   E clico na primeira opção da lista   
   Então o vídeo é executado