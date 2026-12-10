*** Settings ***
Documentation     Admin login: only the right credentials open the admin area.
Resource          ../../resources/pages/AdminPage.resource
Suite Setup       Open Site    /admin
Suite Teardown    Close Site
Test Setup        Go To    ${BASE_URL}/admin
Test Tags         ui    auth

*** Test Cases ***
Admin Can Log In With Valid Credentials
    [Tags]    smoke
    Log In As    ${ADMIN_USER}    ${ADMIN_PASS}
    Admin Area Should Be Open
    [Teardown]    Delete All Cookies

Login Is Refused With Wrong Credentials
    [Template]    Login Should Be Refused
    ${ADMIN_USER}    wrong-password
    unknown-user     ${ADMIN_PASS}
    ${ADMIN_USER}    ${ADMIN_PASS.upper()}

*** Keywords ***
Login Should Be Refused
    [Arguments]    ${user}    ${pass}
    Delete All Cookies
    Go To    ${BASE_URL}/admin
    Log In As    ${user}    ${pass}
    Login Should Fail With    Invalid credentials
