*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${url}  https://testautomationpractice.blogspot.com/
${browser}  chrome
*** Test Cases ***
Right_click_on_element
    open browser    ${url}  ${browser}
    maximize browser window
    sleep    2s
    double click element    xpath://button[text()='Copy Text']
    sleep    2s
    drag and drop    xpath://div[@id='draggable']   xpath://div[@id='droppable']
    sleep    2s

