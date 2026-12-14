# Museo Ancestral

[Ver la demostración completa en YouTube](https://www.youtube.com/watch?v=Z07_u6wGGyg) · [Ir al minuto 3:02](https://www.youtube.com/watch?v=Z07_u6wGGyg&t=182s)

Museo Ancestral permite conocer el patrimonio arqueológico del Ecuador desde un celular, incluso sin conexión. El catálogo reúne **15 piezas de cinco culturas** y ofrece **10 modelos 3D** que se pueden observar en pantalla o superponer a la imagen de la cámara.

## Recorrido por la aplicación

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

## Tecnología y permisos

La aplicación usa Flutter y Dart. El [servicio de catálogo](lib/services/museum_catalog_service.dart) proporciona las fichas desde el dispositivo. La pieza elegida determina el modelo y la orientación del teléfono modifica su perspectiva.

| Recurso | Uso y alternativa |
|---|---|
| Cámara | Permite superponer objetos 3D. Si se deniega el permiso, se puede reintentar o importar una fotografía. |
| Acelerómetro y giroscopio | Ajustan la vista al inclinar el dispositivo. Se pueden pausar los sensores y usar los controles táctiles. |
| Ubicación | Permite registrar coordenadas en las fotos. Es opcional para recorrer el museo. |

## Ejecución en Android

Con Flutter, el SDK de Android y un dispositivo conectado con depuración USB, ejecuta desde la raíz del repositorio:

```bash
flutter pub get
flutter run
```

Para ejecutar las pruebas usa `flutter test`. Para generar el APK usa `flutter build apk --release`.

## Créditos

Proyecto desarrollado por Aribeth Villota a partir de [Fotos AR de Juan Pablo Zaldumbide](https://github.com/jzaldumbide/fotos_ar_flutter).
