*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${url}  https://testautomationpractice.blogspot.com/
${browser}  chrome
*** Test Cases ***
SetAndGetSeleniumSpeed
    ${speed}=   get selenium speed
    log to console  ${speed}
    open browser    ${url}  ${browser}
    maximize browser window
    set selenium speed    2s
    input text    xpath://input[@id='name']     kaushal
    input text    xpath://input[@id='email']    kaushal.mandal000@gmail.com
    ${get_speed}=   get selenium speed
    log to console    ${get_speed}
    close browser
