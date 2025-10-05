*** Settings ***
Resource    resources/usuario_keywords.robot
Resource    resources/login_keywords.robot
Resource    resources/common.robot
Resource    variables/env_variables.robot

*** Test Cases ***
Debug API
    # Testar GET primeiro
    ${resp}=    GET    ${BASE_URL}/usuarios
    Log    GET /usuarios: ${resp.status_code} - ${resp.text}
    
    # Testar POST com dados diferentes
    ${user1}=    Create Dictionary    nome=Test User    email=test@example.com    password=123456    administrador=${False}
    ${resp1}=    POST    ${BASE_URL}/usuarios    json=${user1}    expected_status=any
    Log    POST user1: ${resp1.status_code} - ${resp1.text}
    
    # Testar com dados mais simples
    ${user2}=    Create Dictionary    nome=Simple User    email=simple@test.com    password=pass123
    ${resp2}=    POST    ${BASE_URL}/usuarios    json=${user2}    expected_status=any
    Log    POST user2: ${resp2.status_code} - ${resp2.text}
    
    # Testar com string JSON
    ${json_string}=    Set Variable    {"nome": "String User", "email": "string@test.com", "password": "stringpass"}
    ${headers}=    Create Dictionary    Content-Type=application/json
    ${resp3}=    POST    ${BASE_URL}/usuarios    data=${json_string}    headers=${headers}    expected_status=any
    Log    POST user3: ${resp3.status_code} - ${resp3.text}