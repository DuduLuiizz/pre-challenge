*** Settings ***
Resource    ../resources/login_keywords.robot
Resource    ../resources/usuario_keywords.robot
Resource    ../resources/common.robot
Resource    ../variables/env_variables.robot
Library    DateTime
# Suite Setup    Setup Test Users  # Desabilitado - criar usuários manualmente quando necessário

*** Test Cases ***
TC01 Login com credenciais válidas
    ${payload}=    common.Load JSON From File    ${EXECDIR}/data/login/login_valido.json
    ${resp}=    Login User    ${payload}
    Should Be Status    ${resp}    200
    ${body}=    Get Json Body    ${resp}
    Dictionary Should Contain Key    ${body}    authorization

TC02 Login com senha incorreta
    ${payload}=    common.Load JSON From File    ${EXECDIR}/data/login/login_senha_errada.json
    ${resp}=    Login User    ${payload}
    Should Be Status    ${resp}    401
    ${body}=    Get Json Body    ${resp}
    Should Be Equal    ${body}[message]    Email e/ou senha inválidos


TC03 Login com usuário inexistente
    ${payload}=    common.Load JSON From File    ${EXECDIR}/data/login/login_usuario_inexistente.json
    ${resp}=    Login User    ${payload}
    Should Be Status    ${resp}    401

TC04 Login com e-mail de provedor bloqueado
    ${payload}=    common.Load JSON From File    ${EXECDIR}/data/login/login_email_gmail.json
    ${resp}=    Login User    ${payload}
    Should Be Status    ${resp}    401

TC05 Login com campos vazios
    ${payload}=    common.Load JSON From File    ${EXECDIR}/data/login/login_campos_vazios.json
    ${resp}=    Login User    ${payload}
    Should Be Status    ${resp}    400

TC08 Criar usuário e login com senha mínima (5 caracteres)
    # Criar usuário
    ${timestamp}=    Get Current Date    result_format=%Y%m%d%H%M%S
    ${unique_email}=    Set Variable    ana${timestamp}@teste.com
    ${user}=    Create Dictionary    nome=Ana Silva    email=${unique_email}    password=12345    administrador=false
    ${resp}=    Create User    ${user}
    Should Be Status    ${resp}    201
    
    # Fazer login
    ${payload}=    Create Dictionary    email=${unique_email}    password=12345
    ${resp}=    Login User    ${payload}
    Should Be Status    ${resp}    200
    ${body}=    Get Json Body    ${resp}
    Dictionary Should Contain Key    ${body}    authorization

TC09 Criar usuário e login com senha máxima (10 caracteres)
    # Criar usuário administrador
    ${user}=    Create Dictionary    nome=Marcos Santos    email=marcos@teste.com    password=1234567890    administrador=true
    ${resp}=    Create User    ${user}
    Should Be Status    ${resp}    201
    
    # Fazer login
    ${payload}=    common.Load JSON From File    ${EXECDIR}/data/login/login_senha_max.json
    ${resp}=    Login User    ${payload}
    Should Be Status    ${resp}    200
    ${body}=    Get Json Body    ${resp}
    Dictionary Should Contain Key    ${body}    authorization

TC10 Login com senha acima do limite (11 caracteres)
    ${payload}=    common.Load JSON From File    ${EXECDIR}/data/login/login_senha_acima_limite.json
    ${resp}=    Login User    ${payload}
    Should Be Status    ${resp}    401
