*** Settings ***
Documentation     Contact form on the home page: a guest sends a question to the B&B.
Resource          ../../resources/pages/HomePage.resource
Suite Setup       Open Site
Suite Teardown    Close Site
Test Setup        Go To    ${BASE_URL}/
Test Tags         ui    contact

*** Variables ***
${EMAIL}          qa.robot@example.com
${PHONE}          01234567890
${SUBJECT}        Room availability
${MESSAGE}        Hello, is the suite free next month? Automated test message.

*** Test Cases ***
Guest Can Send A Message And Is Thanked By Name
    [Tags]    smoke
    ${name}=    Unique Guest Name
    Fill Contact Form    ${name}    ${EMAIL}    ${PHONE}    ${SUBJECT}    ${MESSAGE}
    Submit Contact Form
    Thank-You Message Should Greet    ${name}

Empty Form Is Refused With Field Errors
    Submit Contact Form
    Contact Error Should Be Shown    Email may not be blank
    Contact Error Should Be Shown    Message may not be blank

Invalid Field Is Refused
    [Documentation]    Boundary values from the API's own rules
    ...                (phone 11–21 chars, subject 5–100, message 20–2000).
    [Template]    Contact Form Should Refuse
    # field         phone           subject          message                              expected error
    phone too short    0123456789    ${SUBJECT}       ${MESSAGE}                           Phone must be between 11 and 21 characters
    subject too short  ${PHONE}      Room             ${MESSAGE}                           Subject must be between 5 and 100 characters
    message too short  ${PHONE}      ${SUBJECT}       Only nineteen chars                  Message must be between 20 and 2000 characters
    phone too long     0123456789012345678901    ${SUBJECT}    ${MESSAGE}    Phone must be between 11 and 21 characters

*** Keywords ***
Contact Form Should Refuse
    [Arguments]    ${case}    ${phone}    ${subject}    ${message}    ${expected}
    Go To    ${BASE_URL}/
    Fill Contact Form    [AUTO] Boundary ${case}    ${EMAIL}    ${phone}    ${subject}    ${message}
    Submit Contact Form
    Contact Error Should Be Shown    ${expected}
