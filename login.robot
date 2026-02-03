*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}           https://practicetestautomation.com/practice-test-login/
${BROWSER}       chrome
${USERNAME}      pattiya
${PASSWORD}      Password123

*** Test Cases ***
Login With Valid Credentials
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Input Text      id=username    ${USERNAME}
    Input Password  id=password    ${PASSWORD}
    Click Button    id=submit
    Page Should Contain    Logged In Successfully
    Close Browserpy