import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

/// LAB 5 - Building A Movie Detail App With Navigation
/// 
/// This app demonstrates:
/// - Navigation between screens using Navigator.push
/// - Passing objects (Movie) between routes
/// - UI composition with scrollable layouts
/// - Hero animations for smooth transitions
/// 
/// App Structure:
/// - HomeScreen: Displays list of movies
/// - MovieDetailScreen: Shows detailed movie information
/// 
/// Navigation Flow:
/// HomeScreen -> (tap movie) -> MovieDetailScreen
///            <- (back button) <-

void main() {
  runApp(const MyApp());
}

/// Root widget of the application
/// 
/// Sets up MaterialApp with:
/// - App title
/// - Theme configuration
/// - Initial route (HomeScreen)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // App title shown in task switcher
      title: 'Movie App',
      
      // Disable debug banner for cleaner UI
      debugShowCheckedModeBanner: false,
      
      // Theme configuration
      theme: ThemeData(
        // Use Material 3 design
        useMaterial3: true,
        
        // Color scheme based on a seed color
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        
        // AppBar theme
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
        
        // Card theme
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      
      // Set HomeScreen as the initial/home route
      home: const HomeScreen(),
    );
  }
}
