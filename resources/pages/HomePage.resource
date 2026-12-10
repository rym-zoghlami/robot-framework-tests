*** Settings ***
Documentation     Page object: home page and its contact form.
Resource          ../common.resource

*** Variables ***
${CONTACT_NAME}          css:[data-testid="ContactName"]
${CONTACT_EMAIL}         css:[data-testid="ContactEmail"]
${CONTACT_PHONE}         css:[data-testid="ContactPhone"]
${CONTACT_SUBJECT}       css:[data-testid="ContactSubject"]
${CONTACT_MESSAGE}       css:[data-testid="ContactDescription"]
${CONTACT_SUBMIT}        xpath://form[.//input[@id="name"]]//button[normalize-space()="Submit"]
${CONTACT_ERRORS}        css:.alert.alert-danger

*** Keywords ***
Fill Contact Form
    [Arguments]    ${name}    ${email}    ${phone}    ${subject}    ${message}
    Wait Until Element Is Visible    ${CONTACT_NAME}
    Input Text    ${CONTACT_NAME}       ${name}
    Input Text    ${CONTACT_EMAIL}      ${email}
    Input Text    ${CONTACT_PHONE}      ${phone}
    Input Text    ${CONTACT_SUBJECT}    ${subject}
    Input Text    ${CONTACT_MESSAGE}    ${message}

Submit Contact Form
    Click Safely    ${CONTACT_SUBMIT}

Thank-You Message Should Greet
    [Arguments]    ${name}
    Wait Until Page Contains    Thanks for getting in touch ${name}!

Contact Error Should Be Shown
    [Arguments]    ${expected}
    Wait Until Element Is Visible    ${CONTACT_ERRORS}
    Element Should Contain    ${CONTACT_ERRORS}    ${expected}
