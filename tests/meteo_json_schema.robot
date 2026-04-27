*** Settings ***
Resource    ../resources/api_weather.resource
Resource    ../resources/json_validator.resource

Suite Setup    Run Keywords
...    Create Weather Session
...    AND    Load Schema
Suite Teardown    Delete All Sessions


*** Variables ***
${SCHEMA_PATH}    data/schemas/current_weather_schema.json
${LAT_LYON}        45.7640
${LON_LYON}        4.8357
${SCHEMA}    ${None}

*** Test Cases ***
Paris Forecast Response Should Match Json Schema
    [Documentation]    Validates Paris API response structure against the WMO JSON schema.
    ${response} =    Get Current Weather    ${LAT_PARIS}    ${LON_PARIS}
    Should Be Equal As Integers    ${response.status_code}    200
    VAR    ${body}    ${response.json()}
    Response Body Should Match Schema    ${body}    ${SCHEMA}

Lyon Forecast Response Should Match Json Schema
    [Documentation]    ...
    ${response} =    Get Current Weather    ${LAT_LYON}    ${LON_LYON}
    Should Be Equal As Integers    ${response.status_code}    200
    VAR    ${body}    ${response.json()}
    Response Body Should Match Schema    ${body}    ${SCHEMA}


*** Keywords ***
Load Schema
    [Documentation]    Loads the JSON schema once for the entire suite.
    ${loaded} =    Load JSON Schema    ${SCHEMA_PATH}
    VAR    ${SCHEMA}    ${loaded}    scope=SUITE
