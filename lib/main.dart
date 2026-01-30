import 'package:flutter/material.dart';

void main() {
  runApp(const MovieBrowserApp());
}

// ---------------------------------------------------------------------------
// DATA MODEL
// ---------------------------------------------------------------------------

class Movie {
  final String title;
  final int year;
  final List<String> genres;
  final String posterUrl;
  final double rating;

  const Movie({
    required this.title,
    required this.year,
    required this.genres,
    required this.posterUrl,
    required this.rating,
  });
}

// ---------------------------------------------------------------------------
// SAMPLE DATA
// ---------------------------------------------------------------------------

const List<String> allGenres = [
  'Action',
  'Adventure',
  'Comedy',
  'Drama',
  'Fantasy',
  'Horror',
  'Romance',
  'Sci-Fi',
  'Thriller',
  'Animation',
];

const List<Movie> sampleMovies = [
  Movie(
    title: 'Inception',
    year: 2010,
    genres: ['Action', 'Sci-Fi', 'Thriller'],
    posterUrl: 'https://placehold.co/300x450/2c3e50/ffffff?text=Inception',
    rating: 8.8,
  ),
  Movie(
    title: 'The Dark Knight',
    year: 2008,
    genres: ['Action', 'Drama', 'Thriller'],
    posterUrl: 'https://placehold.co/300x450/000000/ffffff?text=Dark+Knight',
    rating: 9.0,
  ),
  Movie(
    title: 'Interstellar',
    year: 2014,
    genres: ['Adventure', 'Drama', 'Sci-Fi'],
    posterUrl: 'https://placehold.co/300x450/1a1a1a/ffffff?text=Interstellar',
    rating: 8.6,
  ),
  Movie(
    title: 'Parasite',
    year: 2019,
    genres: ['Drama', 'Thriller', 'Comedy'],
    posterUrl: 'https://placehold.co/300x450/3e4e50/ffffff?text=Parasite',
    rating: 8.6,
  ),
  Movie(
    title: 'Spider-Man: Into the Spider-Verse',
    year: 2018,
    genres: ['Animation', 'Action', 'Adventure'],
    posterUrl: 'https://placehold.co/300x450/c0392b/ffffff?text=Spider-Verse',
    rating: 8.4,
  ),
  Movie(
    title: 'Avengers: Endgame',
    year: 2019,
    genres: ['Action', 'Adventure', 'Drama'],
    posterUrl: 'https://placehold.co/300x450/4b2e83/ffffff?text=Endgame',
    rating: 8.4,
  ),
  Movie(
    title: 'Toy Story',
    year: 1995,
    genres: ['Animation', 'Adventure', 'Comedy'],
    posterUrl: 'https://placehold.co/300x450/f1c40f/000000?text=Toy+Story',
    rating: 8.3,
  ),
  Movie(
    title: 'The Grand Budapest Hotel',
    year: 2014,
    genres: ['Comedy', 'Drama'],
    posterUrl: 'https://placehold.co/300x450/e67e22/ffffff?text=Grand+Budapest',
    rating: 8.1,
  ),
  Movie(
    title: 'La La Land',
    year: 2016,
    genres: ['Comedy', 'Drama', 'Romance'],
    posterUrl: 'https://placehold.co/300x450/8e44ad/ffffff?text=La+La+Land',
    rating: 8.0,
  ),
  Movie(
    title: 'Get Out',
    year: 2017,
    genres: ['Horror', 'Thriller'],
    posterUrl: 'https://placehold.co/300x450/2c3e50/ffffff?text=Get+Out',
    rating: 7.7,
  ),
  Movie(
    title: 'Mad Max: Fury Road',
    year: 2015,
    genres: ['Action', 'Adventure', 'Sci-Fi'],
    posterUrl: 'https://placehold.co/300x450/d35400/ffffff?text=Mad+Max',
    rating: 8.1,
  ),
  Movie(
    title: 'Everything Everywhere All At Once',
    year: 2022,
    genres: ['Action', 'Adventure', 'Comedy'],
    posterUrl: 'https://placehold.co/300x450/8e44ad/ffffff?text=EEAAO',
    rating: 7.8,
  ),
];

// ---------------------------------------------------------------------------
// APP WIDGET (MODERN THEME)
// ---------------------------------------------------------------------------

class MovieBrowserApp extends StatelessWidget {
  const MovieBrowserApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cinematic Lab 6',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5E35B1), // Deep Purple
          brightness: Brightness.light,
          surface: const Color(0xFFF8F9FA), // Slightly off-white background
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFF5E35B1), width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          prefixIconColor: Colors.grey[500],
          hintStyle: TextStyle(color: Colors.grey[400]),
        ),
      ),
      home: const GenreBrowsingScreen(),
    );
  }
}

// ---------------------------------------------------------------------------
// MAIN SCREEN
// ---------------------------------------------------------------------------

class GenreBrowsingScreen extends StatefulWidget {
  const GenreBrowsingScreen({super.key});

  @override
  State<GenreBrowsingScreen> createState() => _GenreBrowsingScreenState();
}

enum SortOption { az, za, year, rating }

class _GenreBrowsingScreenState extends State<GenreBrowsingScreen> {
  // --- STATE ---
  String _searchQuery = '';
  final Set<String> _selectedGenres = {};
  SortOption _currentSort = SortOption.year;

  // --- LOGIC ---
  List<Movie> get _visibleMovies {
    List<Movie> filtered = List.from(sampleMovies);

    // Search
    if (_searchQuery.trim().isNotEmpty) {
      final query = _searchQuery.trim().toLowerCase();
      filtered = filtered.where((m) => m.title.toLowerCase().contains(query)).toList();
    }

    // Genre (OR Logic)
    if (_selectedGenres.isNotEmpty) {
      filtered = filtered.where((m) {
        for (var genre in m.genres) {
          if (_selectedGenres.contains(genre)) return true;
        }
        return false;
      }).toList();
    }

    // Sort
    filtered.sort((a, b) {
      switch (_currentSort) {
        case SortOption.az: return a.title.compareTo(b.title);
        case SortOption.za: return b.title.compareTo(a.title);
        case SortOption.year: return b.year.compareTo(a.year);
        case SortOption.rating: return b.rating.compareTo(a.rating);
      }
    });

    return filtered;
  }

  void _onGenreToggle(String genre, bool isSelected) {
    setState(() {
      isSelected ? _selectedGenres.add(genre) : _selectedGenres.remove(genre);
    });
  }

  void _clearFilters() {
    setState(() {
      _searchQuery = '';
      _selectedGenres.clear();
      _currentSort = SortOption.year;
    });
  }

  // --- UI ---
  @override
  Widget build(BuildContext context) {
    final movies = _visibleMovies;
    final theme = Theme.of(context);
    final isFiltering = _searchQuery.isNotEmpty || _selectedGenres.isNotEmpty;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // 1. MODERN HEADER
            Container(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
              color: const Color(0xFFF8F9FA),
              child: Column(
                children: [
                   Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Discover Movies',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w900,
                              color: theme.colorScheme.onSurface,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Find your next favorite film',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      if (isFiltering)
                        TextButton.icon(
                          onPressed: _clearFilters,
                          icon: const Icon(Icons.refresh_rounded, size: 18),
                          label: const Text('Reset'),
                          style: TextButton.styleFrom(
                            foregroundColor: theme.colorScheme.error,
                            textStyle: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  
                  // 2. SEARCH BAR
                  TextField(
                    onChanged: (v) => setState(() => _searchQuery = v),
                    decoration: const InputDecoration(
                      hintText: 'Search title...',
                      prefixIcon: Icon(Icons.search_rounded),
                    ),
                    controller: TextEditingController(text: _searchQuery)
                      ..selection = TextSelection.fromPosition(
                        TextPosition(offset: _searchQuery.length)
                      ),
                  ),
                ],
              ),
            ),

            // 3. GENRES & SORT
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Genre section
                          Text(
                            'Categories',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[800],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: allGenres.map((genre) {
                              final isSelected = _selectedGenres.contains(genre);
                              return FilterChip(
                                label: Text(genre),
                                selected: isSelected,
                                onSelected: (v) => _onGenreToggle(genre, v),
                                showCheckmark: false,
                                backgroundColor: Colors.white,
                                selectedColor: theme.colorScheme.primary,
                                labelStyle: TextStyle(
                                  color: isSelected ? Colors.white : Colors.grey[700],
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                                ),
                                shape: StadiumBorder(
                                  side: BorderSide(
                                    color: isSelected 
                                      ? Colors.transparent 
                                      : Colors.grey.withOpacity(0.2),
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                elevation: isSelected ? 2 : 0,
                                shadowColor: theme.colorScheme.primary.withOpacity(0.3),
                              );
                            }).toList(),
                          ),

                          const SizedBox(height: 24),

                          // Sort Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.movie_filter_rounded, size: 18, 
                                    color: theme.colorScheme.primary),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${movies.length} Results',
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: theme.colorScheme.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<SortOption>(
                                    value: _currentSort,
                                    icon: const Icon(Icons.sort_rounded, size: 20),
                                    style: TextStyle(
                                      color: theme.colorScheme.onSurface,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    onChanged: (v) => setState(() => _currentSort = v!),
                                    items: const [
                                      DropdownMenuItem(
                                        value: SortOption.year, 
                                        child: Text('Newest'),
                                      ),
                                      DropdownMenuItem(
                                        value: SortOption.rating, 
                                        child: Text('Top Rated'),
                                      ),
                                      DropdownMenuItem(
                                        value: SortOption.az, 
                                        child: Text('A - Z'),
                                      ),
                                      DropdownMenuItem(
                                        value: SortOption.za, 
                                        child: Text('Z - A'),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // 4. MOVIE LIST / GRID
                  movies.isEmpty 
                    ? const SliverFillRemaining(
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.search_off_rounded, size: 64, color: Colors.black26),
                              SizedBox(height: 16),
                              Text('No movies found', 
                                style: TextStyle(color: Colors.grey)),
                            ],
                          ),
                        ),
                      )
                    : SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
                        sliver: SliverLayoutBuilder(
                          builder: (context, constraints) {
                            final isWide = constraints.crossAxisExtent >= 800;
                            return isWide 
                              ? SliverGrid(
                                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 20,
                                    mainAxisSpacing: 20,
                                    childAspectRatio: 2.6,
                                  ),
                                  delegate: SliverChildBuilderDelegate(
                                    (ctx, idx) => MovieCard(movie: movies[idx], isGrid: true),
                                    childCount: movies.length,
                                  ),
                                )
                              : SliverList(
                                  delegate: SliverChildBuilderDelegate(
                                    (ctx, idx) => Padding(
                                      padding: const EdgeInsets.only(bottom: 16),
                                      child: MovieCard(movie: movies[idx], isGrid: false),
                                    ),
                                    childCount: movies.length,
                                  ),
                                );
                          },
                        ),
                      ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// ENHANCED MOVIE CARD
// ---------------------------------------------------------------------------

class MovieCard extends StatelessWidget {
  final Movie movie;
  final bool isGrid;

  const MovieCard({super.key, required this.movie, required this.isGrid});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final posterWidth = isGrid ? 140.0 : 100.0;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // POSTER SIDE
          SizedBox(
            width: posterWidth,
            height: isGrid ? double.infinity : 150, // Fixed height for list view consistency
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  movie.posterUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_,__,___) => Container(
                    color: Colors.grey[200],
                    child: const Icon(Icons.movie_creation_outlined, color: Colors.grey),
                  ),
                ),
                // Gradient Overlay for readability if we put text here (optional, just nice touch)
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Colors.black.withOpacity(0.05),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // CONTENT SIDE
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          movie.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Rating Badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.amber[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.amber.withOpacity(0.3)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star_rounded, size: 14, color: Colors.amber),
                            const SizedBox(width: 4),
                            Text(
                              movie.rating.toString(),
                              style: TextStyle(
                                color: Colors.amber[900],
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    movie.year.toString(),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.grey[500],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  // Genres
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: movie.genres.take(3).map((g) {
                        return Container(
                          margin: const EdgeInsets.only(right: 6),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            g,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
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
