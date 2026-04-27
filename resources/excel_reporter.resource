*** Settings ***
Library    ExcelLibrary


*** Variables ***
${REPORT_PATH}    output/meteo_report.xlsx
${ROW_INDEX}    ${2}


*** Keywords ***
Create Report Workbook
    [Documentation]    Creates the Excel file and writes the header row.
    Create Excel Document    doc_id=meteo_report
    Write Excel Cell    row_num=1    col_num=1    value=City
    Write Excel Cell    row_num=1    col_num=2    value=Status Code
    Write Excel Cell    row_num=1    col_num=3    value=Temperature
    Write Excel Cell    row_num=1    col_num=4    value=Windspeed
    Write Excel Cell    row_num=1    col_num=5    value=Weathercode
    Write Excel Cell    row_num=1    col_num=6    value=Schema Valid
    
Append City Result Row
    [Documentation]    ...
    [Arguments]    ${city}    ${status_code}    ${temperature}    ${windspeed}    ${weathercode}    ${schema_valid}
    VAR    @{row_data}    ${city}    ${status_code}    ${temperature}    ${windspeed}    ${weathercode}    ${schema_valid}
    # Write Excel Cell    row_num=${ROW_INDEX}    col_num=1    value=${city}
    # Write Excel Cell    row_num=${ROW_INDEX}    col_num=2    value=${status_code}
    # Write Excel Cell    row_num=${ROW_INDEX}    col_num=3    value=${temperature}
    # Write Excel Cell    row_num=${ROW_INDEX}    col_num=4    value=${windspeed}
    # Write Excel Cell    row_num=${ROW_INDEX}    col_num=5    value=${weathercode}
    # Write Excel Cell    row_num=${ROW_INDEX}    col_num=6    value=${schema_valid}
    Write Excel Row    row_num=${ROW_INDEX}    row_data=${row_data}
    ${next} =    Evaluate    ${ROW_INDEX} + 1
    VAR    ${ROW_INDEX}    ${next}    scope=SUITE

Save Report Workbook
    [Documentation]    Saves the workbook to disk and closes the document.
    Save Excel Document    filename=${REPORT_PATH}
    Close Current Excel Document
