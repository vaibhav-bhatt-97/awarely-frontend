// // features/home/presentation/widgets/glassmorphic_bottom_nav.dart
//
// import 'package:flutter/material.dart';
// import 'dart:ui';
//
// class GlassmorphicBottomNav extends StatelessWidget {
//   final int currentIndex;
//   final Function(int) onTap;
//
//   const GlassmorphicBottomNav({
//     super.key,
//     required this.currentIndex,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Positioned(
//       bottom: 0,
//       left: 0,
//       right: 0,
//       child: ClipRRect(
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(24),
//           topRight: Radius.circular(24),
//         ),
//         child: BackdropFilter(
//           filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
//           child: Container(
//             height: 80,
//             decoration: BoxDecoration(
//               color: Colors.black.withOpacity(0.3),
//               border: Border(
//                 top: BorderSide(
//                   color: Colors.white.withOpacity(0.2),
//                   width: 1,
//                 ),
//               ),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _buildNavItem(
//                   icon: Icons.home_rounded,
//                   label: 'Home',
//                   index: 0,
//                 ),
//                 _buildNavItem(
//                   icon: Icons.search,
//                   label: 'Explore',
//                   index: 1,
//                 ),
//                 _buildNavItem(
//                   icon: Icons.bookmark_rounded,
//                   label: 'Saved',
//                   index: 2,
//                 ),
//                 _buildNavItem(
//                   icon: Icons.person_rounded,
//                   label: 'Profile',
//                   index: 3,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildNavItem({
//     required IconData icon,
//     required String label,
//     required int index,
//   }) {
//     final isSelected = currentIndex == index;
//
//     return GestureDetector(
//       onTap: () => onTap(index),
//       behavior: HitTestBehavior.opaque,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(
//               icon,
//               color: isSelected ? const Color(0xFF9DF9E1) : Colors.white.withOpacity(0.6),
//               size: 28,
//             ),
//             const SizedBox(height: 4),
//             Text(
//               label,
//               style: TextStyle(
//                 color: isSelected ? const Color(0xFF9DF9E1) : Colors.white.withOpacity(0.6),
//                 fontSize: 12,
//                 fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }