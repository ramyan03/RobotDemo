*** Settings ***
Documentation    This test suite verifies the search functionality on Amazon's website.
Library    SeleniumLibrary
Suite Setup    Open Browser To Amazon
Suite Teardown    Close Browser

*** Variables ***
${BROWSER}    Chrome
${URL}    https://www.amazon.com

*** Keywords ***
Open Browser To Amazon
    Open Browser    https://www.amazon.com    Chrome
    Maximize Browser Window

*** Test Cases ***
Search For A Product
    [Documentation]    This test case searches for a laptop on Amazon and verifies the search results.
    [Tags]    Search
    Input Text    id=twotabsearchtextbox    laptop
    Click Button    id=nav-search-submit-button
    Wait Until Page Contains Element    css=.s-search-results
    Page Should Contain Element    css=.s-search-results
Verify Product Details
    Click Link    css=.s-search-results .s-title a
    Wait Until Page Contains Element    id=productTitle
    Element Should Contain    id=productTitle    Laptop