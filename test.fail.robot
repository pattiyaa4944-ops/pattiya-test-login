*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}           https://practicetestautomation.com/practice-test-login/
${BROWSER}       chrome
${USERNAME}      pattiya
${PASSWORD}      Password123

*** Test Cases ***
Login With Invalid Credentials Test


    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Input Text      id=username    ${USERNAME}
    Input Password  id=password    ${PASSWORD}
    Click Button    id=submit
    Wait Until Element Is Visible    id=error    timeout=10s
    Element Text Should Be   id=error    Your username is invalid!
    Close Browser

    