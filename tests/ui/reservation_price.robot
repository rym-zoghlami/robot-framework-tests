*** Settings ***
Documentation     Cross-layer check: the price summary on the reservation page must match
...               the room price returned by the API, and add up correctly.
Resource          ../../resources/pages/ReservationPage.resource
Resource          ../../resources/api.resource
Suite Setup       Run Keywords    Open Site    AND    Create API Session
Suite Teardown    Close Site
Test Tags         ui    api    pricing

*** Test Cases ***
Price Summary Adds Up For Each Room Type
    [Template]    Price Summary Should Match API
    # room id    nights
    1            2
    2            3
    3            1

*** Keywords ***
Price Summary Should Match API
    [Arguments]    ${room_id}    ${nights}
    ${price}=    Get Room Price    ${room_id}
    ${checkin}    ${checkout}=    Stay Dates    days_ahead=90    nights=${nights}
    Open Reservation Page    ${room_id}    ${checkin}    ${checkout}
    Price Summary Should Add Up    ${price}    ${nights}
