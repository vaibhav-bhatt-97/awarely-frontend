// features/home/presentation/pages/home_page.dart

import 'package:awarely/features/home/presentation/profile/presentation/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import '../widgets/article_card.dart';
import '../widgets/context_overlay.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late PageController _pageController;
  int _bottomNavIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        extendBodyBehindAppBar: true,
        extendBody: true, // ✅ Extend body behind bottom nav
        body: SafeArea(
          top: false,
          bottom: false, // ✅ Don't apply safe area to bottom (nav bar handles it)
          child: BlocConsumer<HomeBloc, HomeState>(
            listener: (context, state) {
              if (state is HomeError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            builder: (context, state) {
              // Show different content based on bottom nav
              if (_bottomNavIndex != 0) {
                return _buildOtherScreens();
              }

              if (state is HomeLoading) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF9DF9E1),
                  ),
                );
              }

              if (state is HomeLoaded) {
                return Stack(
                  children: [
                    // Main Content
                    _buildPageView(state),

                    // Overlay
                    if (state.selectedOverlay != null) _buildOverlay(state),

                    // Swipe Hint (show on first article)
                    if (state.currentIndex == 0) _buildSwipeHint(),
                  ],
                );
              }

              if (state is HomeError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          color: Colors.white,
                          size: 64,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          state.message,
                          style: const TextStyle(color: Colors.white),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () {
                            context.read<HomeBloc>().add(const LoadArticles());
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
        // ✅ Updated Bottom Navigation (Solid Black)
        bottomNavigationBar: _buildBottomNavBar(),
      ),
    );
  }

  Widget _buildPageView(HomeLoaded state) {
    return PageView.builder(
      controller: _pageController,
      scrollDirection: Axis.vertical,
      itemCount: state.articles.length,
      onPageChanged: (index) {
        // HapticFeedback.lightImpact();
        context.read<HomeBloc>().add(SwipeToArticle(index));
      },
      itemBuilder: (context, index) {
        final article = state.articles[index];

        return ArticleCard(
          article: article,
          onSave: () {
            HapticFeedback.mediumImpact();
            context.read<HomeBloc>().add(ToggleSaveArticle(article.id));
          },
          onShare: () {
            context.read<HomeBloc>().add(
              ShareArticle(articleId: article.id, url: article.url),
            );
          },
          onRead: () => _openFullArticle(article.url),
          onOpenOverlay: (type) {
            HapticFeedback.mediumImpact();
            context.read<HomeBloc>().add(OpenOverlay(type));
          },
        );
      },
    );
  }

  Widget _buildOverlay(HomeLoaded state) {
    final cards = state.selectedOverlay == OverlayType.whyItMatters
        ? state.currentArticle.whyItMatters
        : state.currentArticle.pastEvents;

    return ContextOverlay(
      type: state.selectedOverlay!,
      cards: cards,
      currentIndex: state.overlayCardIndex,
      onClose: () {
        context.read<HomeBloc>().add(const CloseOverlay());
      },
      onSwipe: (direction) {
        context.read<HomeBloc>().add(SwipeOverlayCard(direction));
      },
    );
  }

  Widget _buildSwipeHint() {
    return Positioned(
      bottom: 120, // Above bottom nav
      left: 0,
      right: 0,
      child: Column(
        children: [
          Icon(
            Icons.keyboard_arrow_up,
            color: Colors.white.withOpacity(0.5),
            size: 32,
          ),
          Text(
            'Swipe up for next',
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOtherScreens() {
    // Show based on bottom nav index
    switch (_bottomNavIndex) {
      case 1:
        return _buildComingSoonScreen('Explore');
      case 2:
        return _buildComingSoonScreen('Saved Articles');
      case 3:
        return const ProfilePage(); // ✅ Profile with logout
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildComingSoonScreen(String title) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.construction,
            color: Colors.white.withOpacity(0.5),
            size: 64,
          ),
          const SizedBox(height: 16),
          Text(
            '$title - Coming Soon',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ✅ NEW: Solid Black Bottom Nav
  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        border: Border(
          top: BorderSide(
            color: Colors.transparent.withOpacity(0.1),
            width: 0.5,
          ),
        ),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                index: 0,
              ),
              _buildNavItem(
                icon: Icons.explore_outlined,
                label: 'Explore',
                index: 1,
              ),
              _buildNavItem(
                icon: Icons.bookmark_border_rounded,
                label: 'Saved',
                index: 2,
              ),
              _buildNavItem(
                icon: Icons.person_outline_rounded,
                label: 'Profile',
                index: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = _bottomNavIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _bottomNavIndex = index;
        });
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? const Color(0xFF9DF9E1)
                  : Colors.white.withOpacity(0.5),
              size: 26,
            ),
            const SizedBox(height: 4),
            // Text(
            //   label,
            //   style: TextStyle(
            //     color: isSelected
            //         ? const Color(0xFF9DF9E1)
            //         : Colors.white.withOpacity(0.5),
            //     fontSize: 11,
            //     fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Future<void> _openFullArticle(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open article')),
        );
      }
    }
  }
}