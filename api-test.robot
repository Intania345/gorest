*** Settings ***
Library          RequestsLibrary
Library          Collections
Library          String
Library          FakerLibrary

*** Variables ***
${BASE_URL}      https://gorest.co.in
${TOKEN}         e2383646ccc5b612e5e9b12d36fb34b448a6db270b64f49bf1aa6545215a5260

*** Keywords ***
Create employee data
    &{headers}=    Create Dictionary    Authorization=Bearer ${TOKEN}    Content-Type=application/json
    Log    ${headers}
    ${name}=    FakerLibrary.Name
    Log    ${name}
    ${random_string}=    Generate Random String    8    [LOWER]
    ${email}=    Set Variable    ${random_string}@example.com
    Log    ${email}
    ${gender}=    Evaluate    random.choice(['male', 'female'])    modules=random
    Log    ${gender}
    ${status}=    Evaluate    random.choice(['active', 'inactive'])    modules=random
    Log    ${gender}
    ${body}=        Create Dictionary    
    Set to Dictionary       ${body}    name=${name}    gender=${gender}    email=${email}    status=${status}
    Create Session     gorest    ${BASE_URL}    verify=True
    ${response}=       POST On Session    gorest    /public/v2/users    json=${body}    headers=${headers}
    Log to console    ${response}
    Status Should Be   201    ${response}
    ${user_id}=        Get From Dictionary    ${response.json()}    id
    ${id_as_string}=   Convert To String    ${user_id}
    Should Match Regexp    ${id_as_string}    ^\\d+$
    Log To Console    Employee data : ${name} | ${email} | ${gender} | ${status}

Verify Status For First Entry
    Create Session     gorest    ${BASE_URL}    verify=True
    ${response}=       GET On Session     gorest    /public/v2/users
    Log    ${response}
    Status Should Be   200    ${response}
    ${users_list}=    Set Variable    ${response.json()}
    ${first_user}=    Get From List   ${users_list}    0
    ${status}=    Get From Dictionary    ${first_user}    status
    Should Be True     '${status}' in ['active', 'inactive']
    Log To Console    User list : ${users_list}
    Log To Console    Status for first entry : ${status}

*** Test Cases ***
Scenario 1: Create A New Employee Entry
    [Tags]    Scenario1
    Create employee data
    

Scenario 2: Verify Status For First Entry
    [Tags]    Scenario2
    Verify Status For First Entry