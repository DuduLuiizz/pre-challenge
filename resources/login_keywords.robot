*** Settings ***
Library    RequestsLibrary
Library    BuiltIn
Resource   ../variables/env_variables.robot
Resource   common.robot
Resource   usuario_keywords.robot

*** Keywords ***
Login User
    [Arguments]    ${login_payload}
    Sleep    1s    # Add delay to avoid rate limiting
    ${resp}=    POST    ${BASE_URL}/login    json=${login_payload}    expected_status=any
    RETURN    ${resp}

Setup Test Users
    # Create valid test users for login tests
    ${user1}=    Create Dictionary    nome=Carlos Freitas    email=carlos@exemplo.com    password=ABC123    administrador=${True}
    ${user2}=    Create Dictionary    nome=Ana Silva    email=ana@teste.com    password=12345    administrador=${False}
    ${user3}=    Create Dictionary    nome=Marcos Santos    email=marcos@teste.com    password=1234567890    administrador=${False}
    
    # Create users
    ${resp1}=    Create User    ${user1}
    Log    User carlos@exemplo.com: ${resp1.status_code}
    ${resp2}=    Create User    ${user2}
    Log    User ana@teste.com: ${resp2.status_code}
    ${resp3}=    Create User    ${user3}
    Log    User marcos@teste.com: ${resp3.status_code}
