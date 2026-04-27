*** Settings ***
Library    AppiumLibrary

*** Variables ***
# Paso 1: Carrito (Review)
${PROCEED_CHECKOUT_BTN}    accessibility_id=Proceed To Checkout button

# Paso 2: Información de Envío (Datos Ficticios)
${FULL_NAME_INPUT}         accessibility_id=Full Name* input field
${ADDRESS_LINE_1_INPUT}    accessibility_id=Address Line 1* input field
${CITY_INPUT}              accessibility_id=City* input field
${ZIP_CODE_INPUT}          accessibility_id=Zip Code* input field
${COUNTRY_INPUT}           accessibility_id=Country* input field
${PAYMENT_BTN}             accessibility_id=To Payment button

# Paso 3: Pago y Finalización
${FULL_NAME_CAR_INPUT}       xpath=//android.widget.EditText[@content-desc="Full Name* input field"]
${CARD_NUMBER_INPUT}       accessibility_id=Card Number* input field
${EXPIRY_DATE_INPUT}       accessibility_id=Expiration Date* input field
${CVV_INPUT}               accessibility_id=Security Code* input field
${REVIEW_ORDER_BTN}        xpath=//android.view.ViewGroup[@content-desc="Review Order button"]
${PLACE_ORDER_BTN}         xpath=//android.view.ViewGroup[@content-desc="Place Order button"]

# Paso 4: Pantalla de Éxito
${SUCCESS_MESSAGE}         xpath=//android.widget.TextView[@text="Checkout Complete"]
${CONTINUE_SHOPPING_BTN}   xpath=//android.view.ViewGroup[@content-desc="Continue Shopping button"]

*** Keywords ***
Iniciar Proceso Checkout
    Wait Until Element Is Visible    ${PROCEED_CHECKOUT_BTN}    timeout=5s
    Click Element                    ${PROCEED_CHECKOUT_BTN}

Completar Informacion Envio
    [Arguments]    ${nombre}    ${direccion}    ${ciudad}    ${zip}    ${pais}
    Input Text    ${FULL_NAME_INPUT}         ${nombre}
    Input Text    ${ADDRESS_LINE_1_INPUT}    ${direccion}
    Input Text    ${CITY_INPUT}              ${ciudad}
    Input Text    ${ZIP_CODE_INPUT}          ${zip}
    Input Text    ${COUNTRY_INPUT}           ${pais}
    Click Element    ${PAYMENT_BTN}

Completar Metodo Pago
    [Arguments]    ${name}    ${tarjeta}    ${fecha}    ${cvv}
    Wait Until Element Is Visible    ${FULL_NAME_CAR_INPUT}    timeout=5s
    Input Text    ${FULL_NAME_CAR_INPUT}       ${name}
    Wait Until Element Is Visible    ${CARD_NUMBER_INPUT}    timeout=5s
    Input Text    ${CARD_NUMBER_INPUT}       ${tarjeta}
    
    
    Input Text    ${EXPIRY_DATE_INPUT}       ${fecha}
    Input Text    ${CVV_INPUT}               ${cvv}
    Log to Console    ${\n}Completar Metodo Pago...

    Click Element    ${REVIEW_ORDER_BTN}

Finalizar Compra
    Wait Until Element Is Visible    ${PLACE_ORDER_BTN}    timeout=5s
    Click Element                    ${PLACE_ORDER_BTN}

Validar Compra Exitosa
    Wait Until Element Is Visible    ${SUCCESS_MESSAGE}    timeout=5s
    Capture Page Screenshot    filename=compra_exitosa.png
    Wait Until Element Is Visible    ${CONTINUE_SHOPPING_BTN}    timeout=5s
    Click Element                    ${CONTINUE_SHOPPING_BTN}
