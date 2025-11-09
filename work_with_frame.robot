*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${url}  https://testautomationpractice.blogspot.com/
${browser}  chrome
*** Test Cases ***
working_with_frame
    open browser    ${url}  ${browser}
    maximize browser window
    sleep    5s
    ${loc}=     get location
    log to console    ${loc}
