*** Settings ***
Resource    resources/usuario_keywords.robot
Resource    resources/login_keywords.robot
Resource    resources/common.robot
Resource    variables/env_variables.robot

*** Test Cases ***
Debug User Creation
    # Criar usuário
    ${user}=    Create Dictionary    nome=Test User    email=test@debug.com    password=123456    administrador=${False}
    ${resp}=    Create User    ${user}
    Log    Create User Response: ${resp.status_code} - ${resp.text}
    
    # Tentar login
    ${login}=    Create Dictionary    email=test@debug.com    password=123456
    ${login_resp}=    Login User    ${login}
    Log    Login Response: ${login_resp.status_code} - ${login_resp.text}