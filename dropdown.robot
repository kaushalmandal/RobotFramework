*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${url}  https://testautomationpractice.blogspot.com/
${browser}  chrome
*** Test Cases ***
GetValueFromDropdown
    open browser    ${url}  ${browser}
    maximize browser window
    sleep    5
    scroll element into view    xpath://input[@id='comboBox']
    sleep    2
    select from list by label    xpath://input[@id='comboBox']  Item 1
    close browser
