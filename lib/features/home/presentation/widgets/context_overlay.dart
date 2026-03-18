// features/home/presentation/widgets/context_overlay.dart

import 'package:flutter/material.dart';
import 'dart:ui';
import '../../domain/entities/why_it_matters.dart';
import '../../domain/entities/past_event.dart';
import '../bloc/home_event.dart';

class ContextOverlay extends StatefulWidget {
  final OverlayType type;
  final List<dynamic> cards; // List<WhyItMatters> or List<PastEvent>
  final int currentIndex;
  final VoidCallback onClose;
  final Function(int) onSwipe;

  const ContextOverlay({
    super.key,
    required this.type,
    required this.cards,
    required this.currentIndex,
    required this.onClose,
    required this.onSwipe,
  });

  @override
  State<ContextOverlay> createState() => _ContextOverlayState();
}

class _ContextOverlayState extends State<ContextOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.currentIndex);

    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    // ✅ Slide from top instead of bottom
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -1), // From top
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_controller);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _close() async {
    await _controller.reverse();
    widget.onClose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _close, // ✅ Tap outside to close
      child: Material(
        color: Colors.transparent,
        child: Stack(
          children: [
            // Backdrop
            FadeTransition(
              opacity: _fadeAnimation,
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  color: Colors.black.withOpacity(0.5),
                ),
              ),
            ),

            // ✅ Positioned at top
            SlideTransition(
              position: _slideAnimation,
              child: Align(
                alignment: Alignment.topCenter,
                child: GestureDetector(
                  onTap: () {}, // Prevent closing when tapping card
                  child: Container(
                    margin: EdgeInsets.only(
                      top: MediaQuery.of(context).padding.top + 16,
                      left: 16,
                      right: 16,
                    ),
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height * 0.65,
                    ),
                    // ✅ Glassmorphic style
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.2),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Header
                              _buildHeader(),

                              // Content
                              Flexible(
                                child: _buildContent(),
                              ),

                              // ✅ Close hint at bottom
                              _buildCloseHint(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withOpacity(0.1),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Text(
            widget.type == OverlayType.whyItMatters ? '💡' : '📅',
            style: const TextStyle(fontSize: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              widget.type == OverlayType.whyItMatters
                  ? 'Why It Matters'
                  : 'Past Events',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.close,
              color: Colors.white.withOpacity(0.8),
            ),
            onPressed: _close,
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        // Page Indicator
        if (widget.cards.length > 1) _buildPageIndicator(),

        // PageView
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.cards.length,
            onPageChanged: (index) {
              widget.onSwipe(index - widget.currentIndex);
            },
            itemBuilder: (context, index) {
              final card = widget.cards[index];
              final text =
              card is WhyItMatters ? card.text : (card as PastEvent).text;

              return SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Text(
                  text,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 15,
                    height: 1.6,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPageIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chevron_left,
            color: widget.currentIndex > 0
                ? Colors.white
                : Colors.white.withOpacity(0.3),
            size: 24,
          ),
          const SizedBox(width: 12),
          Text(
            '${widget.currentIndex + 1} of ${widget.cards.length}',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 12),
          Icon(
            Icons.chevron_right,
            color: widget.currentIndex < widget.cards.length - 1
                ? Colors.white
                : Colors.white.withOpacity(0.3),
            size: 24,
          ),
        ],
      ),
    );
  }

  // ✅ NEW: Close hint
  Widget _buildCloseHint() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Colors.white.withOpacity(0.1),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.touch_app,
            color: Colors.white.withOpacity(0.5),
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            'Tap outside to close',
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}