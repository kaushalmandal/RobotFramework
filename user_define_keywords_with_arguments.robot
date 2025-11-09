*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${url}  https://testautomationpractice.blogspot.com/
${browser}  chrome
*** Test Cases ***
user_define_keywords_with_arguments
    ${page_title}=  LaunchBrowser    ${url}     ${browser}
    log to console    ${page_title}
    input text    xpath://input[@id='name']     kaushal
    input text    xpath://input[@id='email']    kaushal.mandal000@gmail.com
    close browser
*** Keywords ***
LaunchBrowser
    [Arguments]    ${app_url}   ${app_browser}
    open browser    ${app_url}  ${app_browser}
    maximize browser window
    ${title}=   get title
    [Return]    ${title}

