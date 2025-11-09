*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${url}  https://testautomationpractice.blogspot.com/
${browser}  chrome
*** Test Cases ***
input value in text box
    open browser    ${url}  ${browser}
    maximize browser window
    input text    xpath://input[@id='name']      kaushal
    input text    xpath://input[@id='email']   kaushal.mandal000@gmail.com

