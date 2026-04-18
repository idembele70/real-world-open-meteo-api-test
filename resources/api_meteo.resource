*** Settings ***
Library     RequestsLibrary


*** Variables ***
${BASE_URL}         https://vps-dc56a7e6.vps.ovh.net/open-meteo-api/
${SESSION_ALIAS}    meteo_session
${LAT_PARIS}        48.8566
${LON_PARIS}        2.3522


*** Keywords ***
Create Weather Session
    [Documentation]    initialize http session for the whole suite.
    Create Session    alias=${SESSION_ALIAS}    url=${BASE_URL}    verify=True

Get Current Weather
    [Documentation]    Make Get forecast and return the response object.
    [Arguments]    ${latitude}    ${longitude}
    VAR    &{params}
    ...    latitude=${latitude}
    ...    longitude=${longitude}
    ...    current_weather=${longitude}
    ${response}    GET On Session
    ...    alias=${SESSION_ALIAS}
    ...    url=v1/forecast
    ...    params=${params}
    ...    expected_status=any
    RETURN    ${response}
