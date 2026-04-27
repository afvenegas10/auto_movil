*** Settings ***
Library    AppiumLibrary

*** Variables ***
# Configuración de Servidor y Plataforma
${REMOTE_URL}         http://localhost:4723
${PLATFORM}           Android    # Cambiar a 'iOS' para pruebas en Mac

# Datos de Android (Tu dispositivo físico)
${ANDROID_DEVICE}     emulator-5554
${ANDROID_AUTOMATION}  UiAutomator2
${ANDROID_APP}        ${EXECDIR}/App/Android-MyDemoAppRN.1.3.0.build-244.apk
${APP_PACKAGE}        com.saucelabs.mydemoapp.rn
${APP_ACTIVITY}       com.saucelabs.mydemoapp.rn.MainActivity

# Datos de iOS (Preparado para el futuro)
${IOS_DEVICE}         iPhone 15
${IOS_AUTOMATION}     XCUITest
${IOS_APP}            ${EXECDIR}/App/myme-demo-app-ios.app

*** Keywords ***
Abrir Aplicacion
    [Documentation]    Configura la apertura dinámica según la plataforma seleccionada
    IF    '${PLATFORM}' == 'Android'
        Open Application    ${REMOTE_URL}
        ...    platformName=Android
        ...    automationName=${ANDROID_AUTOMATION}
        ...    deviceName=${ANDROID_DEVICE}
        ...    udid=${ANDROID_DEVICE}
        ...    app=${ANDROID_APP}
        ...    appPackage=${APP_PACKAGE}
        ...    appActivity=${APP_ACTIVITY}
        ...    noReset=false
    ELSE IF    '${PLATFORM}' == 'iOS'
        Open Application    ${REMOTE_URL}
        ...    platformName=iOS
        ...    automationName=${IOS_AUTOMATION}
        ...    deviceName=${IOS_DEVICE}
        ...    app=${IOS_APP}
        ...    noReset=false
    END

Cerrar Aplicacion
    [Documentation]    Cierra la aplicación y la sesión del driver
    Close Application

#robot -v PLATFORM:Android --console quiet -d Results Tests/CheckoutTest.robot
#appium --log-level error    --log-no-colors    
