*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${url}  https://testautomationpractice.blogspot.com/
${browser}  chrome
*** Test Cases ***
count_and_extract_link_text_in_robot_framework
    LaunchBrowser    ${url}     ${browser}
    ${count}=   get element count    //a
    log to console    TotalLinks:${count}
    ${elements}=    Get WebElements    //a
    FOR    ${el}    IN    @{elements}
        ${text}=    get text    ${el}
        log to console    ${text}
    END


*** Keywords ***
LaunchBrowser
    [Arguments]    ${app_url}   ${browser}
    open browser    ${app_url}  ${browser}
    maximize browser window
    sleep    5s

