# TODO App Flutter

Una aplicación móvil desarrollada en Flutter para la gestión de tareas personales. Permite a los usuarios crear, editar, completar y eliminar tareas, con funcionalidades adicionales como autenticación, perfiles personalizables, notificaciones y modo oscuro.

## Características

- **Autenticación**: Sistema de login y registro con usuarios predefinidos.
- **Gestión de Perfiles**: Edición de nombre, correo, biografía y foto de perfil con selección de imágenes desde la galería.
- **Gestión de Tareas**:
  - Crear tareas con título, fecha límite y prioridad (Alta, Media, Baja).
  - Marcar tareas como completadas.
  - Eliminar tareas mediante deslizamiento.
  - Ver detalles de cada tarea.
- **Filtros**: Filtrar tareas por estado (Todas, Pendientes, Completadas) o por prioridad.
- **Notificaciones**: Recordatorios automáticos para tareas en la fecha límite a las 9 AM.
- **Tema**: Soporte para modo claro y oscuro con persistencia de preferencias.
- **Almacenamiento Local**: Uso de SharedPreferences para guardar tareas, perfiles y configuraciones.

## Requisitos

- Flutter SDK (versión ^3.9.2 o superior).
- Dart SDK (incluido con Flutter).
- Dispositivo o emulador Android/iOS para ejecutar la aplicación.
- Para notificaciones, permisos de notificación en el dispositivo.

## Instalación

1. Clona el repositorio:

   ```
   git clone <url-del-repositorio>
   cd todo_app_flutter
   ```

2. Instala las dependencias:

   ```
   flutter pub get
   ```

3. Ejecuta la aplicación en modo desarrollo:
   ```
   flutter run
   ```

## Uso

1. **Inicio de Sesión**:

   - Usa uno de los usuarios predefinidos (ej. usuario1:1234, admin:admin123).
   - O crea una nueva cuenta en la pantalla de registro.

2. **Navegación**:

   - **Perfil**: Edita tu información personal y selecciona una foto de perfil.
   - **Tareas**: Gestiona tus tareas, agrega nuevas, marca como completadas o elimina.

3. **Agregar Tarea**:

   - Presiona el botón flotante "+" en la pantalla de tareas.
   - Ingresa título, selecciona fecha límite y prioridad.
   - La notificación se programará automáticamente.

4. **Filtros y Búsqueda**:

   - Usa el menú de filtros en la barra de aplicaciones para ver tareas específicas.

5. **Tema**:
   - Cambia entre modo claro y oscuro desde el menú lateral.

## Estructura del Proyecto

```
lib/
├── main.dart              # Punto de entrada de la aplicación, incluye login, registro y dashboard.
├── task_page.dart         # Pantalla principal para gestión de tareas.
├── task_detail_page.dart  # Pantalla de detalles de una tarea.
├── task_model.dart        # Modelo de datos para las tareas.
├── notification_service.dart # Servicio para manejar notificaciones locales.
└── theme_notifier.dart    # Notificador para el cambio de tema (modo oscuro).
```

- **Dependencias clave** (definidas en `pubspec.yaml`):
  - `shared_preferences`: Para almacenamiento local.
  - `image_picker`: Para seleccionar imágenes de perfil.
  - `provider`: Para gestión de estado (tema).
  - `flutter_local_notifications`: Para notificaciones.
  - `timezone`: Para manejo de zonas horarias en notificaciones.

## Despliegue

### Para Android

1. Genera el APK:

   ```
   flutter build apk
   ```

2. Instala el APK en un dispositivo Android.

### Para iOS

1. Configura el proyecto en Xcode.
2. Genera el IPA:

   ```
   flutter build ios
   ```

3. Instala en un dispositivo iOS.

### Para Web

1. Construye para web:

   ```
   flutter build web
   ```

2. Despliega en un servidor web (ej. Firebase Hosting).

## Contribución

1. Haz un fork del proyecto.
2. Crea una rama para tu feature (`git checkout -b feature/nueva-funcionalidad`).
3. Commit tus cambios (`git commit -m 'Agregar nueva funcionalidad'`).
4. Push a la rama (`git push origin feature/nueva-funcionalidad`).
5. Abre un Pull Request.

## Soporte

Para preguntas o problemas, contacta al desarrollador o abre un issue en el repositorio de GitHub.
