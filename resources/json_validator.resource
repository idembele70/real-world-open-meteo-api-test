*** Settings ***
Library     JSONLibrary


*** Keywords ***
Load JSON Schema
    [Documentation]    Loads and parses a JSON schema file. Call once in Suite Setup.
    [Arguments]    ${schema_path}
    ${schema} =    Load Json From File    ${schema_path}
    RETURN    ${schema}

Response Body Should Match Schema
    [Documentation]    Validates a parsed JSON body against a pre-loaded schema object.
    [Arguments]    ${body}    ${schema}
    Validate Json By Schema    ${body}    ${schema}
