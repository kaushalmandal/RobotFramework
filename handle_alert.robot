*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${url}  https://testautomationpractice.blogspot.com/
${browser}  chrome

*** Test Cases ***
handle_alert
    open browser    ${url}  ${browser}
    maximize browser window
    sleep    5s
    click element    xpath://button[text()='Simple Alert']
    handle alert    accept
    click element    xpath://button[text()='Confirmation Alert']
    handle alert    dismiss
    sleep    5s
    click element    xpath://button[text()='Prompt Alert']
    input text into alert    kaushal
    handle alert    accept
    close browser
