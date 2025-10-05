*** Settings ***
Library    JSONLibrary
Library    OperatingSystem
Library    Collections
Library    BuiltIn

*** Keywords ***
Load JSON From File
    [Arguments]    ${file_path}
    ${content}=    Get File    ${file_path}
    ${json}=    Convert String To Json    ${content}
    RETURN     ${json}

Should Be Status
    [Arguments]    ${resp}    ${expected_status}
    Should Be Equal As Integers    ${resp.status_code}    ${expected_status}

Get Json Body
    [Arguments]    ${resp}
    ${body}=    Convert String To Json    ${resp.content}
    RETURN     ${body}
