*** Settings ***
Library             Collections
Resource            ../resources/api_weather.resource

Suite Setup         Create Weather Session
Suite Teardown      Delete All Sessions


*** Variables ***
${LATITUDE_PARIS}       ${LAT_PARIS}
${LONGITUDE_PARIS}      ${LON_PARIS}


*** Test Cases ***
Paris Weather Should Be Accessible
    [Documentation]    Validate forecast endpoint response status is 200 for paris
    ${response} =    Get Current Weather
    ...    latitude=${LATITUDE_PARIS}
    ...    longitude=${LONGITUDE_PARIS}
    Should Be Equal As Integers    ${response.status_code}    200

Response contains Mandatory Weather Fields
    [Documentation]    Validate mandatory business field are present.
    ${response} =    Get Current Weather
    ...    latitude=${LATITUDE_PARIS}
    ...    longitude=${LONGITUDE_PARIS}
    VAR    ${body}    ${response.json()}
    Dictionary Should Contain Key    ${body}    current_weather
    Dictionary Should Contain Key    ${body}[current_weather]    temperature
    Dictionary Should Contain Key    ${body}[current_weather]    windspeed
    Dictionary Should Contain Key    ${body}[current_weather]    weathercode
