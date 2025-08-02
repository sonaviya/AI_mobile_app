// import 'package:flutter/material.dart';
//
// class CustomTabBar extends StatefulWidget {
//   final TabController tabController;
//
//   const CustomTabBar({super.key, required this.tabController});
//
//   @override
//   _CustomTabBarState createState() => _CustomTabBarState();
// }
//
// class _CustomTabBarState extends State<CustomTabBar> {
//   @override
//   Widget build(BuildContext context) {
//     return TabBar(
//       controller: widget.tabController,
//       indicator: BoxDecoration(
//         color: Colors.transparent,
//         border: Border(
//           bottom: BorderSide(
//             color: Colors.blue.shade900, // Change to your preferred color
//             width: 4,
//           ),
//         ),
//       ),
//       labelColor: Colors.blue.shade900, // Selected tab text color
//       unselectedLabelColor: Colors.grey, // Unselected tab text color
//       labelStyle: const TextStyle(fontWeight: FontWeight.bold),
//       unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
//       tabs: const [
//         Tab(text: "Growing Sector"),
//         Tab(text: "On Demand Profession"),
//       ],
//     );
//   }
// }
