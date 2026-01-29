import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/movie.dart';
import '../widgets/movie_card.dart';
import 'movie_detail_screen.dart';

/// Home Screen
/// 
/// The main screen of the app that displays a scrollable list of movies.
/// 
/// Features:
/// - AppBar with title "Movies"
/// - ListView.builder for efficient list rendering
/// - MovieCard widget for each movie item
/// - Navigation to MovieDetailScreen on tap
/// - Optional: Search functionality (Enhancement)
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Search query for filtering movies (Optional Enhancement)
  String _searchQuery = '';
  
  // Controller for search text field
  final TextEditingController _searchController = TextEditingController();

  /// Filter movies based on search query
  List<Movie> get _filteredMovies {
    if (_searchQuery.isEmpty) {
      return sampleMovies;
    }
    return sampleMovies.where((movie) {
      return movie.title.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Navigate to Movie Detail Screen
  /// 
  /// Uses Navigator.push with MaterialPageRoute to navigate
  /// and passes the Movie object to the detail screen
  void _navigateToDetail(Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(
        // Pass the movie object to MovieDetailScreen
        builder: (context) => MovieDetailScreen(movie: movie),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar with title
      appBar: AppBar(
        title: const Text('Movies'),
        centerTitle: false,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Optional Enhancement: Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search movies...',
                prefixIcon: const Icon(Icons.search),
                // Clear button when there's text
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              onChanged: (value) {
                // Update search query and rebuild UI
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          
          // Movie List
          Expanded(
            child: _filteredMovies.isEmpty
                // Show message when no movies match search
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.movie_filter,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No movies found',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  )
                // ListView.builder for efficient list rendering
                // Only builds visible items, good for large lists
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: _filteredMovies.length,
                    itemBuilder: (context, index) {
                      final movie = _filteredMovies[index];
                      return MovieCard(
                        movie: movie,
                        // Pass navigation callback to MovieCard
                        onTap: () => _navigateToDetail(movie),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
