*** Settings ***
Resource    ../resource/test.resource


*** Variables ***
${EMAIL}        q@rocketmail.com
${PASSWORD}     1234567


*** Test Cases ***
Login And Logout
    [Tags]    auth
    # Login
    ${login}=    User Login    ${EMAIL}    ${PASSWORD}
    Status Should Be    200    ${login}

    # Get the token to do logout or other use
    VAR    ${token}=        ${login.json()}[token]

    # Logout
    ${logout}=    User Logout    ${token}
    Status Should Be    200    ${logout}
