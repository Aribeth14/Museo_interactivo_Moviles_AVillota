import '../models/museum_piece.dart';

class MuseumCatalogService {
  static const List<MuseumPiece> _pieces = [
    // CULTURA VALDIVIA

    MuseumPiece(
      id: '1',
      name: 'Venus de Valdivia',
      culture: 'Valdivia',
      period: 'Formativo',
      material: 'Cerámica',
      region: 'Costa ecuatoriana',
      historicalDate: '2700–1400 a. C.',
      image: 'assets/museum/valdivia.jpg',
      modelId: 'valdivia_venus',

      description:
          'La Venus de Valdivia es una representación femenina '
          'perteneciente a una de las primeras tradiciones cerámicas '
          'de América. Estas figuras fueron elaboradas por comunidades '
          'que habitaron la costa ecuatoriana y desarrollaron conocimientos '
          'relacionados con la agricultura y la producción artesanal. '
          'Su estudio permite conocer las expresiones artísticas de '
          'las antiguas sociedades del Ecuador.',

      characteristics:
          'Las figurillas presentan formas humanas estilizadas, '
          'peinados elaborados y rasgos faciales sencillos. Los artesanos '
          'trabajaban la arcilla para representar diferentes características '
          'corporales. Algunas figurillas fueron pulidas o decoradas '
          'con pigmentos.',

      culturalMeaning:
          'Estas representaciones se han relacionado con la fertilidad, '
          'la maternidad y diferentes prácticas rituales. También se '
          'considera que pudieron formar parte de ceremonias vinculadas '
          'con el nacimiento y la curación. Sin embargo, su función '
          'exacta continúa siendo investigada.',

      culturalImportance:
          'Las Venus permiten comprender el desarrollo de la cerámica '
          'y las expresiones simbólicas de las comunidades ancestrales. '
          'Constituyen un importante testimonio del patrimonio arqueológico '
          'ecuatoriano y ayudan a reconocer la creatividad de sus '
          'primeros habitantes.',

      funFact:
          'Algunas figurillas fueron elaboradas inicialmente en piedra. '
          'Sus diferentes peinados constituyen uno de sus rasgos '
          'artísticos más reconocibles.',

      sourceUrl: 'https://art.thewalters.org/object/2009.20.230/',
    ),

    // CULTURA CHORRERA
    MuseumPiece(
      id: '2',
      name: 'Vasija ceremonial',
      culture: 'Chorrera',
      period: 'Formativo',
      material: 'Cerámica',
      region: 'Costa ecuatoriana',
      historicalDate: 'Contexto cultural: 1100–300 a. C.',
      image: 'assets/museum/chorrera.png',
      modelId: 'chorrera_vessel',

      description:
          'Las vasijas de la cultura Chorrera representan una importante '
          'manifestación del desarrollo artesanal del antiguo Ecuador. '
          'Estas comunidades perfeccionaron el trabajo con arcilla y '
          'crearon recipientes de diferentes formas, destinados tanto '
          'a actividades cotidianas como a posibles prácticas ceremoniales. '
          'Su producción demuestra una estrecha relación entre la '
          'utilidad de los objetos y la expresión artística.',

      characteristics:
          'La cerámica Chorrera se distingue por sus superficies '
          'cuidadosamente trabajadas, formas variadas y acabados pulidos. '
          'Los recipientes podían incorporar diseños geométricos, '
          'representaciones humanas y elementos inspirados en animales. '
          'La forma del cuerpo y de la abertura dependía de la '
          'función prevista para cada recipiente.',

      culturalMeaning:
          'Las vasijas pudieron participar en reuniones comunitarias, '
          'ofrendas y actividades relacionadas con la preparación o '
          'conservación de sustancias. Su uso ceremonial debe interpretarse '
          'considerando el contexto arqueológico de cada hallazgo.',

      culturalImportance:
          'Estos objetos permiten estudiar la evolución de las técnicas '
          'cerámicas y la capacidad de transformar materiales naturales '
          'en elementos funcionales y decorativos. También ofrecen '
          'información sobre las costumbres de las comunidades del '
          'periodo Formativo.',

      funFact:
          'Los artesanos Chorrera desarrollaron recipientes con formas '
          'inspiradas en frutos, animales y otros elementos naturales.',

      sourceUrl: 'https://www.metmuseum.org/art/collection/search/316444',
    ),

    // CULTURA LA TOLITA
    MuseumPiece(
      id: '3',
      name: 'Máscara de oro',
      culture: 'La Tolita',
      period: 'Desarrollo Regional',
      material: 'Oro',
      region: 'Esmeraldas y costa sur de Colombia',
      historicalDate: 'Contexto cultural: 400 a. C.–400 d. C.',
      image: 'assets/museum/tolita.jpg',
      modelId: 'tolita_mask',

      description:
          'Las máscaras metálicas asociadas con La Tolita forman parte '
          'de una tradición artesanal desarrollada en la costa norte '
          'del Ecuador y el sur de Colombia. Sus habitantes adquirieron '
          'conocimientos especializados sobre el trabajo de los metales, '
          'elaborando adornos y objetos que podían expresar prestigio '
          'social. El oro destacó por sus propiedades físicas y por '
          'las posibilidades decorativas que ofrecía.',

      characteristics:
          'Las máscaras podían elaborarse mediante el martillado de '
          'láminas metálicas y la creación de relieves. Estas técnicas '
          'permitían representar ojos, nariz, boca y otros elementos '
          'del rostro. Algunas incorporaban adornos adicionales que '
          'aumentaban su complejidad visual.',

      culturalMeaning:
          'Los objetos de oro se relacionan frecuentemente con '
          'personajes de importancia social y actividades ceremoniales. '
          'Las máscaras pudieron expresar identidades, creencias o '
          'formas de autoridad. Su función concreta depende de las '
          'circunstancias en las que fueron encontradas.',

      culturalImportance:
          'Estas piezas permiten reconocer los conocimientos técnicos '
          'de los antiguos metalurgistas y estudiar la relación entre '
          'el arte, el poder y la organización social. También muestran '
          'que las sociedades prehispánicas desarrollaron tecnologías '
          'especializadas antes de la llegada europea.',

      funFact:
          'La tradición metalúrgica de la región también produjo '
          'objetos que combinaban oro con otros metales, incluido '
          'el platino.',

      sourceUrl: 'https://artistproject.metmuseum.org/toah/ht/05/san.html',
    ),

    // CULTURA JAMA-COAQUE
    MuseumPiece(
      id: '4',
      name: 'Figura ceremonial',
      culture: 'Jama-Coaque',
      period: 'Desarrollo Regional',
      material: 'Cerámica y posibles pigmentos',
      region: 'Norte de Manabí',
      historicalDate: 'Contexto cultural: Desarrollo Regional',
      image: 'assets/museum/jama.jpg',
      modelId: 'jama_figure',

      description:
          'Las figuras ceremoniales de Jama-Coaque constituyen una '
          'fuente importante para conocer las sociedades que habitaron '
          'la costa ecuatoriana. Sus representaciones incluyen personas '
          'con diferentes vestimentas, actividades y adornos. Estas '
          'esculturas permiten acercarse a aspectos de la vida cotidiana '
          'y de las prácticas colectivas que no siempre pueden '
          'reconstruirse mediante otros restos arqueológicos.',

      characteristics:
          'Las figuras pueden presentar tocados, collares, pendientes '
          'y prendas cuidadosamente representadas. Los artesanos '
          'utilizaban moldes y añadían detalles decorativos a las '
          'superficies. Algunas esculturas conservan rastros de '
          'pigmentos aplicados después de la cocción.',

      culturalMeaning:
          'La vestimenta y los adornos pudieron comunicar diferencias '
          'de identidad, ocupación o posición social. Algunas figuras '
          'se interpretan como representaciones de músicos, autoridades '
          'o participantes en ceremonias. No todas tuvieron '
          'necesariamente la misma función.',

      culturalImportance:
          'Estas esculturas ofrecen información sobre la diversidad '
          'de personajes presentes en Jama-Coaque y sobre la '
          'especialización de sus artesanos. Su conservación contribuye '
          'al conocimiento de las expresiones culturales anteriores '
          'a la conquista española.',

      funFact:
          'Algunas figuras Jama-Coaque presentan una decoración '
          'frontal mucho más detallada que la parte posterior.',

      sourceUrl: 'https://www.metmuseum.org/art/collection/search/314183',
    ),

    // CULTURA MANTEÑA
    MuseumPiece(
      id: '5',
      name: 'Silla ceremonial en U',
      culture: 'Manteña',
      period: 'Integración',
      material: 'Piedra',
      region: 'Manabí, costa ecuatoriana',
      historicalDate: 'Contexto cultural: 700–1500 d. C.',
      image: 'assets/museum/mantena.jpg',
      modelId: 'mantena_seat',

      description:
          'La silla ceremonial en U es uno de los objetos más '
          'representativos de la cultura Manteña. Estas piezas fueron '
          'elaboradas mediante el trabajo de la piedra y se han '
          'encontrado en importantes centros arqueológicos de la '
          'costa ecuatoriana. Su presencia permite estudiar la '
          'organización de los espacios colectivos y las diferencias '
          'de autoridad dentro de las comunidades prehispánicas.',

      characteristics:
          'Su elemento principal es un asiento curvado cuyos extremos '
          'se elevan formando una U. La estructura puede descansar '
          'sobre una base tallada con representaciones humanas, '
          'animales o seres simbólicos. Su elaboración exigía '
          'planificación, herramientas adecuadas y conocimientos '
          'sobre las propiedades de la piedra.',

      culturalMeaning:
          'Estas sillas se interpretan como posibles símbolos de '
          'autoridad y prestigio. La posición de una persona sentada '
          'en determinados espacios pudo expresar su participación '
          'especial en reuniones, decisiones comunitarias o ceremonias.',

      culturalImportance:
          'Las sillas manteñas permiten comprender cómo los objetos '
          'materiales podían comunicar relaciones de poder. También '
          'constituyen una evidencia del desarrollo de la escultura '
          'en piedra y de la capacidad organizativa de estas '
          'sociedades costeras.',

      funFact:
          'Se han encontrado conjuntos de sillas manteñas en centros '
          'arqueológicos como Cerros Hojas-Jaboncillo y Agua Blanca.',

      sourceUrl: 'https://www.metmuseum.org/es/essays/power-coastal-ecuador',
    ),

    MuseumPiece(
      id: '6',
      name: 'Cuenco de cerámica',
      culture: 'Valdivia',
      period: 'Formativo',
      material: 'Cerámica',
      region: 'Costa ecuatoriana',
      historicalDate: 'Contexto cultural: Formativo temprano',
      image: 'assets/museum/valdivia_cuenco.jpg',
      modelId: 'valdivia_bowl',

      description:
          'Los cuencos de cerámica permiten conocer una dimensión '
          'cotidiana de la cultura Valdivia. La fabricación de '
          'recipientes representó un avance tecnológico que facilitó '
          'la preparación, conservación y presentación de diferentes '
          'productos. Su existencia refleja la capacidad de estas '
          'comunidades para aprovechar los recursos disponibles '
          'en su entorno y desarrollar soluciones para sus '
          'necesidades diarias.',

      characteristics:
          'Un cuenco suele presentar una abertura amplia y un '
          'cuerpo redondeado que facilita el acceso a su contenido. '
          'Los artesanos podían modificar el grosor de las paredes, '
          'la forma del borde y el acabado superficial. Algunas '
          'piezas incorporaban líneas o decoraciones realizadas '
          'sobre la arcilla antes de endurecerse.',

      culturalMeaning:
          'Estos recipientes pudieron intervenir en actividades '
          'domésticas y encuentros comunitarios. Dependiendo de '
          'sus dimensiones, decoración y lugar de hallazgo, '
          'también pudieron utilizarse para presentar alimentos '
          'u otros productos en ocasiones especiales.',

      culturalImportance:
          'El estudio de los cuencos ayuda a identificar cambios '
          'en las técnicas de producción y en las actividades '
          'de las comunidades. Los fragmentos cerámicos son '
          'especialmente útiles para comparar ocupaciones humanas '
          'y reconstruir aspectos de la vida antigua.',

      funFact:
          'Incluso un pequeño fragmento de cerámica puede aportar '
          'información sobre la forma, decoración y fabricación '
          'del recipiente original.',

      sourceUrl: 'https://art.thewalters.org/browse/place/ecuador/',
    ),

    MuseumPiece(
      id: '7',
      name: 'Figurilla de piedra',
      culture: 'Valdivia',
      period: 'Formativo',
      material: 'Piedra',
      region: 'Costa ecuatoriana',
      historicalDate: 'Contexto cultural: Formativo temprano',
      image: 'assets/museum/valdivia_piedra.jpg',

      description:
          'Las figurillas de piedra forman parte de las expresiones '
          'artísticas tempranas asociadas con la cultura Valdivia. '
          'Su elaboración muestra que las comunidades ancestrales '
          'experimentaron con diferentes materiales para representar '
          'formas humanas. A diferencia de la arcilla, la piedra '
          'requiere retirar o desgastar parte del material hasta '
          'obtener la figura deseada.',

      characteristics:
          'Estas representaciones suelen presentar formas compactas '
          'y rasgos corporales simplificados. Los detalles pueden '
          'realizarse mediante incisiones, desgaste y pulido. '
          'La dureza del material condiciona el proceso de '
          'fabricación y las posibilidades de representar '
          'elementos pequeños.',

      culturalMeaning:
          'Las figuras humanas pudieron tener significados '
          'relacionados con la identidad, las creencias o '
          'las prácticas comunitarias. Sin embargo, no es '
          'posible determinar una función única para todas '
          'las figurillas únicamente a partir de su apariencia.',

      culturalImportance:
          'Su estudio permite comparar las formas de representación '
          'realizadas en piedra y cerámica. También ayuda a '
          'comprender cómo los artesanos adaptaban sus conocimientos '
          'a las propiedades de cada material. Estas piezas '
          'constituyen testimonios de la creatividad y capacidad '
          'técnica de las sociedades tempranas del Ecuador.',

      funFact:
          'La talla y el modelado son procesos diferentes: '
          'en la piedra se retira material, mientras que '
          'en la arcilla se puede añadir y modificar la forma.',

      sourceUrl: 'https://art.thewalters.org/browse/place/ecuador/',
    ),

    MuseumPiece(
      id: '8',
      name: 'Botella silbato',
      culture: 'Chorrera',
      period: 'Formativo',
      material: 'Cerámica',
      region: 'Costa ecuatoriana',
      historicalDate: 'Contexto cultural: 1100–300 a. C.',
      image: 'assets/museum/chorrera_silbato.jpg',
      modelId: 'chorrera_whistle',

      description:
          'Las botellas silbato constituyen una expresión de '
          'la relación entre la cerámica y el sonido en '
          'las sociedades prehispánicas. Estos recipientes '
          'combinaban una estructura artesanal con mecanismos '
          'capaces de generar sonidos. Su fabricación requería '
          'comprender de manera práctica el comportamiento '
          'del aire dentro de espacios cerrados y conductos.',

      characteristics:
          'Una botella silbato puede incluir cámaras internas, '
          'aberturas y conductos que permiten el desplazamiento '
          'del aire. En determinados diseños, el movimiento '
          'del líquido dentro del recipiente contribuye a '
          'producir el sonido. La forma exterior puede '
          'representar animales, personas u otros elementos.',

      culturalMeaning:
          'Los sonidos pudieron formar parte de ceremonias, '
          'actividades colectivas o expresiones musicales. '
          'También es posible que algunas piezas imitaran '
          'sonidos del entorno natural. Estas interpretaciones '
          'dependen del diseño y del contexto de cada objeto.',

      culturalImportance:
          'Las botellas silbato muestran que los artesanos '
          'desarrollaron conocimientos acústicos junto con '
          'sus habilidades cerámicas. Su estudio reúne '
          'disciplinas como la arqueología, la música y '
          'la física, permitiendo explorar el patrimonio '
          'sonoro de las antiguas comunidades ecuatorianas.',

      funFact:
          'Algunas botellas silbato pueden producir sonidos '
          'mediante el desplazamiento del agua y del aire '
          'sin necesidad de soplar directamente.',

      sourceUrl: 'https://biblioteca.uhemisferios.edu.ec/cgi-bin/koha/opac-detail.pl?biblionumber=20535',
    ),

    MuseumPiece(
      id: '9',
      name: 'Figura zoomorfa',
      culture: 'Chorrera',
      period: 'Formativo',
      material: 'Cerámica',
      region: 'Costa ecuatoriana',
      historicalDate: 'Contexto cultural: 1100–300 a. C.',
      image: 'assets/museum/chorrera_animal.jpg',
      modelId: 'chorrera_animal',

      description:
          'Las figuras zoomorfas son representaciones artísticas '
          'inspiradas en animales. Dentro de la tradición '
          'Chorrera, estas formas podían incorporarse a '
          'recipientes o aparecer como elementos escultóricos. '
          'Su existencia refleja la observación del entorno '
          'natural y la capacidad de transformar características '
          'de los seres vivos en diseños elaborados con arcilla.',

      characteristics:
          'Los artesanos podían representar cabezas, extremidades, '
          'colas y otras características reconocibles de '
          'los animales. Algunas formas eran realistas, '
          'mientras que otras simplificaban o exageraban '
          'determinados rasgos. La decoración y el pulido '
          'contribuían a destacar los detalles de las figuras.',

      culturalMeaning:
          'Los animales pudieron tener importancia alimentaria, '
          'social o simbólica para las comunidades. Su '
          'representación artística permite explorar posibles '
          'relaciones entre las personas y la naturaleza, '
          'aunque no siempre es posible identificar el '
          'significado particular de cada especie representada.',

      culturalImportance:
          'Estas piezas proporcionan información sobre la '
          'imaginación de los artesanos y las formas '
          'de observar el ambiente. También permiten estudiar '
          'cómo las representaciones naturales se integraban '
          'en objetos funcionales y decorativos durante '
          'el periodo Formativo.',

      funFact:
          'Existen recipientes Chorrera que incorporan pequeñas '
          'figuras de animales directamente sobre sus bordes '
          'y superficies interiores.',

      sourceUrl: 'https://www.metmuseum.org/art/collection/search/316444',
    ),

    MuseumPiece(
      id: '10',
      name: 'Figura antropomorfa',
      culture: 'La Tolita',
      period: 'Desarrollo Regional',
      material: 'Cerámica',
      region: 'Esmeraldas y costa sur de Colombia',
      historicalDate: 'Contexto cultural: 400 a. C.–400 d. C.',
      image: 'assets/museum/tolita_figura.jpg',

      description:
          'Las figuras antropomorfas de La Tolita representan '
          'personajes humanos y constituyen una fuente '
          'arqueológica para estudiar las sociedades de '
          'la costa norte del Ecuador. A través de '
          'sus formas corporales y expresiones, los '
          'artesanos dejaron testimonios materiales de '
          'personas con diferentes edades, apariencias '
          'y posibles posiciones dentro de la comunidad.',

      characteristics:
          'La tradición escultórica de La Tolita incluye '
          'representaciones con detalles faciales y corporales '
          'cuidadosamente elaborados. Algunas piezas muestran '
          'posturas sentadas, adornos o rasgos de edad '
          'avanzada. Las partes del cuerpo podían fabricarse '
          'por separado y unirse durante el modelado.',

      culturalMeaning:
          'Las representaciones humanas permiten explorar '
          'posibles diferencias de identidad y autoridad. '
          'Algunas esculturas de ancianos han sido '
          'interpretadas como personajes de prestigio '
          'o especialistas religiosos. Estas identificaciones '
          'son interpretaciones arqueológicas, no certezas '
          'aplicables a todas las figuras.',

      culturalImportance:
          'Su estudio ayuda a comprender las formas '
          'de representación del cuerpo humano y la '
          'organización de las sociedades antiguas. '
          'También evidencia la capacidad de los '
          'artesanos para expresar características individuales '
          'mediante materiales como la arcilla.',

      funFact:
          'Algunas esculturas de La Tolita conservan '
          'orificios donde originalmente pudieron colocarse '
          'adornos metálicos.',

      sourceUrl: 'https://www.metmuseum.org/art/collection/search/314299',
    ),

    MuseumPiece(
      id: '11',
      name: 'Ornamento de oro',
      culture: 'La Tolita',
      period: 'Desarrollo Regional',
      material: 'Oro',
      region: 'Costa norte del Ecuador',
      historicalDate: 'Contexto cultural: 400 a. C.–400 d. C.',
      image: 'assets/museum/tolita_oro.jpg',
      modelId: 'tolita_ornament',

      description:
          'Los ornamentos metálicos de La Tolita muestran '
          'el desarrollo de actividades artesanales especializadas '
          'en las sociedades prehispánicas. La elaboración '
          'de adornos requería conocer las propiedades '
          'de los metales y aplicar procedimientos '
          'que permitieran modificar su forma. Estos '
          'objetos podían formar parte de la presentación '
          'personal de determinados miembros de la comunidad.',

      characteristics:
          'Entre los ornamentos metálicos prehispánicos se '
          'encuentran pendientes, narigueras, collares y '
          'otros elementos decorativos. El oro podía '
          'trabajarse en láminas delgadas y recibir '
          'formas variadas. La decoración dependía de '
          'la técnica empleada y del diseño '
          'concebido por el artesano.',

      culturalMeaning:
          'Los adornos pudieron comunicar identidad, '
          'prestigio o pertenencia a determinados grupos. '
          'Su presencia en representaciones humanas permite '
          'explorar la importancia de la apariencia '
          'personal en las relaciones sociales. No '
          'todos los ornamentos tuvieron necesariamente '
          'una finalidad religiosa.',

      culturalImportance:
          'Estas piezas permiten estudiar el conocimiento '
          'de los materiales y la especialización '
          'de los trabajadores del metal. También '
          'contribuyen a comprender cómo los bienes '
          'artesanales podían adquirir valor social '
          'más allá de su función decorativa.',

      funFact:
          'La maleabilidad del oro permite transformarlo '
          'en láminas delgadas mediante el trabajo '
          'cuidadoso del metal.',

      sourceUrl: 'https://artistproject.metmuseum.org/toah/ht/05/san.html',
    ),

    MuseumPiece(
      id: '12',
      name: 'Representación de un chamán',
      culture: 'Jama-Coaque',
      period: 'Desarrollo Regional',
      material: 'Cerámica',
      region: 'Norte de Manabí',
      historicalDate: 'Contexto cultural: Desarrollo Regional',
      image: 'assets/museum/jama_chaman.jpg',

      description:
          'Las representaciones de posibles especialistas rituales '
          'forman parte del repertorio artístico de '
          'Jama-Coaque. Estas figuras permiten aproximarse '
          'a las creencias y prácticas ceremoniales '
          'de las sociedades prehispánicas. La identificación '
          'de un personaje como chamán se realiza '
          'mediante la interpretación de sus atributos '
          'y la comparación con otras evidencias arqueológicas.',

      characteristics:
          'Las figuras pueden incorporar tocados, adornos, '
          'objetos sostenidos con las manos y '
          'vestimentas particulares. Estos elementos ayudan '
          'a diferenciar visualmente a los personajes. '
          'Las posturas corporales también pueden aportar '
          'información sobre las actividades que '
          'se intentaron representar.',

      culturalMeaning:
          'Los especialistas rituales pudieron intervenir '
          'en actividades relacionadas con las creencias '
          'colectivas, la interpretación del entorno '
          'y la vida espiritual. Sin embargo, '
          'la presencia de una vestimenta elaborada '
          'no demuestra por sí sola que '
          'una figura represente a un chamán.',

      culturalImportance:
          'Estas representaciones ayudan a estudiar '
          'la diversidad de funciones sociales y '
          'las formas en que las comunidades '
          'expresaban sus creencias. También muestran '
          'la importancia de analizar los objetos '
          'junto con su contexto arqueológico.',

      funFact:
          'Los detalles de una figura, como '
          'los objetos que sostiene, pueden ofrecer '
          'pistas para interpretar su posible función.',

      sourceUrl: 'https://www.metmuseum.org/es/essays/power-coastal-ecuador',
    ),

    MuseumPiece(
      id: '13',
      name: 'Vasija decorada',
      culture: 'Jama-Coaque',
      period: 'Desarrollo Regional',
      material: 'Cerámica',
      region: 'Manabí, costa ecuatoriana',
      historicalDate: 'Contexto cultural: Desarrollo Regional',
      image: 'assets/museum/jama_vasija.jpg',

      description:
          'Las vasijas decoradas de Jama-Coaque permiten '
          'observar la combinación de conocimientos '
          'técnicos y expresiones artísticas dentro '
          'de la producción cerámica. Estos recipientes '
          'podían presentar formas complejas y '
          'elementos ornamentales que los diferenciaban '
          'de otros objetos utilizados en las '
          'actividades cotidianas de la comunidad.',

      characteristics:
          'La decoración podía realizarse mediante '
          'el modelado de relieves, la incorporación '
          'de elementos adicionales y el tratamiento '
          'de las superficies. Algunos recipientes '
          'incluían figuras humanas o animales. '
          'El diseño debía considerar tanto '
          'la apariencia como la estabilidad '
          'de la estructura cerámica.',

      culturalMeaning:
          'Las vasijas decoradas pudieron participar '
          'en actividades domésticas, reuniones especiales '
          'o ceremonias. Los elementos ornamentales '
          'podían transmitir referencias reconocibles '
          'para las personas de la comunidad. '
          'Su significado específico requiere '
          'analizar las circunstancias del hallazgo.',

      culturalImportance:
          'El estudio de estas piezas permite '
          'reconocer diferentes procedimientos de '
          'fabricación y comparar estilos entre '
          'comunidades. Además, demuestra que la '
          'producción de recipientes podía incluir '
          'decisiones artísticas complejas, relacionadas '
          'con la creatividad y los conocimientos '
          'de los artesanos.',

      funFact:
          'Una decoración en relieve puede '
          'elaborarse añadiendo pequeñas porciones '
          'de arcilla sobre la superficie '
          'del recipiente antes de su cocción.',

      sourceUrl: 'https://www.metmuseum.org/art/collection/search/314183',
    ),

    MuseumPiece(
      id: '14',
      name: 'Figurilla de cerámica',
      culture: 'Manteña',
      period: 'Integración',
      material: 'Cerámica',
      region: 'Manabí y costa central del Ecuador',
      historicalDate: 'Contexto cultural: 700–1500 d. C.',
      image: 'assets/museum/mantena_figura.jpg',

      description:
          'Las figurillas de cerámica manteñas forman '
          'parte del patrimonio material de '
          'las sociedades que ocuparon la '
          'costa ecuatoriana durante el periodo '
          'de Integración. Estas representaciones '
          'permiten acercarse a las formas '
          'artísticas desarrolladas en comunidades '
          'con diferentes actividades productivas '
          'y relaciones sociales.',

      characteristics:
          'Las figurillas podían representar personajes '
          'humanos mediante rasgos faciales, posturas '
          'y adornos. El tratamiento de '
          'la superficie y los detalles '
          'del cuerpo dependían de las '
          'técnicas utilizadas por los artesanos. '
          'Algunas representaciones podían incorporar '
          'decoraciones mediante incisiones o pigmentos.',

      culturalMeaning:
          'Las figuras humanas permiten explorar '
          'la manera en que las '
          'comunidades representaban la identidad '
          'y la apariencia personal. Algunas '
          'pudieron estar relacionadas con actividades '
          'rituales, mientras que otras pudieron '
          'tener funciones diferentes. Su interpretación '
          'debe considerar las evidencias disponibles.',

      culturalImportance:
          'Estas piezas contribuyen al conocimiento '
          'de las expresiones artísticas del '
          'periodo de Integración. También permiten '
          'comparar las representaciones humanas '
          'manteñas con las producidas por '
          'culturas ecuatorianas de periodos anteriores. '
          'Su conservación facilita la transmisión '
          'del patrimonio a nuevas generaciones.',

      funFact:
          'Las representaciones humanas en cerámica '
          'fueron una tradición de larga '
          'duración en las sociedades prehispánicas '
          'del Ecuador.',

      sourceUrl: 'https://www.metmuseum.org/art/collection/search/316004',
    ),

    MuseumPiece(
      id: '15',
      name: 'Vasija antropomorfa',
      culture: 'Manteña',
      period: 'Integración',
      material: 'Cerámica',
      region: 'Costa ecuatoriana',
      historicalDate: 'Contexto cultural: 700–1500 d. C.',
      image: 'assets/museum/mantena_vasija.jpg',
      modelId: 'mantena_vessel',

      description:
          'Las vasijas antropomorfas son recipientes '
          'que incorporan características del cuerpo '
          'humano dentro de su estructura. '
          'En la tradición manteña existen '
          'ejemplos que combinan la representación '
          'escultórica con la capacidad de '
          'contener sustancias. Estas piezas muestran '
          'cómo los artesanos podían integrar '
          'diferentes propósitos dentro de un '
          'mismo objeto.',

      characteristics:
          'El cuerpo del recipiente puede '
          'presentar rostros, extremidades o formas '
          'humanas completas. Su fabricación exige '
          'mantener un espacio interior adecuado '
          'y una abertura que permita '
          'introducir o retirar el contenido. '
          'La decoración puede incluir diseños '
          'geométricos y detalles corporales.',

      culturalMeaning:
          'La combinación de un recipiente '
          'con una figura humana pudo '
          'expresar referencias culturales relacionadas '
          'con las personas, sus actividades '
          'o sus creencias. No obstante, '
          'la forma antropomorfa no determina '
          'automáticamente que el objeto haya '
          'tenido un uso ceremonial.',

      culturalImportance:
          'Estas vasijas permiten estudiar la '
          'relación entre la escultura y '
          'la fabricación de recipientes. También '
          'evidencian la capacidad de resolver '
          'problemas técnicos mediante soluciones '
          'creativas. Su análisis aporta información '
          'sobre los estilos artísticos desarrollados '
          'durante el periodo de Integración.',

      funFact:
          'Existen vasijas manteñas en las '
          'que prácticamente todo el cuerpo '
          'de la figura humana forma '
          'parte del recipiente.',

      sourceUrl: 'https://www.metmuseum.org/art/collection/search/316004',
    ),
  ];

  // MÉTODOS DEL SERVICIO

  /// Devuelve todas las piezas del museo.
  List<MuseumPiece> getPieces() {
    return List.unmodifiable(_pieces);
  }

  /// Devuelve las culturas disponibles.
  List<String> getCultures() {
    return _pieces.map((piece) => piece.culture).toSet().toList();
  }

  /// Devuelve una pieza según su identificador.
  MuseumPiece? getPieceById(String id) {
    for (final piece in _pieces) {
      if (piece.id == id) {
        return piece;
      }
    }

    return null;
  }

  /// Devuelve la pieza asociada con un modelo 3D.
  MuseumPiece? getPieceByModelId(String? modelId) {
    if (modelId == null || modelId.isEmpty) {
      return null;
    }

    for (final piece in _pieces) {
      if (piece.modelId == modelId) {
        return piece;
      }
    }

    return null;
  }

  /// Devuelve las piezas con realidad aumentada.
  List<MuseumPiece> getInteractivePieces() {
    return _pieces.where((piece) => piece.hasInteractiveModel).toList();
  }

  /// Devuelve las piezas de una cultura determinada.
  List<MuseumPiece> getPiecesByCulture(String culture) {
    return _pieces.where((piece) => piece.culture == culture).toList();
  }

  /// Normaliza el texto para buscar sin distinguir tildes.
  String _normalize(String text) {
    return text
        .trim()
        .toLowerCase()
        .replaceAll('á', 'a')
        .replaceAll('é', 'e')
        .replaceAll('í', 'i')
        .replaceAll('ó', 'o')
        .replaceAll('ú', 'u')
        .replaceAll('ü', 'u');
  }

  /// Busca piezas por nombre, cultura, periodo o material.
  List<MuseumPiece> searchPieces(String query, {String? culture}) {
    final normalizedQuery = _normalize(query);

    return _pieces.where((piece) {
      final searchableText = _normalize(
        '${piece.name} '
        '${piece.culture} '
        '${piece.period} '
        '${piece.material} '
        '${piece.region} '
        '${piece.description}',
      );

      final matchesQuery = searchableText.contains(normalizedQuery);

      final matchesCulture =
          culture == null || culture == 'Todas' || piece.culture == culture;

      return matchesQuery && matchesCulture;
    }).toList();
  }
}
