*** Settings ***
Library     Collections
Library     RequestsLibrary
Library     JSONLibrary


*** Variables ***
${BASE_URL}     https://thinking-tester-contact-list.herokuapp.com


*** Keywords ***
User Login
    [Arguments]             ${email}                ${password}
    VAR    &{headers}       Content-Type=application/json
    VAR    &{body}          email=${email}          password=${password}

    ${response}=            POST
    ...                     url=${BASE_URL}/users/login
    ...                     json=${body}
    ...                     headers=${headers}
    ...                     expected_status=anything

    RETURN                  ${response}

User Logout
    [Arguments]             ${token}
    VAR    &{headers}       Content-Type=application/json                   Authorization=Bearer ${token}

    ${response}=            POST
    ...                     url=${BASE_URL}/users/logout
    ...                     headers=${headers}
    ...                     expected_status=anything

    RETURN                  ${response}
