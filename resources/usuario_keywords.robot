*** Settings ***
Library    RequestsLibrary
Resource   ../variables/env_variables.robot
Resource   common.robot

*** Keywords ***
Create User
    [Arguments]    ${user_payload}
    ${resp}=    POST    ${BASE_URL}/usuarios    json=${user_payload}    expected_status=any
    RETURN    ${resp}

Update User
    [Arguments]    ${user_id}    ${user_payload}
    ${resp}=    PUT    ${BASE_URL}/usuarios/${user_id}    json=${user_payload}
    RETURN    ${resp}

Get Users
    ${resp}=    GET    ${BASE_URL}/usuarios
    RETURN    ${resp}
