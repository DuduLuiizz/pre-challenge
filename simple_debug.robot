*** Settings ***
Library    RequestsLibrary
Resource   variables/env_variables.robot

*** Test Cases ***
Simple Debug
    ${user}=    Create Dictionary    nome=Test    email=test@test.com    password=123456
    ${resp}=    POST    ${BASE_URL}/usuarios    json=${user}    expected_status=any
    Log To Console    Status: ${resp.status_code}
    Log To Console    Response: ${resp.text}
    Log To Console    Headers: ${resp.headers}