import '../models/movie.dart';

// ─── Datos en formato List<Map> (Listas y Mapas) ─────────────────────────────
final List<Map<String, dynamic>> moviesRawData = [
  {
    'id': '1',
    'title': 'The Boys',
    'description':
        'Un grupo de vigilantes sin poderes se enfrenta a superhéroes corruptos que abusan de sus capacidades. Una sátira oscura del mundo de los cómics.',
    'genre': 'Acción',
    'rating': 8.7,
    'year': 2019,
    'duration': '4 temporadas',
    'imageUrl': 'https://picsum.photos/seed/theboys/300/450',
    'isPrime': true,
    'isNew': false,
    'isFeatured': true,
    'tags': ['Acción', 'Sci-Fi', 'Adultos'],
  },
  {
    'id': '2',
    'title': 'El Señor de los Anillos: Los Anillos de Poder',
    'description':
        'Épica aventura ambientada en la Segunda Edad de la Tierra Media. Los héroes más improbables intentan salvar el mundo.',
    'genre': 'Fantasía',
    'rating': 8.0,
    'year': 2022,
    'duration': '2 temporadas',
    'imageUrl': 'https://picsum.photos/seed/lotrprime/300/450',
    'localImagePath': 'assets/images/poster_local.jpg',
    'isPrime': true,
    'isNew': false,
    'isFeatured': true,
    'tags': ['Fantasía', 'Aventura', 'Épico'],
  },
  {
    'id': '3',
    'title': 'Reacher',
    'description':
        'Jack Reacher, un ex investigador militar de élite, llega a una pequeña ciudad y se ve envuelto en una conspiración de asesinato.',
    'genre': 'Acción',
    'rating': 8.1,
    'year': 2022,
    'duration': '3 temporadas',
    'imageUrl': 'https://picsum.photos/seed/reacher/300/450',
    'isPrime': true,
    'isNew': true,
    'isFeatured': false,
    'tags': ['Acción', 'Thriller', 'Crime'],
  },
  {
    'id': '4',
    'title': 'The Marvelous Mrs. Maisel',
    'description':
        'En los años 50, una ama de casa judía descubre un talento inesperado para la comedia stand-up y persigue su sueño.',
    'genre': 'Comedia',
    'rating': 8.7,
    'year': 2017,
    'duration': '5 temporadas',
    'imageUrl': 'https://picsum.photos/seed/maiselprime/300/450',
    'isPrime': true,
    'isNew': false,
    'isFeatured': false,
    'tags': ['Comedia', 'Drama', 'Premiada'],
  },
  {
    'id': '5',
    'title': 'Jack Ryan',
    'description':
        'El analista de la CIA Jack Ryan descubre un patrón de transacciones sospechosas que lo llevan a una misión peligrosa.',
    'genre': 'Acción',
    'rating': 8.0,
    'year': 2018,
    'duration': '4 temporadas',
    'imageUrl': 'https://picsum.photos/seed/jackryan/300/450',
    'isPrime': true,
    'isNew': false,
    'isFeatured': false,
    'tags': ['Acción', 'Espionaje', 'Política'],
  },
  {
    'id': '6',
    'title': 'Invincible',
    'description':
        'Mark Grayson es un adolescente normal excepto por el hecho de que su padre es el superhéroe más poderoso del planeta.',
    'genre': 'Animación',
    'rating': 8.9,
    'year': 2021,
    'duration': '3 temporadas',
    'imageUrl': 'https://picsum.photos/seed/invincible/300/450',
    'isPrime': true,
    'isNew': true,
    'isFeatured': true,
    'tags': ['Animación', 'Superhéroes', 'Adultos'],
  },
  {
    'id': '7',
    'title': 'Citadel',
    'description':
        'Dos agentes de élite pierden sus recuerdos y deben reconstruir su pasado mientras Manticore amenaza el mundo.',
    'genre': 'Acción',
    'rating': 6.8,
    'year': 2023,
    'duration': '1 temporada',
    'imageUrl': 'https://picsum.photos/seed/citadelprime/300/450',
    'isPrime': true,
    'isNew': false,
    'isFeatured': false,
    'tags': ['Acción', 'Espionaje', 'Thriller'],
  },
  {
    'id': '8',
    'title': 'Fleabag',
    'description':
        'Una mujer irreverente navega por la vida, el amor y el duelo en Londres con un humor oscuro e ingenioso.',
    'genre': 'Comedia',
    'rating': 8.7,
    'year': 2016,
    'duration': '2 temporadas',
    'imageUrl': 'https://picsum.photos/seed/fleabag/300/450',
    'isPrime': true,
    'isNew': false,
    'isFeatured': false,
    'tags': ['Comedia', 'Drama', 'Premiada'],
  },
  {
    'id': '9',
    'title': 'Good Omens',
    'description':
        'Un ángel y un demonio se unen para evitar el apocalipsis. Una comedia divina basada en la novela de Pratchett y Gaiman.',
    'genre': 'Comedia',
    'rating': 8.1,
    'year': 2019,
    'duration': '2 temporadas',
    'imageUrl': 'https://picsum.photos/seed/goodomens/300/450',
    'isPrime': true,
    'isNew': false,
    'isFeatured': false,
    'tags': ['Comedia', 'Fantasía', 'Adaptación'],
  },
  {
    'id': '10',
    'title': 'The Underground Railroad',
    'description':
        'Cora huye de la plantación de sus dueños siguiendo el ferrocarril subterráneo que resulta ser literal en este mundo alternativo.',
    'genre': 'Drama',
    'rating': 7.8,
    'year': 2021,
    'duration': '1 temporada',
    'imageUrl': 'https://picsum.photos/seed/underground/300/450',
    'localImagePath': 'assets/images/featured_local.jpg',
    'isPrime': true,
    'isNew': false,
    'isFeatured': false,
    'tags': ['Drama', 'Historia', 'Premiada'],
  },
  {
    'id': '11',
    'title': 'Hunters',
    'description':
        'Un grupo de cazadores de nazis en los años 70 descubre que cientos de altos funcionarios del Tercer Reich viven en EE.UU.',
    'genre': 'Thriller',
    'rating': 7.5,
    'year': 2020,
    'duration': '2 temporadas',
    'imageUrl': 'https://picsum.photos/seed/hunters/300/450',
    'isPrime': true,
    'isNew': false,
    'isFeatured': false,
    'tags': ['Thriller', 'Historia', 'Acción'],
  },
  {
    'id': '12',
    'title': 'The Peripheral',
    'description':
        'Una mujer descubre tecnología que permite conectarse con el futuro, donde la humanidad sobrevive contra todo pronóstico.',
    'genre': 'Sci-Fi',
    'rating': 7.8,
    'year': 2022,
    'duration': '1 temporada',
    'imageUrl': 'https://picsum.photos/seed/peripheral/300/450',
    'isPrime': true,
    'isNew': false,
    'isFeatured': false,
    'tags': ['Sci-Fi', 'Thriller', 'Futuro'],
  },
];

// ─── Convertir datos crudos a objetos Movie ───────────────────────────────────
final List<Movie> allMovies =
    moviesRawData.map((map) => Movie.fromMap(map)).toList();

// ─── Mapa de categorías → lista de IDs (Map<String, List>) ───────────────────
final Map<String, List<String>> categoryMovieIds = {
  'Destacados en Prime': ['1', '2', '6'],
  'Nuevos Lanzamientos': ['3', '6', '7'],
  'Acción y Aventura': ['1', '3', '5', '7', '11'],
  'Comedia': ['4', '8', '9'],
  'Ciencia Ficción': ['6', '12'],
  'Drama': ['10', '4', '8'],
  'Thriller': ['11', '7', '5'],
};

// ─── Acceso por categoría devolviendo List<Movie> ─────────────────────────────
Map<String, List<Movie>> get categorizedMovies {
  final movieById = {for (final m in allMovies) m.id: m};
  return categoryMovieIds.map((category, ids) {
    final movies = ids
        .map((id) => movieById[id])
        .whereType<Movie>()
        .toList();
    return MapEntry(category, movies);
  });
}

// ─── Películas destacadas (hero banners) ─────────────────────────────────────
List<Movie> get featuredMovies =>
    allMovies.where((m) => m.isFeatured).toList();

// ─── Búsqueda por género ──────────────────────────────────────────────────────
List<Movie> moviesByGenre(String genre) =>
    allMovies.where((m) => m.genre == genre).toList();

// ─── Géneros únicos ───────────────────────────────────────────────────────────
List<String> get allGenres =>
    allMovies.map((m) => m.genre).toSet().toList()..sort();

// ─── Info de beneficios para la pantalla de bienvenida ───────────────────────
final List<Map<String, dynamic>> primeBenefits = [
  {
    'title': 'Ve en cualquier pantalla',
    'subtitle': 'Disfruta en móvil, tablet, PC y Smart TV.',
  },
  {
    'title': 'Sin anuncios',
    'subtitle': 'Contenido ilimitado sin interrupciones.',
  },
  {
    'title': 'Descarga y ve offline',
    'subtitle': 'Guarda tus favoritos para ver sin conexión.',
  },
  {
    'title': 'Cancela cuando quieras',
    'subtitle': 'Sin permanencia ni penalizaciones.',
  },
];

// ─── FAQ ──────────────────────────────────────────────────────────────────────
final List<Map<String, String>> faqItems = [
  {
    'question': '¿Qué es Prime Video?',
    'answer':
        'Prime Video es un servicio de streaming que ofrece miles de películas y series, incluyendo contenido original galardonado. Está incluido con Amazon Prime.',
  },
  {
    'question': '¿Cuánto cuesta Prime Video?',
    'answer':
        'Prime Video está incluido con una suscripción Amazon Prime. También puedes suscribirte solo a Prime Video por un precio mensual reducido.',
  },
  {
    'question': '¿Puedo ver Prime Video en mi televisor?',
    'answer':
        'Sí. Prime Video está disponible en Smart TVs, Fire TV, Apple TV, Chromecast, consolas de videojuegos y mucho más.',
  },
  {
    'question': '¿Cuántos dispositivos puedo usar simultáneamente?',
    'answer':
        'Puedes ver en hasta 3 dispositivos al mismo tiempo con una sola suscripción.',
  },
];
