# Museo Ancestral

[Ver la demostración completa en YouTube](https://www.youtube.com/watch?v=Z07_u6wGGyg) · [Ir al minuto 3:02](https://www.youtube.com/watch?v=Z07_u6wGGyg&t=182s)

Museo Ancestral permite conocer el patrimonio arqueológico del Ecuador desde un celular, incluso sin conexión. El catálogo reúne **15 piezas de cinco culturas** y ofrece **10 modelos 3D** que se pueden observar en pantalla o superponer a la imagen de la cámara.

[Descargar APK para Android (1.0.1)](https://github.com/Aribeth14/Museo_interactivo_Moviles_AVillota/releases/download/v1.0.1/Museo-Ancestral-1.0.1.apk) · [Consultar la versión en GitHub Releases](https://github.com/Aribeth14/Museo_interactivo_Moviles_AVillota/releases/tag/v1.0.1)

## Problema

Quien estudia una pieza arqueológica a partir de una fotografía solo ve un ángulo. Consultar su contexto histórico o compararla con piezas de otra cultura puede exigir una visita presencial o una conexión estable. Esto dificulta el estudio autónomo fuera del museo.

## Objetivos

El objetivo general es facilitar el aprendizaje del patrimonio ancestral ecuatoriano mediante una visita virtual desde el celular.

- Organizar las piezas por cultura y relacionar cada una con su época, material y significado.
- Permitir que el visitante examine modelos desde distintos ángulos mediante sensores o gestos.
- Evaluar lo aprendido con diez preguntas y recomendar contenidos para repasar.

## Propuesta de valor

Estudiantes y visitantes pueden consultar las fichas sin conexión, explorar una pieza en 3D sin conceder acceso a la cámara y volver a las salas que necesitan repasar. El recorrido se adapta al ritmo del visitante y a los recursos de su teléfono.

## Innovación

La misma pieza conecta la consulta histórica con la observación y la práctica. Por ejemplo, al elegir el cuenco de Valdivia se puede revisar su ficha, girar la recreación para observar la decoración y superponerla a una escena cotidiana. El desafío cultural completa el recorrido con retroalimentación y recomendaciones.

## Funcionalidades y capturas reales

Las siguientes capturas corresponden a la aplicación instalada en un teléfono Android.

<img align="right" src="docs/capturas/01-icono.png" width="114" alt="Icono dorado de Museo Ancestral en la pantalla de Android">

Abre **Museo Ancestral** y elige una pieza en **Explorar colección**. También puedes entrar por el mapa y tocar una de las cinco salas virtuales para ver las piezas de Valdivia, Chorrera, La Tolita, Jama-Coaque o Manteña.

<br clear="all">

| Inicio | Colección | Mapa del museo |
|:---:|:---:|:---:|
| <img src="docs/capturas/02-inicio.png" width="220" alt="Portada con los accesos al museo"> | <img src="docs/capturas/03-catalogo.png" width="220" alt="Buscador y filtros por cultura"> | <img src="docs/capturas/04-mapa.png" width="220" alt="Plano de las cinco salas alrededor del patio"> |

### Sala interactiva

En la ficha de una pieza con modelo 3D, selecciona **Explorar modelo 3D y AR**. Desliza para girar el objeto y pellizca para cambiar su tamaño. Con **Abrir cámara** puedes colocarlo sobre la escena, tomar una foto y consultarla en **Mi colección**.

### Desafío cultural

<img align="left" src="docs/capturas/08-desafio.png" width="155" alt="Pregunta sobre las figuras Jama-Coaque con la respuesta correcta marcada">

El desafío plantea diez preguntas sobre las culturas y las piezas del museo. Cada respuesta recibe retroalimentación inmediata. Al finalizar, la aplicación muestra la puntuación y recomienda qué culturas repasar.

<br clear="all">

## Arquitectura

La aplicación separa la interfaz, los datos y el dibujo de los modelos en módulos de Dart.

| Módulo | Responsabilidad |
|---|---|
| [Pantallas](lib/screens) y [componentes](lib/widgets) | Reciben la selección del visitante y presentan el catálogo, las fichas, la sala y el desafío. |
| [Modelos](lib/models) | Definen piezas, objetos 3D, preguntas, fotografías y datos de ubicación. |
| [Servicios](lib/services) | Buscan piezas, resuelven el modelo asociado, procesan sensores, guardan fotos y calculan resultados. |
| [Renderizado](lib/ar) | Transforma y proyecta la geometría de cada modelo sobre la pantalla. |

Al abrir una ficha, `MuseumExperienceService` comprueba si su identificador corresponde a un modelo disponible. Si existe, la sala combina el modelo con los gestos y la orientación de `ArSensorService`. Las piezas sin modelo conservan su ficha educativa.

## Tecnologías, APIs y sensores

La aplicación usa Flutter y Dart. El [servicio de catálogo](lib/services/museum_catalog_service.dart) proporciona las fichas desde el dispositivo. La pieza elegida determina el modelo y la orientación del teléfono modifica su perspectiva.

La API de contenido es interna. `MuseumCatalogService` ofrece `getPieces()`, `getCultures()` y `searchPieces()`. El catálogo está incluido en la aplicación y no consume una API REST externa.

| API o recurso | Uso y alternativa |
|---|---|
| Cámara (`camera`, `image_picker`) | Permite superponer objetos 3D. Si se deniega el permiso, se puede reintentar o importar una fotografía. |
| Acelerómetro y giroscopio (`sensors_plus`) | Ajustan la vista al inclinar el dispositivo. Se pueden pausar los sensores y usar los controles táctiles. |
| Ubicación (`geolocator`) | Permite registrar coordenadas en las fotos. Es opcional para recorrer el museo. |

## Instalación de la APK

1. Abre [GitHub Releases](https://github.com/Aribeth14/Museo_interactivo_Moviles_AVillota/releases/tag/v1.0.1) desde un teléfono con Android 7.0 o posterior (API 24).
2. En **Assets**, descarga `Museo-Ancestral-1.0.1.apk`. Los archivos de código fuente no son instaladores.
3. Abre la APK. Si Android lo solicita, autoriza la instalación desde la aplicación que abrió el archivo. Puedes revocar ese permiso al terminar.
4. Pulsa **Instalar** y abre **Museo Ancestral**. La cámara y la ubicación son opcionales para consultar el catálogo.

La versión académica 1.0.1 se compiló en modo release con una clave de depuración. Admite ARM de 32 y 64 bits y x86_64.

## Ejecución desde el código fuente

Con Flutter compatible con Dart 3.13, JDK 17, el SDK de Android y un dispositivo conectado con depuración USB, ejecuta:

```bash
git clone https://github.com/Aribeth14/Museo_interactivo_Moviles_AVillota.git
cd Museo_interactivo_Moviles_AVillota
flutter pub get
flutter run
```

Para generar el instalador ejecuta `flutter build apk --release`. Flutter lo guarda en `build/app/outputs/flutter-apk/app-release.apk`.

## Pruebas

Ejecuta `flutter test` desde la raíz del repositorio. Las 13 pruebas automatizadas pasaron en la versión 1.0.1.

| Archivo | Casos | Cobertura |
|---|---:|---|
| [Catálogo y evaluación](test/museum_test.dart) | 5 | Catálogo, puntuación, recomendaciones, identificador inexistente y cuestionario vacío. |
| [Interfaz](test/museum_layout_test.dart) | 3 | Mapa, filtros, ficha y desafío en una pantalla de 320 × 568. |
| [Interacción y gráficos](test/widget_test.dart) | 5 | Rotaciones, proyección, composición de imágenes, metadatos y selección de objetos. |

Para comprobar el manejo de errores en Android, deniega el permiso de cámara y abre la sala interactiva. La aplicación debe ofrecer reintentar o importar una foto. Para probar los controles manuales, pausa los sensores y comprueba que puedes girar y ampliar el modelo.

## Decisiones de diseño

- El catálogo local permite consultar fichas sin internet. Cambiar el contenido requiere distribuir una nueva versión.
- La superposición gráfica permite usar la cámara sin depender de un sistema de detección de superficies.
- El mapa virtual ofrece acceso por cultura y el buscador permite localizar una pieza por nombre.

## Uso de inteligencia artificial

Se utilizó ChatGPT con Codex para apoyar la programación en Flutter, revisar errores, preparar pruebas y redactar documentación. La ilustración de portada y el emblema se generaron con IA. Son recursos gráficos interpretativos. Las capturas de esta guía provienen del dispositivo real. La aplicación no necesita un servicio de IA durante la visita.

## Limitaciones y mejoras futuras

| Limitación actual | Mejora propuesta |
|---|---|
| Diez de las quince piezas tienen una recreación 3D. | Completar los modelos restantes y validar las recreaciones con especialistas. |
| La cámara muestra una superposición sin anclaje físico. | Incorporar detección de planos y anclaje espacial. |
| La orientación modifica la perspectiva y algunos fallos de sensores pueden pasar inadvertidos. | Mostrar información según el ángulo y ofrecer el modo manual automáticamente si faltan lecturas. |
| El contenido está incluido en la instalación. | Sincronizar una API remota con una copia local para mantener el uso sin conexión. |

## Créditos

Proyecto desarrollado por Aribeth Villota a partir de [Fotos AR de Juan Pablo Zaldumbide](https://github.com/jzaldumbide/fotos_ar_flutter).
