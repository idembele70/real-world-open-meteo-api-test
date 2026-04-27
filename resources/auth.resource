*** Settings ***
Library    CryptoLibrary    %{CRYPTO_KEY}    variable_decryption=True
Library    JSONLibrary
Resource    ./api_weather.resource


*** Variables ***
${CONFIG_FILE_PATH}    config/credentials.json


*** Keywords ***
Load API Token
    [Documentation]    Reads and returns the decrypted API token from credentials file.
    ${json}    Load Json From File    ${CONFIG_FILE_PATH}
    RETURN    ${json}[api_token]

Create Authenticated Session
    [Documentation]    Creates and HTTP session with Bearer token authorization header.
    [Arguments]    ${headers}
    Create Session
    ...    alias=auth_session
    ...    url=${BASE_URL}
    ...    headers=${headers}
    ...    verify=True
