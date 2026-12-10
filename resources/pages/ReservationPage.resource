*** Settings ***
Documentation     Page object: room reservation page and its price summary.
Resource          ../common.resource

*** Variables ***
${ROOM_TITLE}        css:h1
${NIGHTS_LINE}       xpath://span[contains(normalize-space(), " nights")]
${NIGHTS_AMOUNT}     xpath://span[contains(normalize-space(), " nights")]/following-sibling::span[1]
${CLEANING_FEE}      xpath://span[normalize-space()="Cleaning fee"]/following-sibling::span[1]
${SERVICE_FEE}       xpath://span[normalize-space()="Service fee"]/following-sibling::span[1]
${TOTAL}             xpath://span[normalize-space()="Total"]/following-sibling::span[1]
${RESERVE_BUTTON}    id:doReservation

*** Keywords ***
Open Reservation Page
    [Arguments]    ${room_id}    ${checkin}    ${checkout}
    Go To    ${BASE_URL}/reservation/${room_id}?checkin=${checkin}&checkout=${checkout}
    Wait Until Element Is Visible    ${TOTAL}

Get Amount
    [Arguments]    ${locator}
    ${text}=      Get Text    ${locator}
    ${amount}=    Money To Int    ${text}
    RETURN    ${amount}

Price Summary Should Add Up
    [Documentation]    nightly price × nights + cleaning fee + service fee = total
    [Arguments]    ${nightly_price}    ${nights}
    ${line}=        Get Text      ${NIGHTS_LINE}
    Should Contain    ${line}    x ${nights} nights
    ${shown_rate}=    Money To Int    ${line}
    Should Be Equal As Integers    ${shown_rate}    ${nightly_price}    msg=Nightly price on screen differs from the API
    ${stay}=        Get Amount    ${NIGHTS_AMOUNT}
    ${cleaning}=    Get Amount    ${CLEANING_FEE}
    ${service}=     Get Amount    ${SERVICE_FEE}
    ${total}=       Get Amount    ${TOTAL}
    Should Be Equal As Integers    ${stay}     ${nightly_price * ${nights}}
    Should Be Equal As Integers    ${total}    ${stay + ${cleaning} + ${service}}
