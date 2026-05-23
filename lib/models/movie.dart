class Movie {
  final String id;
  final String title;
  final String description;
  final String genre;
  final double rating;
  final int year;
  final String duration;
  final String imageUrl;
  final String? localImagePath;
  final bool isPrime;
  final bool isNew;
  final bool isFeatured;
  final List<String> tags;

  const Movie({
    required this.id,
    required this.title,
    required this.description,
    required this.genre,
    required this.rating,
    required this.year,
    required this.duration,
    required this.imageUrl,
    this.localImagePath,
    this.isPrime = true,
    this.isNew = false,
    this.isFeatured = false,
    this.tags = const [],
  });

  // Construir Movie desde un Map (Listas y Mapas)
  factory Movie.fromMap(Map<String, dynamic> map) {
    return Movie(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      genre: map['genre'] as String,
      rating: (map['rating'] as num).toDouble(),
      year: map['year'] as int,
      duration: map['duration'] as String,
      imageUrl: map['imageUrl'] as String,
      localImagePath: map['localImagePath'] as String?,
      isPrime: map['isPrime'] as bool? ?? true,
      isNew: map['isNew'] as bool? ?? false,
      isFeatured: map['isFeatured'] as bool? ?? false,
      tags: List<String>.from(map['tags'] as List? ?? []),
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'description': description,
        'genre': genre,
        'rating': rating,
        'year': year,
        'duration': duration,
        'imageUrl': imageUrl,
        'localImagePath': localImagePath,
        'isPrime': isPrime,
        'isNew': isNew,
        'isFeatured': isFeatured,
        'tags': tags,
      };

  String get ratingLabel => rating.toStringAsFixed(1);
}
