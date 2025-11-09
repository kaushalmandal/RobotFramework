*** Settings ***
Library    SeleniumLibrary
Suite Setup    Log To Console   Launch browser for window handling
Suite Teardown    Log To Console   Close browser for window handling
Test Setup    Log To Console    Test setup
Test Teardown    Log To Console     Test teardown

*** Variables ***
${URL}       https://gxd4e.csb.app/
${BROWSER}   chrome

*** Test Cases ***
Handle_Window
    Launch_Browser    ${URL}    ${BROWSER}

    ${status}=  Run Keyword And Return Status    Element Should Be Visible    xpath://div/a[text()='Yes, proceed to preview']
    sleep    3s
    click element    xpath://div/a[text()='Yes, proceed to preview']
    Sleep    3s
    click element    xpath://button[text()='Open a new window']
    ${handles}=     Get Window Handles
    Log To Console    all_windows: ${handles}
    switch window    ${handles}[1]
    Element Should Be Visible    xpath://a[text()='Yes, proceed to preview']
    Switch Window    ${handles}[0]
    ${title}=   Get Title
    Log To Console    ${title}

*** Keywords ***
Launch_Browser
    [Arguments]    ${app_url}   ${app_browser}
    Open Browser    ${app_url}  ${app_browser}
    Maximize Browser Window
    Sleep    5s

