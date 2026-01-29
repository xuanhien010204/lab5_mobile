/// Movie Model Class
/// 
/// This class represents a movie with all its properties.
/// Used to pass movie data between screens via navigation.
class Movie {
  /// Unique identifier for the movie (used for Hero animation)
  final int id;
  
  /// Movie title
  final String title;
  
  /// URL of the movie poster image
  final String posterUrl;
  
  /// Brief description/overview of the movie
  final String overview;
  
  /// List of genres (e.g., ["Action", "Comedy"])
  final List<String> genres;
  
  /// Movie rating (e.g., 8.5)
  final double rating;
  
  /// List of trailer titles
  final List<String> trailers;

  /// Constructor with all required fields
  Movie({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.overview,
    required this.genres,
    required this.rating,
    required this.trailers,
  });
}
