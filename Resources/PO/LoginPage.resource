*** Settings ***
Library    AppiumLibrary

*** Variables ***
# Selectores de Localización
${MENU_BUTTON}          accessibility_id=open menu
${LOGIN_MENU_ITEM}      xpath=//android.view.ViewGroup[@content-desc="menu item log in"]
${USER_INPUT}           accessibility_id=Username input field
${PASS_INPUT}           accessibility_id=Password input field
${LOGIN_BUTTON}         accessibility_id=Login button
${LOGIN_ERROR_MSG}      accessibility_id=generic-error-message

# Datos de prueba (Aquí se configura el texto que se ingresará)
${DEFAULT_USER}         bob@example.com
${DEFAULT_PASSWORD}     10203040

*** Keywords ***
Ir A La Pantalla De Login
    [Documentation]    Navega desde el Home hacia el formulario de Login
    Wait Until Element Is Visible    ${MENU_BUTTON}    timeout=3s
    Click Element                    ${MENU_BUTTON}
    
    # Usamos el item del menú que inspeccionamos
    Wait Until Element Is Visible    ${LOGIN_MENU_ITEM}    timeout=3s
    Click Element                    ${LOGIN_MENU_ITEM}

Ingresar Credenciales
    [Arguments]    ${usuario}=${DEFAULT_USER}    ${clave}=${DEFAULT_PASSWORD}
    [Documentation]    Realiza el proceso de login. Si no se pasan argumentos, usa los por defecto.
    
    Wait Until Element Is Visible    ${USER_INPUT}    timeout=3s
    
    # Limpiar e ingresar usuario
    Clear Text    ${USER_INPUT}
    Input Text    ${USER_INPUT}    ${usuario}
    
    # Limpiar e ingresar clave
    Wait Until Element Is Visible    ${PASS_INPUT}    timeout=3s
    Input Text    ${PASS_INPUT}    ${clave}

Hacer Clic En Login
    [Documentation]    Presiona el botón de entrar
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    timeout=10s
    Click Element                    ${LOGIN_BUTTON}