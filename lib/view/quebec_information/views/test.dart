import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
void main() {
  runApp(const MaterialApp(home: SeasonsScreen()));
}
class SeasonsScreen extends StatelessWidget {
  const SeasonsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Winter (Largest Circle)
            Positioned(
              left: 20,
              child: CircleWidget(
                imagePath: 'assets/quebec_information/activity_detail.png',
                label: 'Winter',
                circleSize: 180,
              ),
            ),
            // Spring
            Positioned(
              top: 180,
              right: 40,
              child: CircleWidget(
                imagePath: 'assets/quebec_information/activity_detail.png',
                label: 'Spring',
                circleSize: 100,
              ),
            ),
            // Summer
            Positioned(
              bottom: 230,
              right: 40,
              child: CircleWidget(
                imagePath: 'assets/quebec_information/activity_detail.png',
                label: 'Summer',
                circleSize: 120,
              ),
            ),
            // Fall (Smallest Circle)
            Positioned(
              bottom: 180,
              left: 90,
              child: CircleWidget(
                imagePath: 'assets/quebec_information/activity_detail.png',
                label: 'Fall',
                circleSize: 80,
              ),
            ),
          ],
        ),
      ),

    );
  }
}
class CircleWidget extends StatelessWidget {
  final String imagePath;
  final String label;
  final double circleSize;
  const CircleWidget({
    super.key,
    required this.imagePath,
    required this.label,
    required this.circleSize,
  });
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        ClipOval(
          child: Image.asset(
            imagePath,
            width: circleSize,
            height: circleSize,
            fit: BoxFit.cover,
          ),
        ),
        // Centered Text
        Text(
          label,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            shadows: [
              Shadow(blurRadius: 10, color: Colors.black),
            ],
          ),
        ),
      ],
    );
  }
}






//
// import 'package:flutter/material.dart';
// import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
// void main() {
//   runApp(const MaterialApp(home: StaggeredGridScreen()));
// }
// class StaggeredGridScreen extends StatelessWidget {
//   const StaggeredGridScreen({super.key});
//   @override
//   Widget build(BuildContext context) {
//     List<Map<String, dynamic>> seasons = [
//       {'image': 'assets/quebec_information/activity_detail.png', 'label': 'Winter'},
//       {'image': 'assets/quebec_information/activity_detail.png', 'label': 'Spring'},
//       {'image': 'assets/quebec_information/activity_detail.png', 'label': 'Summer'},
//       {'image': 'assets/quebec_information/activity_detail.png', 'label': 'Fall'},
//     ];
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: MasonryGridView.builder(
//           gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 2, // Adjust number of columns here
//           ),
//           itemCount: seasons.length,
//           itemBuilder: (context, index) {
//             return CircleWidget(
//               imagePath: seasons[index]['image'],
//               label: seasons[index]['label'],
//               circleSize: (index % 2 == 0) ? 180 : 120, // Alternate sizes
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
// class CircleWidget extends StatelessWidget {
//   final String imagePath;
//   final String label;
//   final double circleSize;
//   const CircleWidget({
//     super.key,
//     required this.imagePath,
//     required this.label,
//     required this.circleSize,
//   });
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           ClipOval(
//             child: Image.asset(
//               imagePath,
//               width: circleSize,
//               height: circleSize,
//               fit: BoxFit.cover,
//             ),
//           ),
//           // Centered Text
//           Text(
//             label,
//             style: const TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               shadows: [Shadow(blurRadius: 8, color: Colors.black)],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
