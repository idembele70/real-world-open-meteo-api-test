*** Settings ***
Resource            ../resources/api_weather.resource
Resource            ../resources/json_validator.resource
Resource            ../resources/excel_reporter.resource

Suite Setup         Initialize Suite
Suite Teardown      Finalize Suite


*** Variables ***
${SCHEMA_PATH}      data/schemas/current_weather_schema.json
${SCHEMA}           ${None}
${LAT_TOULOUSE}     43.6047
${LON_TOULOUSE}     1.4442
${LAT_LYON}         45.7640
${LON_LYON}         4.8357


*** Test Cases ***
Export Paris Forecast To Excel
    [Documentation]    ...
    Export City Forecast  Paris    ${LAT_PARIS}    ${LON_PARIS}

Export Toulouse Forecast To Excel
    [Documentation]    ...
    Export City Forecast  Toulouse    ${LAT_TOULOUSE}    ${LON_TOULOUSE}

Export Lyon Forecast To Excel
    [Documentation]    ...
    Export City Forecast  Lyon    ${LAT_LYON}    ${LON_LYON}


*** Keywords ***
Initialize Suite
    [Documentation]    Creates HTTP session, loads JSON schema and initializes Excel workbook.
    Create Weather Session
    ${loaded} =    Load JSON Schema    ${SCHEMA_PATH}
    VAR    ${SCHEMA} =    ${loaded}    scope=SUITE
    Create Report Workbook

Finalize Suite
    [Documentation]    Saves Excel report and closes HTTP session.
    Save Report Workbook
    Delete All Sessions

Load Schema
    ${schema} =    Load JSON Schema    ${SCHEMA_PATH}
    VAR    ${SCHEMA} =    ${schema}    scope=SUITE

Export City Forecast
  [Documentation]    Full pipeline: fetch, validate, extract, write to Excel.
  [Arguments]    ${city}    ${latitude}    ${longitude}
  ${status_code} =    Set Variable    N/A
  ${temperature} =    Set Variable    N/A
  ${windspeed} =    Set Variable    N/A
  ${weathercode} =    Set Variable    N/A
  ${schema_valid} =    Set Variable    FAIL
  TRY
      ${response} =    Get Current Weather    ${latitude}    ${longitude}
      ${status_code} =    Set Variable    ${response.status_code}
      ${body} =    Set Variable    ${response.json()}
      ${temperature} =    Set Variable    ${body}[current_weather][temperature]
      ${windspeed} =    Set Variable    ${body}[current_weather][windspeed]
      ${weathercode} =    Set Variable    ${body}[current_weather][weathercode]
      Response Body Should Match Schema    ${body}    ${SCHEMA}
      ${schema_valid} =    Set Variable    PASS
  EXCEPT    message=*    type=GLOB
      Log    Failed to fetch or validate ${city}    level=WARN
  END
