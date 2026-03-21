*** Settings ***
Resource          ../resources/Keywords_resources.robot

Test Setup       Open Browser To Login Page
Test Teardown    Close Browser

***Test Cases***
# Valid Login
TC01: Login Success With Standard User
    Log In With Valid Credentials

TC02: Login Failed With Locked Out User
    Log In With Locked Out User

