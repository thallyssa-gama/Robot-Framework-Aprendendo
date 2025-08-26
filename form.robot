*** Settings ***
Library   SeleniumLibrary


*** Variables ***
#Locator
${input_name}                        //input[@id="firstName"]
${input_lastname}                    //*[@id="lastName"]
${input_email}                       //input[@id="userEmail"]
${label_gender_female}               //*[@id="genterWrapper"]/div[2]/div[2]/label       
${input_mobile}                      //input[@id="userNumber"] 
${input_dateOfBirth}                 //*[@id="dateOfBirthInput"]
${div_dateOfBirth}                   //*[@id="dateOfBirth"]/div[2]/div[2]/div/div/div[2]/div[2]/div[3]/div[6]
${campo_fora_data}                   //*[@id="dateOfBirth-label"]
${input_hobbies_music}               //*[@id="hobbiesWrapper"]/div[2]/div[3]/label
${textarea_address}                  //textarea[@id="currentAddress"]
${button_submit}                     //button[@id="submit"]
${pop_up_sucesso_submissao}          //*[@id="example-modal-sizes-title-lg"] 

#Navegador
${browser}                           https://demoqa.com/automation-practice-form

#Dados do Formulario
${name}                              Thallyssa
${lastname}                          Gama
${email}                             teste@gmail.com
${mobile}                            85745288365
${address}                           xxxxxxxxxxxxxx



*** Keywords ***
Dado que estou na funcionalidade Practice Form
     Open Browser       ${browser}     chrome 
     Maximize Browser Window

Quando preencho o formulário     
     Input Text       ${input_name}                      ${name}
     Input Text       ${input_lastname}                  ${lastname}
     Input Text       ${input_email}                     ${email}
     Click Element    ${label_gender_female}
     Input Text       ${input_mobile}                    ${mobile}
     Click Element    ${input_dateOfBirth}
     Click Element    ${div_dateOfBirth}
     Click Element    ${campo_fora_data}
     Click Element    ${input_hobbies_music}
     Input Text       ${textarea_address}                ${address}
     

E submeto
    Wait Until Element Is Visible   ${button_submit}
    Scroll Element Into View    ${button_submit} 
    Sleep    10s
    Click Element    ${button_submit} 


Então é apresentado uma box com os dados submetidos
      Wait Until Element Is Visible    ${pop_up_sucesso_submissao} 

Quando não preencho o formulário
     Element Should Be Visible   ${input_name}

Então não consigo submeter o formulário 
     Element Should Be Visible    ${input_mobile}


*** Test Cases *** 
Cenário 1: Preencher formulário
     [Tags]    happy_path  
     Dado que estou na funcionalidade Practice Form
     Quando preencho o formulário
     E submeto
     Então é apresentado uma box com os dados submetidos

Cenário 2: Submeter formulário sem preechimento  
     [Tags]    non_happy_path  
     Dado que estou na funcionalidade Practice Form
     Quando não preencho o formulário
     E submeto
     Então não consigo submeter o formulário 
     
