*** Settings ***
Suite Setup    log to console   launch browser
Suite Teardown    log to console    close browser
Test Setup    log to console    log in to application
Test Teardown    log to console     logout from application

*** Variables ***

*** Test Cases ***
TC1 user regression tests
    [Tags]    Regression
    log to console    this is user regression test case
    log to console    user registration test is over
TC2 user sanity tests
    [Tags]    Sanity
    log to console    this is sanity test cases1
    log to console    this is sanity test cases2
TC3 user regression testcase2
    [Tags]    Regression
    log to console    This is regression test cases2
    log to console    This is another regression test cases2
TC4 user sanity testcases2
    [Tags]    Sanity
    log to console    This is sanity test cases2
    log to console    This is another sanity test cases2


