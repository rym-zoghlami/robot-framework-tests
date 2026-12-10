*** Settings ***
Documentation     Shared settings and browser keywords for all UI suites.
Library           SeleniumLibrary    timeout=10s    run_on_failure=Capture Page Screenshot
Library           ../libraries/TestData.py

*** Variables ***
${BASE_URL}       https://automationintesting.online
${API_URL}        ${BASE_URL}/api
${BROWSER}        headlesschrome
${ADMIN_USER}     admin
${ADMIN_PASS}     password

*** Keywords ***
Open Site
    [Arguments]    ${path}=/
    Open Browser    ${BASE_URL}${path}    ${BROWSER}
    Set Window Size    1366    900

Close Site
    Close All Browsers

Click Safely
    [Documentation]    Scrolls the element to the middle of the screen first, instantly:
    ...                the site uses smooth scrolling, so a click sent mid-scroll lands on
    ...                another element (ElementClickInterceptedException).
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}
    ${el}=    Get WebElement    ${locator}
    Execute Javascript    arguments[0].scrollIntoView({block: 'center', behavior: 'instant'});    ARGUMENTS    ${el}
    Click Element    ${locator}
