import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class FavoriteWidget extends StatefulWidget {
  const FavoriteWidget({super.key});

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  bool _isFavorited = true;
  int _favoriteCount = 41;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(0),
          child: IconButton(
            padding: const EdgeInsets.all(0),
            alignment: Alignment.center,
            tooltip: _isFavorited
                ? 'Quitar de favoritos'
                : 'Añadir a favoritos',
            icon: (_isFavorited
                ? const Icon(Icons.star)
                : const Icon(Icons.star_border)),
            color: Colors.red[500],
            onPressed: _toggleFavorite,
          ),
        ),
        SizedBox(width: 18, child: SizedBox(child: Text('$_favoriteCount'))),
      ],
    );
  }

  void _toggleFavorite() {
    setState(() {
      if (_isFavorited) {
        _favoriteCount -= 1;
        _isFavorited = false;
      } else {
        _favoriteCount += 1;
        _isFavorited = true;
      }
    });
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Sitios turísticos';
    return MaterialApp(
      title: appTitle,
      locale: const Locale('es'),
      supportedLocales: const [Locale('es')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Scaffold(
        appBar: AppBar(title: const Text(appTitle)),
        body: SingleChildScrollView(
          child: Column(
            children: [for (final place in places) PlaceSection(place: place)],
          ),
        ),
      ),
    );
  }
}

class Place {
  const Place({
    required this.name,
    required this.location,
    required this.description,
    required this.image,
  });

  final String name;
  final String location;
  final String description;
  final String image;
}

const places = [
  Place(
    name: 'Campamento del lago Oeschinen',
    location: 'Kandersteg, Suiza',
    image: 'images/lake.jpg',
    description:
        'El lago Oeschinen se encuentra al pie del Blüemlisalp, en los Alpes '
        'berneses. Situado a 1.578 metros sobre el nivel del mar, es uno de '
        'los lagos alpinos más grandes. Un teleférico desde Kandersteg, seguido '
        'de una caminata de media hora entre pastos y bosques de pinos, conduce '
        'al lago, que alcanza los 20 grados Celsius en verano. Entre las '
        'actividades se encuentran remar y recorrer el tobogán de verano.',
  ),
  Place(
    name: 'Torre Eiffel',
    location: 'París, Francia',
    image: 'images/torreeiffel.jpg',
    description:
        'La Torre Eiffel es uno de los monumentos más reconocidos del mundo y '
        'un símbolo de Francia. Fue construida para la Exposición Universal de '
        '1889 y alcanza aproximadamente 330 metros de altura. Los visitantes '
        'pueden subir a sus diferentes niveles, disfrutar de restaurantes y '
        'contemplar una impresionante vista panorámica de París, especialmente '
        'durante el atardecer y la noche.',
  ),
  Place(
    name: 'Machu Picchu',
    location: 'Cusco, Perú',
    image: 'images/machupicchu.jpg',
    description:
        'Machu Picchu es una antigua ciudadela construida por la civilización '
        'inca durante el siglo XV, ubicada entre las montañas de los Andes. '
        'Es reconocida por sus impresionantes construcciones de piedra, terrazas '
        'agrícolas y paisajes naturales. Los turistas pueden recorrer sus '
        'ruinas arqueológicas, conocer su historia y disfrutar de espectaculares '
        'vistas de las montañas que rodean este patrimonio histórico.',
  ),
  Place(
    name: 'Taj Mahal',
    location: 'Agra, India',
    image: 'images/tajmahal.jpg',
    description:
        'El Taj Mahal es un impresionante mausoleo de mármol blanco construido '
        'durante el siglo XVII por orden del emperador Shah Jahan en memoria '
        'de su esposa. Destaca por su arquitectura simétrica, sus jardines y '
        'sus delicados detalles decorativos. Es considerado uno de los '
        'monumentos más hermosos del mundo y recibe visitantes interesados en '
        'su historia, arquitectura y significado cultural.',
  ),
  Place(
    name: 'Gran Muralla China',
    location: 'Pekín (zona cercana), China',
    image: 'images/granmurallachina.jpg',
    description:
        'La Gran Muralla China es una extraordinaria construcción defensiva '
        'formada por numerosos tramos levantados a lo largo de diferentes '
        'dinastías. Se extiende por miles de kilómetros y atraviesa montañas, '
        'valles y paisajes naturales. Actualmente, es uno de los principales '
        'atractivos turísticos del país. Los visitantes pueden caminar por sus '
        'senderos, admirar sus torres de vigilancia y conocer su importancia '
        'histórica.',
  ),
  Place(
    name: 'Coliseo Romano',
    location: 'Roma, Italia',
    image: 'images/coliseoromano.jpg',
    description:
        'El Coliseo Romano es un antiguo anfiteatro construido durante el '
        'Imperio romano y uno de los monumentos históricos más importantes '
        'de Italia. En la antigüedad, era utilizado para espectáculos públicos '
        'y combates de gladiadores. Su arquitectura impresiona por sus enormes '
        'dimensiones y estructura de piedra. Actualmente, los visitantes pueden '
        'recorrer sus instalaciones y descubrir cómo se desarrollaba la vida '
        'durante aquella época.',
  ),
  Place(
    name: 'Pirámides de Guiza',
    location: 'Guiza, Egipto',
    image: 'images/piramidedeguiza.jpg',
    description:
        'Las Pirámides de Guiza son antiguas construcciones funerarias '
        'levantadas durante el Antiguo Egipto y representan uno de los mayores '
        'logros arquitectónicos de la humanidad. El complejo incluye las '
        'famosas pirámides de Keops, Kefrén y Micerino, además de la Gran '
        'Esfinge. Los turistas pueden explorar sus alrededores, conocer sus '
        'misterios históricos y admirar estas extraordinarias estructuras '
        'rodeadas por el desierto.',
  ),
  Place(
    name: 'Petra',
    location: 'Wadi Musa, Jordania',
    image: 'images/petra.jpg',
    description:
        'Petra es una antigua ciudad arqueológica construida por los nabateos '
        'y conocida por sus monumentos excavados directamente en enormes '
        'formaciones de roca rojiza. Entre sus construcciones más famosas '
        'destaca El Tesoro, una impresionante fachada tallada en piedra. '
        'Los visitantes pueden recorrer sus senderos, descubrir templos y '
        'tumbas antiguas y disfrutar de un paisaje desértico lleno de historia '
        'y arquitectura sorprendente.',
  ),
  Place(
    name: 'Cristo Redentor',
    location: 'Río de Janeiro, Brasil',
    image: 'images/cristoredentor.jpg',
    description:
        'El Cristo Redentor es una monumental estatua de Jesucristo ubicada '
        'en la cima del cerro Corcovado, en Río de Janeiro. Es uno de los '
        'símbolos más representativos de Brasil y ofrece una impresionante '
        'vista panorámica de la ciudad, sus playas y montañas. Los visitantes '
        'pueden llegar mediante tren o transporte autorizado y disfrutar de '
        'uno de los paisajes más fotografiados de Sudamérica.',
  ),
  Place(
    name: 'Ópera de Sídney',
    location: 'Sídney, Australia',
    image: 'images/operadesidney.jpg',
    description:
        'La Ópera de Sídney es uno de los edificios más reconocidos de '
        'Australia, famoso por su arquitectura moderna y sus característicos '
        'techos en forma de velas. Fue inaugurada en 1973 y se encuentra junto '
        'al puerto de Sídney. En su interior se realizan conciertos, obras '
        'teatrales y espectáculos culturales. Los visitantes también pueden '
        'disfrutar de recorridos guiados y hermosas vistas del puerto.',
  ),
  Place(
    name: 'Cataratas del Iguazú',
    location: 'Puerto Iguazú (Argentina) y Foz do Iguaçu (Brasil)',
    image: 'images/cataratasdeiguazu.jpg',
    description:
        'Las Cataratas del Iguazú forman uno de los sistemas de cascadas más '
        'impresionantes del planeta, rodeado por una extensa selva tropical. '
        'Están compuestas por numerosas caídas de agua, entre las que destaca '
        'la famosa Garganta del Diablo. Los visitantes pueden recorrer '
        'pasarelas, observar la fuerza del agua desde diferentes miradores y '
        'disfrutar de actividades de naturaleza y fotografía.',
  ),
];

class PlaceSection extends StatelessWidget {
  const PlaceSection({super.key, required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ImageSection(image: place.image),
        TitleSection(name: place.name, location: place.location),
        const ButtonSection(),
        TextSection(description: place.description),
      ],
    );
  }
}

class TitleSection extends StatelessWidget {
  const TitleSection({super.key, required this.name, required this.location});

  final String name;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            /*1*/
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /*2*/
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[500])),
              ],
            ),
          ),
          /*3*/
          const FavoriteWidget(),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).primaryColor;
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(color: color, icon: Icons.call, label: 'LLAMAR'),
          ButtonWithText(color: color, icon: Icons.near_me, label: 'RUTA'),
          ButtonWithText(color: color, icon: Icons.share, label: 'COMPARTIR'),
        ],
      ),
    );
  }
}

class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(description, softWrap: true),
    );
  }
}

class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(image, width: 600, height: 240, fit: BoxFit.cover);
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}
