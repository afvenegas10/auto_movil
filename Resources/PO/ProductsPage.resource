*** Settings ***
Library    AppiumLibrary

*** Variables ***
# Selectores de la pantalla de Productos
${CATALOG_TITLE}         accessibility_id=container header
${BACKPACK_ITEM}         xpath=//android.view.ViewGroup[@content-desc="store item"]

${ADD_TO_CART_BTN}       accessibility_id=Add To Cart button
${CART_BADGE}            accessibility_id=cart badge
${CART_ICON}             xpath=//android.view.ViewGroup[@content-desc="cart badge"]
${ORDER_PRODUCTS_BTN}             xpath=//android.view.ViewGroup[@content-desc="sort button"]
${ORDER_PRODUCTS_BTN2}             xpath=//android.widget.TextView[@text="Name - Descending"]


*** Keywords ***
Seleccionar Producto Mochila
    [Documentation]    Busca y selecciona la mochila Sauce Labs
    Wait Until Element Is Visible    ${BACKPACK_ITEM}    timeout=10s
    Click Element                    ${BACKPACK_ITEM}

Ordenar Productos Descendente
    [Documentation]    Ordena los productos de forma descendente
    Wait Until Element Is Visible    ${ORDER_PRODUCTS_BTN}    timeout=10s
    Click Element                    ${ORDER_PRODUCTS_BTN}
    Wait Until Element Is Visible    ${ORDER_PRODUCTS_BTN2}    timeout=10s
    Click Element                    ${ORDER_PRODUCTS_BTN2}

Anadir Al Carrito
    [Documentation]    Presiona el botón de añadir al carrito dentro del detalle del producto
    Wait Until Element Is Visible    ${ADD_TO_CART_BTN}    timeout=5s
    Click Element                    ${ADD_TO_CART_BTN}

Ir Al Carrito
    [Documentation]    Verifica que el producto se añadió y navega al carrito
    Wait Until Element Is Visible    ${CART_BADGE}       timeout=5s
    Click Element                    ${CART_ICON}