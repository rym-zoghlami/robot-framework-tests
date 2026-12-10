*** Settings ***
Documentation     Page object: admin login.
Resource          ../common.resource

*** Variables ***
${USERNAME}        id:username
${PASSWORD}        id:password
${LOGIN_BUTTON}    id:doLogin
${LOGIN_ERROR}     css:.alert-danger[role="alert"]
${LOGOUT}          xpath://button[normalize-space()="Logout"]

*** Keywords ***
Log In As
    [Arguments]    ${user}    ${pass}
    Wait Until Element Is Visible    ${USERNAME}
    Input Text        ${USERNAME}    ${user}
    Input Password    ${PASSWORD}    ${pass}
    Click Safely      ${LOGIN_BUTTON}

Login Should Fail With
    [Arguments]    ${message}
    Wait Until Element Is Visible    ${LOGIN_ERROR}
    Element Should Contain    ${LOGIN_ERROR}    ${message}
    Element Should Be Visible    ${LOGIN_BUTTON}

Admin Area Should Be Open
    Wait Until Element Is Not Visible    ${LOGIN_BUTTON}
    Page Should Not Contain Element      ${LOGIN_ERROR}
