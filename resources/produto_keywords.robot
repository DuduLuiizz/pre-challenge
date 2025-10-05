*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource   common.robot

*** Keywords ***
Create Product
    [Arguments]    ${payload}    ${token}=${EMPTY}
    ${headers}=    Create Dictionary    Content-Type=application/json    Accept=application/json
    Run Keyword If    '${token}' != '${EMPTY}'    Set To Dictionary    ${headers}    Authorization=${token}
    ${resp}=    POST    ${BASE_URL}/produtos    json=${payload}    headers=${headers}    expected_status=any
    RETURN    ${resp}

Get Product By ID
    [Arguments]    ${product_id}
    ${headers}=    Create Dictionary    Accept=application/json
    ${resp}=    GET    ${BASE_URL}/produtos/${product_id}    headers=${headers}    expected_status=any
    RETURN    ${resp}

Delete Product
    [Arguments]    ${product_id}    ${token}=${EMPTY}
    ${headers}=    Create Dictionary    Accept=application/json
    Run Keyword If    '${token}' != '${EMPTY}'    Set To Dictionary    ${headers}    Authorization=${token}
    ${resp}=    DELETE    ${BASE_URL}/produtos/${product_id}    headers=${headers}    expected_status=any
    RETURN    ${resp}