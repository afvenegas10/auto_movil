*** Settings ***
Library     AppiumLibrary

*** Variables ***
# Selectores Universales (Funcionan en ambos porque usan accessibility_id)
${MENU_BUTTON}          accessibility_id=open menu
${USER_INPUT}           accessibility_id=Username input field
${PASS_INPUT}           accessibility_id=Password input field
${LOGIN_BUTTON}          accessibility_id=Login button
${LOGIN_ERROR_MSG}      accessibility_id=generic-error-message1
${LOGIN_MENU_ITEM}      xpath=//android.view.ViewGroup[@content-desc="menu item log in"]

# Datos de prueba
${DEFAULT_USER}         bob@example.com
${DEFAULT_PASSWORD}     10203040

*** Keywords ***
Definir Selectores Por Plataforma
    [Documentation]    Detecta el SO y ajusta los selectores conflictivos.
    ${platform}=    Get Capability    platformName
    IF    '${platform}' == 'iOS'
        # XPath para iOS (Suele usar XCUIElementType)
        ${LOGIN_MENU_ITEM}    Set Variable    accessibility_id=menu item log in
    ELSE
        # Tu XPath original para Android
        ${LOGIN_MENU_ITEM}    Set Variable    xpath=//android.view.ViewGroup[@content-desc="menu item log in"]
    END
    Set Test Variable    ${LOGIN_MENU_ITEM}

Ir A La Pantalla De Login
    [Documentation]    Navega desde el Home hacia el formulario de Login
    Definir Selectores Por Plataforma
    
    Wait Until Element Is Visible    ${MENU_BUTTON}    timeout=5s
    Click Element                    ${MENU_BUTTON}
    
    Wait Until Element Is Visible    ${LOGIN_MENU_ITEM}    timeout=5s
    Click Element                    ${LOGIN_MENU_ITEM}

Ingresar Credenciales
    [Arguments]    ${usuario}=${DEFAULT_USER}    ${clave}=${DEFAULT_PASSWORD}
    [Documentation]    Realiza el proceso de login manejando el teclado de iOS.
    
    Wait Until Element Is Visible    ${USER_INPUT}    timeout=5s
    Clear Text                       ${USER_INPUT}
    Input Text                       ${USER_INPUT}    ${usuario}
    
    Wait Until Element Is Visible    ${PASS_INPUT}    timeout=5s
    Input Text                       ${PASS_INPUT}    ${clave}

    # AJUSTE PARA iOS: El teclado puede tapar el botón de Login
    ${platform}=    Get Capability    platformName
    IF    '${platform}' == 'iOS'
        Hide Keyboard    key_name=Done
    ELSE
        Hide Keyboard
    END

Hacer Clic En Login
    [Documentation]    Presiona el botón de entrar
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    timeout=10s
    Click Element                    ${LOGIN_BUTTON}