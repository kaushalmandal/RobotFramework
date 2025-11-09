*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${url}  https://testautomationpractice.blogspot.com/
${browser}  chrome

*** Test Cases ***
Radio_button_and_check_box
    LaunchBrowser    ${url}     ${browser}
    scroll element into view    xpath://label[text()='Days:']
    select radio button    gender  male
    scroll element into view    xpath://label[text()='Country:']
    ${elements}=    Get WebElements    xpath://div/label[text()='Days:']/../div//label[text()='Days:']/following-sibling::div//input[@type='checkbox']
#    log to console    Found checkboxes: ${len(${elements})}
    FOR     ${ele}  IN  @{elements}
        click element    ${ele}
    END
*** Keywords ***
LaunchBrowser
    [Arguments]    ${app_url}   ${app_browser}
    open browser    ${url}  ${browser}
    maximize browser window
    ${implicit_wait}=   get selenium implicit wait
    log to console    ${implicit_wait}
    set selenium implicit wait    20s
    ${custom_wait}=     get selenium implicit wait
    log to console    ${custom_wait}
