*** Settings ***
Resource    resources/usuario_keywords.robot
Resource    resources/common.robot
Resource    variables/env_variables.robot

*** Test Cases ***
Criar Usuários de Teste
    [Documentation]    Cria os usuários necessários para os testes de login
    
    # Usuário para login válido
    ${user1}=    Create Dictionary    nome=Carlos Freitas    email=carlos@exemplo.com    password=ABC123    administrador=${True}
    ${resp1}=    Create User    ${user1}
    Log    User carlos@exemplo.com: ${resp1.status_code}
    
    # Usuário para teste de senha mínima
    ${user2}=    Create Dictionary    nome=Ana Silva    email=ana@teste.com    password=12345    administrador=${False}
    ${resp2}=    Create User    ${user2}
    Log    User ana@teste.com: ${resp2.status_code}
    
    # Usuário para teste de senha máxima
    ${user3}=    Create Dictionary    nome=Marcos Santos    email=marcos@teste.com    password=1234567890    administrador=${False}
    ${resp3}=    Create User    ${user3}
    Log    User marcos@teste.com: ${resp3.status_code}
    
    Log    Usuários criados com sucesso!