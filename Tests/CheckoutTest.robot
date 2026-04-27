*** Settings ***
Documentation     Reto Técnico: Automatización de flujo de compra en Swag Labs Mobile App.
...               Aplica patrón POM, Gherkin y arquitectura multiplataforma.

Resource          ../Resources/Common.robot
Resource          ../Resources/PO/LoginPage.resource
Resource          ../Resources/PO/ProductsPage.resource
Resource          ../Resources/PO/CheckoutPage.resource

Test Setup        Abrir Aplicacion
Test Teardown     Cerrar Aplicacion

*** Test Cases***
Compra Exitosa de Mochila Sauce Labs
    [Documentation]     GERKINGN
    [Tags]    SMOKE    REGRESSION
    Log to Console    ${\n}Iniciando prueba en : ${PLATFORM}
    Given Ir A La Pantalla De Login
    And Ingresar Credenciales
    And Hacer Clic En Login
    Log to Console    ${\n}Login exitoso, navegando a productos...
    When Ordenar Productos Descendente  
    And Seleccionar Producto Mochila
    And Anadir Al Carrito
    And Ir Al Carrito
    And Iniciar Proceso Checkout
    And Completar Informacion Envio    John Doe    123 Main St    Anytown    12345    USA
    And Completar Metodo Pago    Pedro Perez    4111111111111111    12/27    123
    And Finalizar Compra
    Log to Console    ${\n}Proceso de pago completado...
    Then Validar Compra Exitosa