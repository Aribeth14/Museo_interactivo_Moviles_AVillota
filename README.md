# Museo Interactivo

Propuesta de una app Flutter para recorrer un museo desde el celular. El visitante podrá explorar las piezas por sala, consultar sus fichas y, en algunas exhibiciones, abrir una vista con cámara para interactuar con una representación digital de la pieza.

Este primer commit documenta la idea y toma como punto de partida [Fotos AR de Juan Pablo Zaldumbide](https://github.com/jzaldumbide/fotos_ar_flutter). La base incluye cámara, superposición de objetos 3D y galería de fotos. El catálogo del museo, las fichas y su integración con la cámara corresponden a etapas futuras.

## Análisis del problema

- **Usuarios:** visitantes, especialmente familias y estudiantes que recorren el museo a su ritmo. El personal del museo prepara el contenido de las fichas.
- **Necesidad:** identificar las piezas y entender su contexto durante el recorrido, incluso cuando hay poca conexión.
- **Solución actual de referencia:** cartelas junto a las piezas y visitas guiadas con horarios definidos.
- **Propuesta de valor:** reunir las fichas en un catálogo que se pueda consultar sin conexión y añadir una interacción visual opcional para piezas seleccionadas.

| Alternativa | Ventaja | Limitación |
| --- | --- | --- |
| Códigos QR que abren fichas en una web | Se accede sin instalar una app y el museo puede actualizar el contenido de forma centralizada. | Requiere señalización física y, para una primera visita a la web, conexión. |
| App Flutter con catálogo local y cámara opcional | Permite consultar las fichas sin conexión y reutilizar la cámara y la superposición 3D de la base. | Requiere instalar la app y publicar una versión nueva para actualizar el catálogo incluido. |

Se elige la app Flutter para el prototipo porque permite recorrer el catálogo sin conexión y probar la interacción visual con el código que ya existe.

## Diseño propuesto

~~~mermaid
flowchart TD
    Inicio["Inicio"] --> Catalogo["Catálogo por salas"]
    Catalogo --> Ficha["Ficha de la pieza"]
    Local[("Almacenamiento local:  fichas JSON e imágenes")] --> Repositorio["Servicio de catálogo"]
    Repositorio --> Catalogo
    Repositorio --> Ficha
    Ficha --> Vista["Vista interactiva opcional"]
    Ficha --> Gestos["Vista 3D con gestos"]
    Vista --> Permisos["Servicio de cámara y permisos"]
    Permisos -->|Permiso concedido| Camara["API de cámara del dispositivo"]
    Permisos -->|Permiso denegado| Gestos
    Camara -->|Imagen en vivo| Render["Renderizador de superposición 3D"]
    Sensor["Acelerómetro mediante sensors_plus"] -->|Inclinación, si está disponible| Render
    Ficha -->|Modelo asociado| Render
    Render -->|Imagen y objeto superpuesto| Vista
~~~

El catálogo se cargará desde los recursos incluidos con la app. La cámara y el acelerómetro se usarán en la vista interactiva. La primera versión funcionará sin una API remota y los gestos permitirán manipular el objeto si el dispositivo carece de sensor.

## Implementación incremental

1. **Primer commit:** documentar el proyecto y conservar la app de fotografía AR como referencia técnica.
2. **Catálogo:** crear un conjunto de fichas de ejemplo, organizarlas por sala y construir el flujo de inicio, catálogo y detalle.
3. **Vista interactiva:** vincular una pieza de ejemplo con un objeto 3D, reutilizar la cámara e implementar el respaldo con gestos.
4. **Validación:** ejecutar los cinco casos del museo en un dispositivo, registrar resultados y repetir las pruebas que requieran correcciones.

| Decisión | Alternativas | Elección y justificación | Consecuencia |
| --- | --- | --- | --- |
| Origen del catálogo | Archivos locales o API remota | JSON e imágenes locales para consultar las fichas sin internet. | Actualizar el contenido incluido implica distribuir una nueva versión. |
| Interacción con piezas | Superposición 3D sobre la cámara o anclaje espacial con ARCore/ARKit | Reutilizar la superposición de la base para probar primero la interacción. | El objeto se dibuja sobre la vista de cámara y no queda anclado a la pieza física. |
| Acceso a la cámara | Solicitar permiso al iniciar o al abrir la vista interactiva | Solicitarlo al abrir la vista, cuando el visitante conoce su propósito. | Hay que gestionar la denegación y ofrecer una vista 3D con gestos. |

## Validación prevista

Los casos del museo se ejecutarán cuando se implementen los flujos correspondientes. La tabla queda como registro para completar con los resultados y volver a probar tras cada corrección.

| Caso | Entrada o condición | Resultado esperado | Resultado observado | Corrección |
| --- | --- | --- | --- | --- |
| N1 · Catálogo | Activar modo avión y abrir una sala con fichas incluidas. | Aparecen las piezas y sus imágenes. | Pendiente | Pendiente |
| N2 · Detalle | Seleccionar una pieza del catálogo. | Se muestra el nombre, la imagen y el contexto de la pieza elegida. | Pendiente | Pendiente |
| N3 · Vista interactiva | Abrir una pieza con modelo, aceptar el permiso e inclinar el celular con acelerómetro. | Se muestra la cámara con el objeto superpuesto y este responde a la inclinación. | Pendiente | Pendiente |
| E1 · Permiso denegado | Rechazar el permiso de cámara. | Se explica qué ocurrió y se ofrece la vista 3D con gestos. | Pendiente | Pendiente |
| E2 · Pieza inexistente | Intentar abrir un identificador ausente del catálogo. | Aparece un mensaje claro y se puede volver al catálogo sin que la app se cierre. | Pendiente | Pendiente |

## Reflexión

- **Dificultades previstas:** adaptar una base centrada en fotografía a un recorrido por salas y probar permisos y sensores en distintos dispositivos.
- **Limitaciones iniciales:** catálogo pequeño, contenido incluido en la app y superposición 3D sin anclaje físico.
- **Alternativas descartadas para el prototipo:** catálogo web por QR y anclaje con ARCore/ARKit. Se pueden reconsiderar cuando haya acceso a las salas y a dispositivos para probarlos.
- **Mejoras futuras:** audioguías con transcripción, mayor accesibilidad y actualización del catálogo desde un servicio remoto con caché local.
- **Conocimientos útiles para la prueba:** navegación en Flutter, lectura de JSON, manejo de permisos y sensores, y registro de casos normales y de error.

## Ejecutar la base

Abre una terminal en la carpeta que contiene `pubspec.yaml` y ejecuta:

~~~bash
flutter pub get
flutter run
~~~
