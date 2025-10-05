*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource   common.robot

*** Keywords ***
Create Cart
    [Arguments]    ${payload}    ${token}=${EMPTY}
    ${headers}=    Create Dictionary    Content-Type=application/json    Accept=application/json
    Run Keyword If    '${token}' != '${EMPTY}'    Set To Dictionary    ${headers}    Authorization=${token}
    ${resp}=    POST    ${BASE_URL}/carrinhos    json=${payload}    headers=${headers}    expected_status=any
    RETURN    ${resp}