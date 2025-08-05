<<<<<<< HEAD
# Gestión Uber & Personal

Aplicación Flutter para la gestión de ingresos, gastos y presupuesto, integrando Google Drive para sincronización en la nube.

## Funcionalidades principales

- Autenticación con Google (OAuth)
- Registro y visualización de ingresos/gastos por categoría (Uber, Personal)
- Definición y seguimiento de presupuesto mensual/anual
- Sincronización de datos con Google Drive
- Reportes y gráficas interactivas
- Manejo local/offline de datos

## Instalación y configuración

### Requisitos

- Flutter SDK
- Cuenta de Google y proyecto en Google Cloud Console
- Permisos Drive API habilitados

### Pasos

1. **Clona el repositorio**
    ```sh
    git clone https://github.com/TU_USUARIO/TU_REPOSITORIO.git
    cd TU_REPOSITORIO
    ```

2. **Instala dependencias**
    ```sh
    flutter pub get
    ```

3. **Configura las credenciales OAuth**
    - Ve a [Google Cloud Console](https://console.cloud.google.com/)
    - Crea un proyecto y habilita la API de Google Drive
    - Configura el OAuth consent screen y descarga el archivo de credenciales
    - Sigue la documentación de [google_sign_in](https://pub.dev/packages/google_sign_in) para Flutter

4. **Agrega los archivos de configuración**
    - Coloca los archivos de credenciales en las ubicaciones requeridas por Flutter y tus paquetes

5. **Ejecuta la app**
    ```sh
    flutter run
    ```

## Estructura de carpetas

```
lib/
  main.dart
  models/
    transaction.dart
    budget.dart
  providers/
    app_state.dart
  screens/
    login_screen.dart
    dashboard_screen.dart
    add_transaction_screen.dart
    budget_screen.dart
    report_screen.dart
  services/
    auth_service.dart
    google_drive_service.dart
    storage_service.dart
```

## Uso

1. Inicia sesión con Google.
2. Registra ingresos y gastos.
3. Define tu presupuesto y consulta reportes.
4. Los datos se sincronizan automáticamente con tu Google Drive.

## Personalización

- Puedes modificar las categorías en `transaction.dart`
- Cambia colores y estilos en las pantallas dentro de `screens/`
- Agrega más gráficas usando el paquete [fl_chart](https://pub.dev/packages/fl_chart)

## Créditos y licencia

Desarrollado por [Raul Herrán](https://github.com/RaulHerranP)  
Licencia MIT (modifica según tus necesidades)

---

¿Dudas o sugerencias?  
Abre un issue en GitHub o contacta al autor.
=======
# DRIVEFLUSH
>>>>>>> 216eba698a3f7c70af70476e1eb2dcb342a0624f
