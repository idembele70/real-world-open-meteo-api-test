*** Settings ***
Library             Collections
Library             DataDriver    file=../data/cities.csv    dialect=excel

Resource            ../resources/api_weather.resource
Resource            ../resources/weather_code_validator.resource

Suite Setup         Create Weather Session
Suite Teardown      Delete All Sessions
Test Template       Validate City Forecast


*** Test Cases ***
Forecast Should Be Valid For ${city}    Default city    Default latitude    Default longitude    99
    [Documentation]    Data-driven test - one execution per row in cities.csv.


*** Keywords ***
Validate City Forecast
    # [Documentation]    ...
    [Arguments]    ${city}    ${latitude}    ${longitude}    ${wmo_max_code}
    ${response} =    Get Current Weather
    ...    latitude=${latitude}
    ...    longitude=${longitude}
    Should Be Equal As Integers    ${response.status_code}    200
    VAR    ${body}    ${response.json()}
    Dictionary Should Contain Key    ${body}    current_weather
    Dictionary Should Contain Key    ${body}[current_weather]    temperature
    Dictionary Should Contain Key    ${body}[current_weather]    windspeed
    Dictionary Should Contain Key    ${body}[current_weather]    weathercode
    VAR    ${weathercode}    ${body}[current_weather][weathercode]
    Weathercode Should Be In WMO Range    ${weathercode}    ${wmo_max_code}
