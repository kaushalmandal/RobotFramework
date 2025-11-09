*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${url}  https://testautomationpractice.blogspot.com/
${browser}  chrome

*** Test Cases ***
Working_with_web_table
    Launch_Browser    ${url}    ${browser}
    ${rows}=    get element count    xpath://table[@name='BookTable']/tbody/tr
    ${cols}=    get element count    xpath://table[@name='BookTable']/tbody/tr/td
    log to console    ${rows}
    log to console    ${cols}
    ${data}=    get text    xpath://table[@name='BookTable']/tbody/tr[2]/td[1]
    log to console    ${data}

*** Keywords ***
Launch_Browser
    [Arguments]        ${app_url}   ${app_browser}
    open browser    ${app_url}  ${app_browser}
    maximize browser window
    sleep    2s

