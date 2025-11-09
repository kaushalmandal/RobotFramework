*** Settings ***
Suite Setup    log to console   opening browser
Suite Teardown    log to console     closing browser
Test Setup    log to console    login to application
Test Teardown    log to console     logout from application

*** Variables ***
*** Test Cases ***
TC1 prepaid recharge
    log to console    this is prepaid recharge test cases
TC2 postpaid recharge
    log to console    this is postpaid recharge
TC3 Search
    log to console    this is search test cases
TC4 advance search
    log to console    this is advance search

