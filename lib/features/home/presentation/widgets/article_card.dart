// features/home/presentation/widgets/article_card.dart

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:ui';
import '../../domain/entities/article.dart';
import '../bloc/home_event.dart';

class ArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback? onSave;
  final VoidCallback? onShare;
  final VoidCallback? onRead;
  final Function(OverlayType)? onOpenOverlay;

  const ArticleCard({
    super.key,
    required this.article,
    this.onSave,
    this.onShare,
    this.onRead,
    this.onOpenOverlay,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Media Section
        _buildMediaSection(context),

        // Glassmorphic Headline Card
        _buildHeadlineCard(context),
        // Context Pills
        _buildContextPills(context),
        // Action Buttons (Right side)
        _buildActionButtons(context),
      ],
    );
  }

  Widget _buildMediaSection(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: MediaQuery.of(context).size.height * 0.5,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Image
          if (article.imageUrl != null)
            CachedNetworkImage(
              imageUrl: article.imageUrl!,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: Colors.grey[300],
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                color: Colors.grey[300],
                child: const Icon(Icons.broken_image, size: 50),
              ),
            )
          else
            Container(
              color: Colors.grey[300],
              child: const Center(
                child: Icon(Icons.article, size: 50),
              ),
            ),

          // Gradient Overlay
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 200,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.8),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeadlineCard(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Positioned(
      top: screenHeight * 0.33, // Overlaps media by 5%
      left: 6,
      right: 6,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                GestureDetector(
                  onTap: onRead,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Category Tag
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _getCategoryIcon(),
                              style: const TextStyle(fontSize: 12),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _getCategoryText(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Headline
                      Text(
                        article.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          height: 1.3,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 12),

                      // Source & Time
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              article.sourceName,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 14,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _getTimeAgo(article.publishedAt),
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.6),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContextPills(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Positioned(
      top: screenHeight * 0.6,
      left: 16,
      right: 80, // Leave space for action buttons
      child: Column(
        children: [
          // Why It Matters Pill
          if (article.whyItMatters.isNotEmpty)
            _buildContextPill(
              context: context,
              icon: '💡',
              title: 'Why It Matters',
              preview: article.whyItMatters.first.text,
              onTap: () => onOpenOverlay?.call(OverlayType.whyItMatters),
            ),

          const SizedBox(height: 12),

          // Past Events Pill
          if (article.pastEvents.isNotEmpty)
            _buildContextPill(
              context: context,
              icon: '📅',
              title: 'Past Events',
              preview: article.pastEvents.first.text,
              onTap: () => onOpenOverlay?.call(OverlayType.pastEvents),
            ),
        ],
      ),
    );
  }

  Widget _buildContextPill({
    required BuildContext context,
    required String icon,
    required String title,
    required String preview,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(icon, style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.chevron_right,
                      color: Colors.white.withOpacity(0.6),
                      size: 20,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  preview,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 13,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Positioned(
      right: 16,
      bottom: screenHeight * 0.17,
      child: Column(
        children: [

          // Read Full Button
          _buildActionButton(
            icon: Icons.article,
            onTap: onRead,
          ),

          const SizedBox(height: 12),

          // Share Button
          _buildActionButton(
            icon: Icons.share,
            onTap: onShare,
          ),

          const SizedBox(height: 12),

          // Save Button
          _buildActionButton(
            icon: article.isSaved ? Icons.bookmark : Icons.bookmark_border,
            onTap: onSave,
            color: article.isSaved ? Colors.amber : Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    VoidCallback? onTap,
    Color color = Colors.white,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.3),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Icon(
          icon,
          color: color,
          size: 24,
        ),
      ),
    );
  }

  String _getCategoryIcon() {
    // You can map based on article category
    return '🔥';
  }

  String _getCategoryText() {
    return 'Breaking News';
  }

  Color _getCategoryColor() {
    return Colors.red.withOpacity(0.8);
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}