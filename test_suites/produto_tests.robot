*** Settings ***
Resource    ../resources/produto_keywords.robot
Resource    ../resources/carrinho_keywords.robot
Resource    ../resources/login_keywords.robot
Resource    ../resources/usuario_keywords.robot
Resource    ../resources/common.robot
Resource    ../variables/env_variables.robot
Library    DateTime

*** Variables ***
${PRODUTO_ID}    ${EMPTY}
${AUTH_TOKEN}    ${EMPTY}

*** Test Cases ***
TC01 Criar produto válido
    # Fazer login com usuário administrador já criado
    ${login_payload}=    common.Load JSON From File    ${EXECDIR}/data/login/login_senha_max.json
    ${login_resp}=    Login User    ${login_payload}
    Should Be Status    ${login_resp}    200
    ${login_body}=    Get Json Body    ${login_resp}
    ${token}=    Set Variable    Bearer ${login_body}[authorization]
    Set Test Variable    ${AUTH_TOKEN}    ${token}
    
    # Criar produto
    ${payload}=    common.Load JSON From File    ${EXECDIR}/data/produtos/produto_valido.json
    ${resp}=    Create Product    ${payload}    ${token}
    Should Be Status    ${resp}    201
    ${body}=    Get Json Body    ${resp}
    Dictionary Should Contain Key    ${body}    _id
    Set Test Variable    ${PRODUTO_ID}    ${body}[_id]

TC02 Criar produto duplicado
    ${payload}=    common.Load JSON From File    ${EXECDIR}/data/produtos/produto_valido.json
    ${resp}=    Create Product    ${payload}    ${AUTH_TOKEN}
    Should Be Status    ${resp}    400
    ${body}=    Get Json Body    ${resp}
    Should Be Equal    ${body}[message]    Já existe produto com esse nome

TC03 Criar produto sem token
    ${payload}=    common.Load JSON From File    ${EXECDIR}/data/produtos/produto_valido.json
    ${resp}=    Create Product    ${payload}
    Should Be Status    ${resp}    401
    ${body}=    Get Json Body    ${resp}
    Should Be Equal    ${body}[message]    Token de acesso ausente, inválido, expirado ou usuário do token não existe mais

TC05 Consultar produto existente
    ${resp}=    Get Product By ID    ${PRODUTO_ID}
    Should Be Status    ${resp}    200
    ${body}=    Get Json Body    ${resp}
    Should Be Equal    ${body}[_id]    ${PRODUTO_ID}

TC09 Excluir produto válido
    ${resp}=    Delete Product    ${PRODUTO_ID}    ${AUTH_TOKEN}
    Should Be Status    ${resp}    200
    ${body}=    Get Json Body    ${resp}
    Should Be Equal    ${body}[message]    Registro excluído com sucesso

TC11 Criar carrinho válido
    ${payload}=    common.Load JSON From File    ${EXECDIR}/data/carrinhos/carrinho_valido.json
    ${resp}=    Create Cart    ${payload}    ${AUTH_TOKEN}
    Should Be Status    ${resp}    201
    ${body}=    Get Json Body    ${resp}
    Dictionary Should Contain Key    ${body}    _id

TC12 Criar carrinho com produto duplicado
    ${produto1}=    Create Dictionary    idProduto=${PRODUTO_ID}    quantidade=1
    ${produto2}=    Create Dictionary    idProduto=${PRODUTO_ID}    quantidade=2
    ${produtos}=    Create List    ${produto1}    ${produto2}
    ${payload}=    Create Dictionary    produtos=${produtos}
    ${resp}=    Create Cart    ${payload}    ${AUTH_TOKEN}
    Should Be Status    ${resp}    400
    ${body}=    Get Json Body    ${resp}
    Should Contain    ${body}[message]    Não é permitido possuir produto duplicado

TC13 Criar carrinho sem token
    ${payload}=    common.Load JSON From File    ${EXECDIR}/data/carrinhos/carrinho_valido.json
    ${resp}=    Create Cart    ${payload}
    Should Be Status    ${resp}    401
    ${body}=    Get Json Body    ${resp}
    Should Be Equal    ${body}[message]    Token de acesso ausente, inválido, expirado ou usuário do token não existe mais