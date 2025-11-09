*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${url}  https://testautomationpractice.blogspot.com/
${browser}  chrome
*** Test Cases ***
user_define_keywords_with_arguments
    LaunchBrowser
    input text    xpath://input[@id='name']     kaushal
    input text    xpath://input[@id='email']    kaushal.mandal000@gmail.com
    sleep    5s
    close browser
*** Keywords ***
LaunchBrowser
    open browser    ${url}  ${browser}
    maximize browser window
