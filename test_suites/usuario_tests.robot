*** Settings ***
Resource    ../resources/usuario_keywords.robot
Resource    ../resources/common.robot
Resource    ../variables/env_variables.robot
Library    DateTime

*** Test Cases ***
TC01 Cadastro de usuário com dados válidos
    ${timestamp}=    Get Current Date    result_format=%Y%m%d%H%M%S
    ${unique_email}=    Set Variable    user${timestamp}@test.com
    ${payload}=    Create Dictionary    nome=Test User    email=${unique_email}    password=12345    administrador=false
    ${resp}=    Create User    ${payload}
    Should Be Status    ${resp}    201
    ${body}=    Get Json Body    ${resp}
    Dictionary Should Contain Key    ${body}    _id

TC02 Cadastro com e-mail já existente
    ${payload}=    Create Dictionary    nome=Test User    email=carlos@exemplo.com    password=12345    administrador=false
    ${resp}=    Create User    ${payload}
    Should Be Status    ${resp}    400
    ${body}=    Get Json Body    ${resp}
    Should Contain    ${body}[message]    já está sendo usado

TC03 Cadastro com e-mail de provedor bloqueado (Gmail)
    ${payload}=    Create Dictionary    nome=Test User    email=test@gmail.com    password=12345    administrador=false
    ${resp}=    Create User    ${payload}
    Should Be Status    ${resp}    400
    ${body}=    Get Json Body    ${resp}
    Should Contain    ${body}[message]    não é permitido

TC04 Cadastro com senha inválida (menos de 5 caracteres)
    ${timestamp}=    Get Current Date    result_format=%Y%m%d%H%M%S
    ${unique_email}=    Set Variable    user${timestamp}@test.com
    ${payload}=    Create Dictionary    nome=Test User    email=${unique_email}    password=123    administrador=false
    ${resp}=    Create User    ${payload}
    Should Be Status    ${resp}    400
    ${body}=    Get Json Body    ${resp}
    Should Contain    ${body}[password]    pelo menos

TC10 Cadastro com senha no limite mínimo (5 caracteres)
    ${timestamp}=    Get Current Date    result_format=%Y%m%d%H%M%S
    ${unique_email}=    Set Variable    user${timestamp}@test.com
    ${payload}=    Create Dictionary    nome=Test User    email=${unique_email}    password=12345    administrador=false
    ${resp}=    Create User    ${payload}
    Should Be Status    ${resp}    201

TC11 Cadastro com senha no limite máximo (10 caracteres)
    ${timestamp}=    Get Current Date    result_format=%Y%m%d%H%M%S
    ${unique_email}=    Set Variable    user${timestamp}@test.com
    ${payload}=    Create Dictionary    nome=Test User    email=${unique_email}    password=1234567890    administrador=false
    ${resp}=    Create User    ${payload}
    Should Be Status    ${resp}    201

TC12 Cadastro com senha acima do limite (11 caracteres)
    ${timestamp}=    Get Current Date    result_format=%Y%m%d%H%M%S
    ${unique_email}=    Set Variable    user${timestamp}@test.com
    ${payload}=    Create Dictionary    nome=Test User    email=${unique_email}    password=12345678901    administrador=false
    ${resp}=    Create User    ${payload}
    Should Be Status    ${resp}    400
    ${body}=    Get Json Body    ${resp}
    Should Contain    ${body}[password]    no máximo
