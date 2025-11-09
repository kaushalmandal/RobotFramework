*** Settings ***
Library    RequestsLibrary
Library    Collections
Library    JSONLibrary
*** Variables ***
${base_url}     https://covid-193.p.rapidapi.com
${get_endpoint}     /countries

*** Test Cases ***
Verify Get API
    create session      mysession   ${base_url}
    ${headers}=    Create Dictionary
    ...    x-rapidapi-host=covid-193.p.rapidapi.com
    ...    x-rapidapi-key=46d1217c5emshffcbdd88f08c29fp1abcb5jsn8a0b82f2fe51
    ${response}=    get on session    mysession     ${get_endpoint}     headers=${headers}
    log to console    ${response.text}
    ${json}=    To JSON    ${response.text}
    ${pretty}=    Convert JSON To String    ${json}
    Log To Console    ${pretty}





