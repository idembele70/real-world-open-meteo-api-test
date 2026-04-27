*** Settings ***
Resource    ../resources/auth.resource

Suite Setup    Initialize Authenticated Suite
Suite Teardown    Delete All Sessions


*** Variables ***
${LAT_PARIS}    48.8566
${LON_PARIS}    2.3522


*** Test Cases ***
Authenticated Request Should Return 200
    [Documentation]    ...
    ${response} =        Get Authenticated Forecast    ${LAT_PARIS}    ${LON_PARIS}
    Log    ${response}
    Should Be Equal As Integers    ${response.status_code}    200


*** Keywords ***
Initialize Authenticated Suite
    [Documentation]    Loads token and creates authenticated session. Token never logged.
    ${token} =    Load API Token
    &{headers} =    Create Dictionary    Authorization=Bearer ${token}
    Create Authenticated Session    headers=${headers}

Get Authenticated Forecast
    [Documentation]    Performs authenticated GET on forecast endpoint.
    [Arguments]    ${latitude}    ${longitude}
    ${params} =    Create Dictionary
    ...    latitude=${latitude}
    ...    longitude=${longitude}
    ...    current_weather=true
    ${response} =    GET On Session
    ...    alias=auth_session
    ...    url=/v1/forecast
    ...    params=${params}
    ...    expected_status=any
    RETURN    ${response}