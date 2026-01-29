import 'package:flutter/material.dart';
import '../models/movie.dart';

/// Hero Banner Widget
/// 
/// Displays the movie poster as a hero image with:
/// - Full-width poster image
/// - Gradient overlay for better text readability
/// - Hero animation using movie.id
/// - Movie title overlay at the bottom
/// 
/// Used at the top of MovieDetailScreen
class HeroBanner extends StatelessWidget {
  /// The movie data to display
  final Movie movie;
  
  /// Height of the banner
  final double height;

  const HeroBanner({
    super.key,
    required this.movie,
    this.height = 300,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Hero Animation wraps the poster image
          // Uses movie.id to match with MovieCard's Hero widget
          Hero(
            tag: 'movie-poster-${movie.id}',
            child: Image.network(
              movie.posterUrl,
              fit: BoxFit.cover,
              // Show loading placeholder
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: Colors.grey[300],
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              },
              // Show error placeholder
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[300],
                  child: const Icon(Icons.movie, size: 80),
                );
              },
            ),
          ),
          
          // Gradient Overlay
          // Creates a dark gradient at the bottom for text readability
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.7),
                ],
                // Gradient starts at 50% height
                stops: const [0.5, 1.0],
              ),
            ),
          ),
          
          // Movie Title at Bottom
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Text(
              movie.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    offset: Offset(0, 2),
                    blurRadius: 4,
                    color: Colors.black54,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
