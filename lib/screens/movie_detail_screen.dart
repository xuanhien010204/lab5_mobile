import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../widgets/hero_banner.dart';
import '../widgets/trailer_list.dart';

/// Movie Detail Screen
/// 
/// Displays detailed information about a selected movie.
/// 
/// Features:
/// - Hero banner with poster and gradient overlay
/// - Genre chips
/// - Movie overview/description
/// - Action buttons (Favorite, Rate, Share)
/// - Trailer list
/// - Optional: Favorite toggle (Enhancement)
/// 
/// Navigation: Receives Movie object via constructor
class MovieDetailScreen extends StatefulWidget {
  /// The movie to display details for
  /// Passed from HomeScreen via Navigator.push
  final Movie movie;

  const MovieDetailScreen({
    super.key,
    required this.movie,
  });

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  // Optional Enhancement: Track favorite state
  bool _isFavorite = false;

  /// Toggle favorite state using setState()
  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
    
    // Show feedback to user
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isFavorite 
              ? 'Added to favorites' 
              : 'Removed from favorites',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  /// Show rating dialog
  void _showRateDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rate this movie'),
        content: const Text('Rating feature would be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  /// Show share sheet
  void _shareMovie() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing: ${widget.movie.title}'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar with back button and movie title
      appBar: AppBar(
        title: Text(widget.movie.title),
        elevation: 0,
        // Back button is automatically added by Flutter
      ),
      // SingleChildScrollView makes the entire content scrollable
      // This is important for smaller screens
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Hero Banner
            // Displays poster with gradient overlay and Hero animation
            HeroBanner(movie: widget.movie),
            
            // 2. Genre Chips
            _buildGenreChips(),
            
            // 3. Overview Section
            _buildOverview(),
            
            // 4. Action Buttons
            _buildActionButtons(),
            
            const Divider(height: 32),
            
            // 5. Trailer List
            TrailerList(trailers: widget.movie.trailers),
            
            // Bottom padding for better scrolling experience
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  /// Build genre chips section
  /// 
  /// Displays movie genres as Chip widgets in a horizontal wrap
  Widget _buildGenreChips() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 8, // Horizontal spacing between chips
        runSpacing: 8, // Vertical spacing between rows
        children: widget.movie.genres.map((genre) {
          return Chip(
            label: Text(
              genre,
              style: const TextStyle(fontSize: 12),
            ),
            backgroundColor: Colors.grey[100],
            side: BorderSide(color: Colors.grey[300]!),
            padding: const EdgeInsets.symmetric(horizontal: 4),
          );
        }).toList(),
      ),
    );
  }

  /// Build overview/description section
  /// 
  /// Displays movie overview text with proper padding
  Widget _buildOverview() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        widget.movie.overview,
        style: TextStyle(
          fontSize: 14,
          height: 1.5, // Line height for better readability
          color: Colors.grey[800],
        ),
      ),
    );
  }

  /// Build action buttons section
  /// 
  /// Displays Favorite, Rate, and Share buttons in a row
  /// Uses IconButton with labels below
  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Favorite Button (with toggle functionality)
          _buildActionButton(
            icon: _isFavorite ? Icons.favorite : Icons.favorite_border,
            label: 'Favorite',
            color: _isFavorite ? Colors.red : Colors.black87,
            onPressed: _toggleFavorite,
          ),
          
          // Rate Button
          _buildActionButton(
            icon: Icons.star_border,
            label: 'Rate',
            onPressed: _showRateDialog,
          ),
          
          // Share Button
          _buildActionButton(
            icon: Icons.share,
            label: 'Share',
            onPressed: _shareMovie,
          ),
        ],
      ),
    );
  }

  /// Helper method to build individual action button
  /// 
  /// Creates a column with IconButton and label text
  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
    Color color = Colors.black87,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(icon),
          color: color,
          iconSize: 28,
          onPressed: onPressed,
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: color,
          ),
        ),
      ],
    );
  }
}
