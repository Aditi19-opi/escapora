// import 'package:flutter/material.dart';

// class LibraryHeader extends StatelessWidget {
//   const LibraryHeader({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 16, 16, 0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           ShaderMask(
//             blendMode: BlendMode.srcIn,
//             shaderCallback: (bounds) => const LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [
//                 Color.fromARGB(255, 111, 101, 121),
//                 Color(0xFFFFFFFF), // Crisp white highlight at the top
//                 Color.fromARGB(
//                     255, 62, 54, 70), // Warm champagne-white transition
//               ],
//             ).createShader(
//               Rect.fromLTWH(0, 0, bounds.width, bounds.height),
//             ),
//             child: const Text(
//               'Library',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontFamily: 'serif',
//                 fontSize: 35,
//                 height: 1.1,
//                 color: Colors.white, // Must be non-transparent for srcIn
//               ),
//             ),
//           ),
//           const SizedBox(height: 4),
//           const Text(
//             'Your personal collection of stories.',
//             style: TextStyle(
//               color: Color(0xFFBBA3C3),
//               fontSize: 14,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
