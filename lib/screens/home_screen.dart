import 'package:flutter/material.dart';
import '../data/cuisine_data.dart';
import '../data/lifestyle_data.dart';
import '../data/nature_data.dart';
import '../data/scenic_data.dart';
import '../models/place.dart';
import '../theme/app_theme.dart';
import 'place_list_screen.dart';
import 'place_detail_screen.dart';
import 'journal_screen.dart';
import 'checklist_screen.dart';
import 'profile_screen.dart';

// ── Main Shell with Bottom Nav ─────────────────────────────
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    _HomePage(),
    JournalScreen(),
    ChecklistScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        backgroundColor: const Color(0xFF1C3A1C),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined),
            activeIcon: Icon(Icons.menu_book),
            label: 'Journal',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.checklist_rounded),
            label: 'Checklist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ── Home Page Content ──────────────────────────────────────
class _HomePage extends StatefulWidget {
  const _HomePage();

  @override
  State<_HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<_HomePage> {
  @override
  void initState() {
    super.initState();
  }

  List<Place> get _recommended {
    final all = [
      ...cuisinePlaces,
      ...scenicPlaces,
      ...lifestylePlaces,
      ...naturePlaces,
    ];
    all.shuffle();
    return all.take(6).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        toolbarHeight: 80,
        leadingWidth: 72,
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: ClipOval(
            child: Image.asset(
              'assets/bg/logo.png',
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const Icon(Icons.explore, size: 56),
            ),
          ),
        ),
        title: const Text('Home'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline, size: 28),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() {});
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // "Where do you want to go?" heading
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark,
                      height: 1.2,
                    ),
                    children: [
                      TextSpan(text: 'Where do\n'),
                      TextSpan(
                        text: 'you ',
                        style: TextStyle(color: Color(0xFFD4A017)),
                      ),
                      TextSpan(text: 'want to go?'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Category row — centered
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _CategoryCard(
                      title: 'Cuisine',
                      imagePath: 'assets/bg/cuisine.png',
                      color: AppTheme.cuisineColor,
                      onTap: () => _goToList(context, 'Cuisine',
                          cuisinePlaces, AppTheme.cuisineColor),
                    ),
                    _CategoryCard(
                      title: 'Scenic Spots',
                      imagePath: 'assets/bg/scenic spots.png',
                      color: AppTheme.scenicColor,
                      onTap: () => _goToList(context, 'Scenic Spots',
                          scenicPlaces, AppTheme.scenicColor),
                    ),
                    _CategoryCard(
                      title: 'Lifestyle',
                      imagePath: 'assets/bg/lifestyle.png',
                      color: AppTheme.lifestyleColor,
                      onTap: () => _goToList(context, 'Lifestyle',
                          lifestylePlaces, AppTheme.lifestyleColor),
                    ),
                    _CategoryCard(
                      title: 'Nature',
                      imagePath: 'assets/bg/nature.png',
                      color: AppTheme.natureColor,
                      onTap: () => _goToList(context, 'Nature',
                          naturePlaces, AppTheme.natureColor),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Tourist Attractions banner
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Tourist Attractions',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const _TouristAttractionsViewer(),
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          'assets/bg/tourist attractions.png',
                          width: double.infinity,
                          height: 160,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Container(
                            height: 160,
                            color: AppTheme.primary.withValues(alpha: 0.15),
                            child: const Center(
                              child: Icon(Icons.map_outlined,
                                  size: 60, color: AppTheme.primary),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Recommendation section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Recommendation',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                          ),
                        ),
                        TextButton(
                          onPressed: () => setState(() {}),
                          child: const Text('Refresh'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.85,
                      ),
                      itemCount: _recommended.length,
                      itemBuilder: (ctx, i) {
                        final place = _recommended[i];
                        return _RecommendationCard(
                          place: place,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PlaceDetailScreen(place: place),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _goToList(
      BuildContext context, String title, List<Place> places, Color color) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlaceListScreen(
          title: title,
          places: places,
          color: color,
        ),
      ),
    );
  }
}

// ── Category Card (Circular, horizontal) ─────────────────
class _CategoryCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final Color color;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.title,
    required this.imagePath,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 110,
            height: 110,
            child: Stack(
              children: [
                // Full image fills the circle
                ClipOval(
                  child: Image.asset(
                    imagePath,
                    width: 110,
                    height: 110,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: color.withValues(alpha: 0.2),
                      child: Icon(Icons.image, color: color, size: 40),
                    ),
                  ),
                ),
                // Colored border on top
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: color, width: 3),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13,
              color: AppTheme.textDark,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Recommendation Card ───────────────────────────────────
class _RecommendationCard extends StatelessWidget {
  final Place place;
  final VoidCallback onTap;

  const _RecommendationCard({required this.place, required this.onTap});

  Color get _categoryColor {
    switch (place.category) {
      case 'cuisine':
        return AppTheme.cuisineColor;
      case 'scenic':
        return AppTheme.scenicColor;
      case 'lifestyle':
        return AppTheme.lifestyleColor;
      default:
        return AppTheme.natureColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                place.headerImage,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  color: _categoryColor.withValues(alpha: 0.3),
                  child: Icon(Icons.image_not_supported,
                      color: _categoryColor, size: 40),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.7),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 10,
                left: 10,
                right: 10,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: _categoryColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        place.category.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      place.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// ── Tourist Attractions Fullscreen Viewer ─────────────────
class _TouristAttractionsViewer extends StatelessWidget {
  const _TouristAttractionsViewer();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text('Tourist Attractions'),
      ),
      body: Center(
        child: InteractiveViewer(
          child: Image.asset(
            'assets/bg/tourist attractions.png',
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => const Icon(
              Icons.broken_image,
              color: Colors.white,
              size: 80,
            ),
          ),
        ),
      ),
    );
  }
}
