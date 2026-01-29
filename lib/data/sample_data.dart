import '../models/movie.dart';

/// Sample Movie Data
/// 
/// This file contains static sample data for the movie app.
/// In a real app, this data would come from an API.

final List<Movie> sampleMovies = [
  Movie(
    id: 1,
    title: 'Dune: Part Two',
    posterUrl: 'https://image.tmdb.org/t/p/w500/8b8R8l88Qje9dn9OE8PY05Nxl1X.jpg',
    overview: 'Paul Atreides unites with Chani and the Fremen while seeking revenge against the conspirators who destroyed his family. Facing a choice between the love of his life and the fate of the universe, he must prevent a terrible future only he can foresee.',
    genres: ['Sci-Fi', 'Adventure', 'Drama'],
    rating: 8.6,
    trailers: ['Official Trailer #1', 'IMAX Sneak Peek', 'Behind the Scenes'],
  ),
  Movie(
    id: 2,
    title: 'Deadpool & Wolverine',
    posterUrl: 'https://image.tmdb.org/t/p/w500/8cdWjvZQUExUUTzyp4t6EDMubfO.jpg',
    overview: 'The multiverse gets messy when Wade Wilson teams up with Wolverine for a not-so-family-friendly mission. Together they must save reality from destruction while navigating their complicated relationship.',
    genres: ['Action', 'Comedy'],
    rating: 8.3,
    trailers: ['Red Band Trailer', 'Behind the Scenes', 'Cast Interviews'],
  ),
  Movie(
    id: 3,
    title: 'Oppenheimer',
    posterUrl: 'https://image.tmdb.org/t/p/w500/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg',
    overview: 'The story of American scientist J. Robert Oppenheimer and his role in the development of the atomic bomb during World War II. A haunting exploration of power, ethics, and the consequences of scientific discovery.',
    genres: ['Biography', 'Drama', 'History'],
    rating: 8.9,
    trailers: ['Official Trailer', 'IMAX Experience', 'Director Interview'],
  ),
  Movie(
    id: 4,
    title: 'Inside Out 2',
    posterUrl: 'https://image.tmdb.org/t/p/w500/vpnVM9B6NMmQpWeZvzLvDESb2QY.jpg',
    overview: 'Riley enters puberty and new emotions emerge in Headquarters. Joy, Sadness, Anger, Fear and Disgust must navigate new feelings like Anxiety, Envy, Ennui and Embarrassment as Riley starts high school.',
    genres: ['Animation', 'Family', 'Comedy'],
    rating: 8.1,
    trailers: ['Teaser Trailer', 'Official Trailer', 'Meet the New Emotions'],
  ),
];
