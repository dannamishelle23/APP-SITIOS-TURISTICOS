import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Sitios turísticos';

    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: const Text(appTitle)),
        body: ListView(
          children: const [
            TouristPlace(
              image: 'images/lake.jpg',
              name: 'Lago Lemán',
              location: 'Suiza',
              description:
                  '''El lago Lemán es el mayor lago de Europa Occidental. Situado a 372 m de altitud, se encuentra entre Francia y Suiza. Merece la pena visitar muchos lugares notables.''',
            ),
            TouristPlace(
              image: 'images/eiffel.jpg',
              name: 'Torre Eiffel',
              location: 'Francia',
              description:
                  'Construido con ocasión de la exposición universal de 1889, la torre Eiffel es sin dudas el símbolo de París. Con sus altura de 330 m, domina la ciudad desde el Champ-de-Mars y maravilla a los visitantes desde hace generaciones. Brillando de noche y con su pista de patinaje en invierno, no para de innovar y sorprender a los que la ven o que se suben a ella. ¡Descubra uno de los más famosos monumentos de París e incluso del mundo!',
            ),
            TouristPlace(
              image: 'images/coliseo-romano.jpg',
              name: 'Coliseo Romano',
              location: 'Roma, Italia',
              description:
                  'La construcción del Anfiteatro Flavio, más conocido como Coliseo  Romano, empezó alrededor del año 71 d.C. bajo el emperador Vespasiano. El Coliseo fue construido en un valle, después de haber secado un pequeño lago que Nerone usaba para el Domus Aurea, entre las colinas del Palatino, Esquilino y Celio. El emperador Tito inauguró el Coliseo en el año 80, pero 2 años más tarde terminaron las obras que incluían el último piso.',
            ),
            TouristPlace(
              image: 'images/galapagos.jpg',
              name: 'Islas Galápagos',
              location: 'Ecuador',
              description:
                  'Famosas por su biodiversidad única y las tortugas gigantes.',
            ),
            TouristPlace(
              image: 'images/muralla-china.jpg',
              name: 'Muralla China',
              location: 'China',
              description:
                  'La Muralla China es un milagro en la historia de la arquitectura mundial y el mayor proyecto de defensa militar en la historia antigua del mundo.La Muralla China es un milagro en la historia de la arquitectura mundial y el mayor proyecto de defensa militar en la historia antigua del mundo.',
            ),
          ],
        ),
      ),
    );
  }
}

// WIDGET PARA LOS SITIOS TURISTICOS

class TouristPlace extends StatelessWidget {
  const TouristPlace({
    super.key,
    required this.image,
    required this.name,
    required this.location,
    required this.description,
  });

  final String image;
  final String name;
  final String location;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ImageSection(image: image),
        TitleSection(name: name, location: location),
        const ButtonSection(),
        TextSection(description: description),
        const Divider(), // Separador entre lugares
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
          Icon(Icons.star, color: Colors.red[500]),
          const Text('41'),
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
          ButtonWithText(color: color, icon: Icons.call, label: 'CALL'),
          ButtonWithText(color: color, icon: Icons.near_me, label: 'ROUTE'),
          ButtonWithText(color: color, icon: Icons.share, label: 'SHARE'),
        ],
      ),
    );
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
      children: [
        Icon(icon, color: color),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: color),
          ),
        ),
      ],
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
