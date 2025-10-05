*** Settings ***
Resource    resources/usuario_keywords.robot
Resource    resources/login_keywords.robot
Resource    resources/common.robot
Resource    variables/env_variables.robot

*** Test Cases ***
Test API Connection
    ${resp}=    GET    ${BASE_URL}/usuarios
    Log    API Response: ${resp.status_code}
    Should Be Equal As Integers    ${resp.status_code}    200

Test Create User
    ${user}=    Create Dictionary    nome=Test User    email=testuser@test.com    password=123456    administrador=${False}
    ${resp}=    Create User    ${user}
    Log    Create User Response: ${resp.status_code} - ${resp.text}
    Should Be Equal As Integers    ${resp.status_code}    201

Test Login After Create
    ${user}=    Create Dictionary    nome=Login Test    email=logintest@test.com    password=123456    administrador=${False}
    ${create_resp}=    Create User    ${user}
    Log    Create Response: ${create_resp.status_code}
    
    ${login}=    Create Dictionary    email=logintest@test.com    password=123456
    ${login_resp}=    Login User    ${login}
    Log    Login Response: ${login_resp.status_code} - ${login_resp.text}
    Should Be Equal As Integers    ${login_resp.status_code}    200