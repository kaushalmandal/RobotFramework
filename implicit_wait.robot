*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${url}  https://testautomationpractice.blogspot.com/
${browser}  chrome
*** Test Cases ***
ImplicitWait_Validation
    LaunchBrowser    ${url}     ${browser}
    ${default_implicit_wait}=   get selenium implicit wait
    log to console    ${default_implicit_wait}
    set selenium implicit wait    20s
    ${custom_implicit_wait}=    get selenium implicit wait
    log to console    custom_wait:${custom_implicit_wait}
    input text    xpath://input[@id='name']     kaushal
    input text    xpath://input[@id='email']    kaushal.mandal000@gmail.com
    scroll element into view    xpath://button[text()='Point Me']
    ${status}=  run keyword and return status    element should be visible    xpath://button[text()='Point Me']
    Run Keyword If    '${status}' == 'True'    Mouse Over    xpath://button[text()='Point Me']

    ${values}=  Get WebElements    xpath://div[@class="dropdown-content"]/a
    FOR     ${ele}  IN  @{values}:
        ${text}=    get text    ${ele}
        log to console    ${text}
    END



*** Keywords ***
LaunchBrowser
    [Arguments]    ${app_url}   ${app_browser}
    open browser    ${app_url}  ${app_browser}
    maximize browser window
    sleep    5s

