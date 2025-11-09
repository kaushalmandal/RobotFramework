*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${first_url}  https://testautomationpractice.blogspot.com/
${second_url}   https://demo.nopcommerce.com/
*** Test Cases ***
Validate_all_browser_should_closed
    open browser    ${first_url}    chrome
    maximize browser window
    open browser    ${second_url}   chrome
    maximize browser window
    close all browsers
