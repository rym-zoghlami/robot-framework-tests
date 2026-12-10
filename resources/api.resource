*** Settings ***
Documentation     API keywords (RequestsLibrary) shared by API and cross-layer suites.
Library           RequestsLibrary
Library           Collections
Resource          common.resource

*** Keywords ***
Create API Session
    Create Session    api    ${API_URL}    verify=${True}    disable_warnings=1

Get Rooms
    ${resp}=    GET On Session    api    /room
    Should Be Equal As Integers    ${resp.status_code}    200
    RETURN    ${resp.json()}[rooms]

Get Room Price
    [Arguments]    ${room_id}
    ${rooms}=    Get Rooms
    FOR    ${room}    IN    @{rooms}
        IF    ${room}[roomid] == ${room_id}    RETURN    ${room}[roomPrice]
    END
    Fail    Room ${room_id} not found in /room

Admin Login Request
    [Arguments]    ${user}    ${pass}
    ${body}=    Create Dictionary    username=${user}    password=${pass}
    ${resp}=    POST On Session    api    /auth/login    json=${body}    expected_status=any
    RETURN    ${resp}

Send Contact Message
    [Arguments]    ${name}    ${email}    ${phone}    ${subject}    ${description}
    ${body}=    Create Dictionary    name=${name}    email=${email}    phone=${phone}
    ...         subject=${subject}    description=${description}
    ${resp}=    POST On Session    api    /message    json=${body}    expected_status=any
    RETURN    ${resp}
