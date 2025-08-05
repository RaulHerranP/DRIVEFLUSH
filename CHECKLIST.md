# Checklist de verificación final para la app de gestión Uber & Personal

## 1. Autenticación y configuración
- [ ] Autenticación con Google funcionando (login/logout)
- [ ] Manejo correcto del estado del usuario en toda la app
- [ ] Proyecto y credenciales OAuth configurados en Google Cloud Console
- [ ] Permisos para Google Drive correctamente autorizados

## 2. Flujos principales
- [ ] Registro de ingresos y gastos desde el formulario
- [ ] Visualización correcta de dashboard con resumen de datos
- [ ] Acceso y navegación entre pantallas principales (dashboard, reportes, presupuesto, registro)

## 3. Almacenamiento y sincronización
- [ ] Guardado local de transacciones y presupuesto usando `shared_preferences`
- [ ] Sincronización de transacciones con Google Drive (subida y descarga)
- [ ] Sincronización de presupuesto con Google Drive (subida y descarga)
- [ ] Recuperar datos en el login desde Google Drive y mostrarlos correctamente

## 4. Reportes y gráficas
- [ ] Visualización de reportes con totales y filtro por periodo
- [ ] Gráficas de barra y línea implementadas con fl_chart
- [ ] Cálculo correcto de avance respecto al presupuesto

## 5. UX/UI y experiencia básica
- [ ] Validaciones en formularios (campos requeridos, tipos de datos)
- [ ] Manejo de errores y mensajes al usuario
- [ ] Diseño responsivo y navegación clara

## 6. Preparación para despliegue
- [ ] Configuración de assets, íconos y nombre de app
- [ ] Build y prueba en dispositivos (Android/iOS/web)
- [ ] Subida del código a GitHub con estructura clara
- [ ] Documentación y README actualizado

## 7. Documentación y soporte
- [ ] README con instrucciones de instalación, configuración y uso
- [ ] Comentarios en el código para desarrolladores futuros
- [ ] Licencia y aviso legal, si aplica

---

**Sugerencia:** Marca cada ítem a medida que avances y antes de publicar tu app.