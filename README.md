# Catbreeds

Proyecto de Flutter para prueba técnica en Pragma con versión 3.41.2.

## Configuración

Este proyecto esta organizado usando los fundamentos de clean architecture donde se tiene las sigueintes carpetas padres:

    - Core: Archivos de configuración de la aplicación como las rutas, las llamadas a las apis y constantes
    - Features: Contenido modular para cada apartado del app (Solo para razas ahora)
    - Shared: Elementos compartidos dentro de todo el app como el thema, los widgets, etc.-

## Librerías utilizadas

El proyecto utiliza las siguientes librerías adicionales para mejorar la gestión de estado, la comunicación con APIs y la navegación dentro de la aplicación:

- **dio**  
  Cliente HTTP avanzado utilizado para realizar peticiones a APIs. Permite configurar interceptores, manejo centralizado de errores, logging y transformación de respuestas.

- **flutter_bloc**  
  Implementación del patrón **BLoC (Business Logic Component)** para la gestión del estado de la aplicación, separando la lógica de negocio de la capa de presentación.

- **equatable**  
  Facilita la comparación de objetos por valor en lugar de por referencia. Es especialmente útil en BLoC para evitar reconstrucciones innecesarias de la interfaz cuando los estados no cambian.

- **flutter_dotenv**  
  Permite manejar variables de entorno (por ejemplo, URLs de API o configuraciones de entorno) sin exponerlas directamente en el código fuente.

- **go_router**  
  Librería recomendada para la gestión de navegación declarativa en Flutter, permitiendo manejar rutas, redirecciones y deep links de forma estructurada.

- **url_launcher**  
  Permite abrir enlaces externos desde la aplicación, como páginas web, correos electrónicos o números telefónicos.

- **font_awesome_flutter**  
  Proporciona acceso a la biblioteca de iconos Font Awesome, ampliando las opciones de iconografía disponibles en la aplicación.

- **flutter_launcher_icons**  
  Herramienta utilizada para generar automáticamente los iconos de la aplicación para Android e iOS a partir de una imagen base.

## Datos Adicionales

Se ha decidido el uso de bloc con clean architecture de acuerdo a los requerimientos del puesto

## Descarga APK AQUI

- [Enlace de descarga de APK](https://drive.google.com/drive/folders/1fLDJrn3W2240obpsgRBt1SHYWp-05ib8?usp=sharing)
