*** Settings ***
Documentation     API tests with RequestsLibrary: rooms, authentication, message validation.
Resource          ../../resources/api.resource
Suite Setup       Create API Session
Test Tags         api

*** Test Cases ***
Rooms Are Listed With Valid Data
    [Tags]    smoke
    ${rooms}=    Get Rooms
    Should Not Be Empty    ${rooms}
    FOR    ${room}    IN    @{rooms}
        Dictionary Should Contain Key    ${room}    roomid
        Should Be True    ${room}[roomPrice] > 0    msg=Room ${room}[roomName] has no price
        Should Contain Any    ${room}[type]    Single    Double    Twin    Family    Suite
    END

Valid Admin Login Returns A Session Cookie
    [Tags]    auth
    ${resp}=    Admin Login Request    ${ADMIN_USER}    ${ADMIN_PASS}
    Should Be Equal As Integers    ${resp.status_code}    200
    Dictionary Should Contain Key    ${resp.cookies}    token

Wrong Password Is Refused Without A Token
    [Tags]    auth
    ${resp}=    Admin Login Request    ${ADMIN_USER}    wrong-password
    Should Be Equal As Integers    ${resp.status_code}    403
    Dictionary Should Not Contain Key    ${resp.cookies}    token

Valid Contact Message Is Accepted
    ${name}=    Unique Guest Name    API
    ${resp}=    Send Contact Message    ${name}    qa.api@example.com    01234567890
    ...         Room availability    Automated API test message, please ignore.
    Should Be Equal As Integers    ${resp.status_code}    201    msg=A created message should answer 201 Created

Invalid Contact Message Lists Every Field Error
    ${resp}=    Send Contact Message    ${EMPTY}    not-an-email    1    abc    short
    Should Be Equal As Integers    ${resp.status_code}    400
    ${errors}=    Set Variable    ${resp.json()}[fieldErrors]
    Length Should Be    ${errors}    5
    List Should Contain Value    ${errors}    Name may not be blank
    List Should Contain Value    ${errors}    must be a well-formed email address
