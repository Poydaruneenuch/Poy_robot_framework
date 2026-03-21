***Settings***
Resource          ./setting.robot
Variables         ./variables.py

***Variables***
${BROWSER}        Chrome


***Keywords***
Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    0.5s

Close Browser
    Close all Browsers

#-------- Part of Login Page Keywords --------

Input Username
    [Arguments]     ${username}
    Wait Until Element Is Visible    ${USERNAME_INPUT}
    Input Text    ${USERNAME_INPUT}        ${username}

Input Password
    [Arguments]    ${password}
    Wait Until Element Is Visible    ${PASSWORD_INPUT}
    Input Text    ${PASSWORD_INPUT}    ${password}

Click Login Button
    Wait Until Element Is Visible    ${LOGIN_BUTTON}
    Click Element    ${LOGIN_BUTTON}

Verify Error Message
    Wait Until Element Is Visible    xpath=//h3[@data-test="error"]
    Element Text Should Be    xpath=//h3[@data-test="error"]    ${ERROR_MESSAGE}


Log In With Valid Credentials
    Input Username   ${USERNAME_TEXT}
    Input Password   ${PASSWORD_TEXT}
    Click Login Button

Log In With Locked Out User
    Input Username    ${USERNAME_TEXT_LOCKED}
    Input Password    ${PASSWORD_TEXT}
    Click Login Button
    Verify Error Message

