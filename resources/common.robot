***Settings***
Resource          ./setting.robot

***Variables***
${BROWSER}        Chrome
${URL}            https://www.saucedemo.com/

***Keywords***
Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    0.5s

Close Browser
    Close all Browsers