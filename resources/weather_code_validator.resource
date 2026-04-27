*** Keywords ***
Weathercode Should Be In WMO Range
    [Documentation]    Validates that weathercode is an integer within WMO range [0, wmo_max_code].
    [Arguments]    ${weathercode}    ${wmo_max_code}
    ${max}    Convert To Integer    ${wmo_max_code}
    ${code}    Convert To Integer    ${weathercode}
    Should Be True    ${code} >= 0 and ${code} <= ${max}    Weather Code is not between 0 and 99
