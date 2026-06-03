// import 'package:advocatebooking/advocate/case_status.dart';
// import 'package:advocatebooking/advocate/clients.dart';
// import 'package:advocatebooking/advocate/payment%20history.dart';
// import 'package:advocatebooking/advocate/profileadv.dart';
// import 'package:advocatebooking/advocate/view_feedback.dart';
// import 'package:advocatebooking/advocate/view_work_details.dart';
// import 'package:advocatebooking/advocate/viewcase_request.dart';
// import 'package:advocatebooking/user/login.dart';
// import 'package:advocatebooking/user/registration.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';

// class AdvocateHomePage extends StatefulWidget {
//   const AdvocateHomePage({super.key});

//   @override
//   State<AdvocateHomePage> createState() => _AdvocateHomePageState();
// }

// Map<String, dynamic> view_profile = {};

// class _AdvocateHomePageState extends State<AdvocateHomePage>
//     with SingleTickerProviderStateMixin {
//   final Dio _dio = Dio();
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );
//     _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
//     );
//     get_profile();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   Future<void> get_profile() async {
//     try {
//       final response = await _dio.get('$baseurl/ViewProfileadv/$loginid/');
//       print(response.data);
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final data = response.data;
//         if (data is List &&
//             data.isNotEmpty &&
//             data[0] is Map<String, dynamic>) {
//           setState(() {
//             view_profile = data[0];
//             _isLoading = false;
//           });
//         } else if (data is Map<String, dynamic>) {
//           setState(() {
//             view_profile = data;
//             _isLoading = false;
//           });
//         } else {
//           showError('Unexpected response format');
//           setState(() => _isLoading = false);
//         }
//       } else {
//         showError('Failed to load profile');
//         setState(() => _isLoading = false);
//       }
//       _animationController.forward();
//     } catch (e) {
//       print('Error: $e');
//       showError('Error: $e');
//       setState(() => _isLoading = false);
//     }
//   }

//   void showError(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: Colors.red,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//       ),
//     );
//   }

//   void logout(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (BuildContext context) {
//         return Dialog(
//           elevation: 0,
//           backgroundColor: Colors.transparent,
//           child: Container(
//             padding: const EdgeInsets.all(24),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(30),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.2),
//                   spreadRadius: 5,
//                   blurRadius: 15,
//                   offset: const Offset(0, 5),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: const BoxDecoration(
//                     color: Color(0xFFFFE5E5),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(Icons.logout, color: Colors.red, size: 40),
//                 ),
//                 const SizedBox(height: 20),
//                 const Text(
//                   'Logout',
//                   style: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF1A1A3D),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 const Text(
//                   'Are you sure you want to logout?',
//                   style: TextStyle(fontSize: 16, color: Colors.grey),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 30),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: TextButton(
//                         onPressed: () => Navigator.of(context).pop(),
//                         style: TextButton.styleFrom(
//                           padding: const EdgeInsets.symmetric(vertical: 15),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(15),
//                             side: const BorderSide(color: Colors.grey),
//                           ),
//                         ),
//                         child: const Text(
//                           'Cancel',
//                           style: TextStyle(
//                             color: Colors.grey,
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 15),
//                     Expanded(
//                       child: ElevatedButton(
//                         onPressed: () {
//                           Navigator.pushReplacement(
//                             context,
//                             MaterialPageRoute(builder: (context) => login()),
//                           );
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.red,
//                           padding: const EdgeInsets.symmetric(vertical: 15),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                           elevation: 0,
//                         ),
//                         child: const Text(
//                           'Logout',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final imageUrl =
//         view_profile['image'] != null &&
//             view_profile['image'].toString().isNotEmpty
//         ? '$baseurl${view_profile['image']}'
//         : 'https://ui-avatars.com/api/?name=${view_profile['Name'] ?? 'Advocate'}&background=4A3B94&color=fff&size=200';

//     return Scaffold(
//       backgroundColor: const Color(0xFF1A1A3D),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF1A1A3D),
//         elevation: 0,
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: const Icon(Icons.menu, color: Colors.white, size: 24),
//             ),
//             onPressed: () => Scaffold.of(context).openDrawer(),
//           ),
//         ),
//         title: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: const Icon(Icons.gavel, color: Colors.white, size: 24),
//             ),
//             const SizedBox(width: 12),
//             const Text(
//               'Advocate Dashboard',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 letterSpacing: 1.2,
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           Container(
//             margin: const EdgeInsets.only(right: 12),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.2),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: IconButton(
//               onPressed: () => logout(context),
//               icon: const Icon(Icons.logout, color: Colors.white),
//               tooltip: 'Logout',
//             ),
//           ),
//         ],
//       ),
//       drawer: Drawer(
//         width: MediaQuery.of(context).size.width * 0.85,
//         child: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [Color(0xFF1A1A3D), Color(0xFF2A2A5A)],
//             ),
//           ),
//           child: _isLoading
//               ? const Center(
//                   child: CircularProgressIndicator(color: Colors.white),
//                 )
//               : ListView(
//                   padding: EdgeInsets.zero,
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.fromLTRB(20, 40, 20, 30),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.1),
//                         borderRadius: const BorderRadius.only(
//                           bottomLeft: Radius.circular(30),
//                           bottomRight: Radius.circular(30),
//                         ),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               InkWell(
//                                 onTap: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) => ProfilePageadv(),
//                                     ),
//                                   );
//                                 },
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                     shape: BoxShape.circle,
//                                     border: Border.all(
//                                       color: Colors.white,
//                                       width: 3,
//                                     ),
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: Colors.black.withOpacity(0.2),
//                                         blurRadius: 10,
//                                         offset: const Offset(0, 5),
//                                       ),
//                                     ],
//                                   ),
//                                   child: CircleAvatar(
//                                     radius: 45,
//                                     backgroundColor: Colors.white,
//                                     backgroundImage: NetworkImage(imageUrl),
//                                     onBackgroundImageError: (_, __) =>
//                                         const Icon(Icons.person, size: 45),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 16),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       view_profile['Name'] ?? 'Advocate',
//                                       style: const TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 20,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Container(
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 10,
//                                         vertical: 4,
//                                       ),
//                                       decoration: BoxDecoration(
//                                         color: const Color(0xFF4A3B94),
//                                         borderRadius: BorderRadius.circular(20),
//                                       ),
//                                       child: Text(
//                                         view_profile['Expertise'] ??
//                                             'Legal Professional',
//                                         style: const TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 20),
//                           Container(
//                             padding: const EdgeInsets.all(16),
//                             decoration: BoxDecoration(
//                               color: Colors.white.withOpacity(0.1),
//                               borderRadius: BorderRadius.circular(15),
//                             ),
//                             child: Column(
//                               children: [
//                                 _buildDrawerInfoRow(
//                                   Icons.email_outlined,
//                                   view_profile['Email'] ??
//                                       'Email not available',
//                                 ),
//                                 const SizedBox(height: 12),
//                                 _buildDrawerInfoRow(
//                                   Icons.phone_outlined,
//                                   view_profile['Phone']?.toString() ??
//                                       'Phone not available',
//                                 ),
//                                 const SizedBox(height: 12),
//                                 _buildDrawerInfoRow(
//                                   Icons.school_outlined,
//                                   view_profile['Qualification']?.toString() ??
//                                       'Qualification not available',
//                                 ),
//                                 const SizedBox(height: 12),
//                                 _buildDrawerInfoRow(
//                                   Icons.work_history_outlined,
//                                   view_profile['Experience']?.toString() ??
//                                       'Experience not available',
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     _buildDrawerTile(
//                       icon: Icons.star,
//                       title: 'View Feedback',
//                       color: Colors.amber,
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => viewfeedback(),
//                           ),
//                         );
//                       },
//                     ),
//                     _buildDrawerTile(
//                       icon: Icons.groups,
//                       title: 'View Clients',
//                       color: Colors.blue,
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => ViewClientsPage(),
//                           ),
//                         );
//                       },
//                     ),
//                     const Divider(
//                       color: Colors.white24,
//                       height: 40,
//                       indent: 20,
//                       endIndent: 20,
//                     ),
//                     _buildDrawerTile(
//                       icon: Icons.history,
//                       title: 'Payement History',
//                       color: Colors.grey,
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => PaymentHistoryPageadv(),
//                           ),
//                         );
//                       },
//                     ),
//                     // _buildDrawerTile(
//                     //   icon: Icons.help,
//                     //   title: 'Help & Support',
//                     //   color: Colors.grey,
//                     //   onTap: () {},
//                     // ),
//                   ],
//                 ),
//         ),
//       ),
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [Color(0xFF1A1A3D), Color(0xFF2A2A5A)],
//           ),
//         ),
//         child: _isLoading
//             ? const Center(
//                 child: CircularProgressIndicator(color: Colors.white),
//               )
//             : SafeArea(
//                 child: SingleChildScrollView(
//                   physics: const AlwaysScrollableScrollPhysics(),
//                   padding: EdgeInsets.zero,
//                   child: Column(
//                     children: [
//                       FadeTransition(
//                         opacity: _fadeAnimation,
//                         child: Padding(
//                           padding: const EdgeInsets.all(20),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               // Welcome Section
//                               Container(
//                                 width: double.infinity,
//                                 padding: const EdgeInsets.all(20),
//                                 decoration: BoxDecoration(
//                                   gradient: const LinearGradient(
//                                     colors: [
//                                       Color(0xFF4A3B94),
//                                       Color(0xFF6B4E9E),
//                                     ],
//                                     begin: Alignment.topLeft,
//                                     end: Alignment.bottomRight,
//                                   ),
//                                   borderRadius: BorderRadius.circular(20),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Colors.black.withOpacity(0.2),
//                                       blurRadius: 10,
//                                       offset: const Offset(0, 5),
//                                     ),
//                                   ],
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     Container(
//                                       padding: const EdgeInsets.all(12),
//                                       decoration: BoxDecoration(
//                                         color: Colors.white.withOpacity(0.2),
//                                         borderRadius: BorderRadius.circular(15),
//                                       ),
//                                       child: const Icon(
//                                         Icons.waving_hand,
//                                         color: Colors.white,
//                                         size: 30,
//                                       ),
//                                     ),
//                                     const SizedBox(width: 15),
//                                     Expanded(
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           const Text(
//                                             'Welcome back!',
//                                             style: TextStyle(
//                                               color: Colors.white70,
//                                               fontSize: 14,
//                                             ),
//                                           ),
//                                           const SizedBox(height: 5),
//                                           Text(
//                                             'Adv. ${view_profile['Name'] ?? 'Advocate'}',
//                                             style: const TextStyle(
//                                               color: Colors.white,
//                                               fontSize: 22,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               const SizedBox(height: 30),

//                               // Quick Actions Header
//                               const Text(
//                                 'Quick Actions',
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               const SizedBox(height: 5),
//                               const Text(
//                                 'Manage your legal practice',
//                                 style: TextStyle(
//                                   color: Colors.white70,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                               const SizedBox(height: 20),

//                               // Action Cards Grid
//                               GridView.count(
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 crossAxisCount: 2,
//                                 crossAxisSpacing: 16,
//                                 mainAxisSpacing: 16,
//                                 childAspectRatio: 1.1,
//                                 children: [
//                                   _buildActionCard(
//                                     icon: Icons.request_page,
//                                     title: 'Case Requests',
//                                     description: 'View & manage requests',
//                                     gradient: const LinearGradient(
//                                       colors: [
//                                         Color(0xFF4A3B94),
//                                         Color(0xFF6B4E9E),
//                                       ],
//                                     ),
//                                     onTap: () {
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (context) =>
//                                               const ViewCaseResult(),
//                                         ),
//                                       );
//                                     },
//                                   ),
//                                   _buildActionCard(
//                                     icon: Icons.work_outline,
//                                     title: 'Work Details',
//                                     description: 'Track your cases',
//                                     gradient: const LinearGradient(
//                                       colors: [
//                                         Color(0xFF2C3E50),
//                                         Color(0xFF3498DB),
//                                       ],
//                                     ),
//                                     onTap: () {
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (context) =>
//                                               const AdvocateCaseDetailsPage(),
//                                         ),
//                                       );
//                                     },
//                                   ),
//                                   _buildActionCard(
//                                     icon: Icons.groups,
//                                     title: 'Clients',
//                                     description: 'View your clients',
//                                     gradient: const LinearGradient(
//                                       colors: [
//                                         Color(0xFF8E44AD),
//                                         Color(0xFF9B59B6),
//                                       ],
//                                     ),
//                                     onTap: () {
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (context) =>
//                                               const ViewClientsPage(),
//                                         ),
//                                       );
//                                     },
//                                   ),
//                                   _buildActionCard(
//                                     icon: Icons.star,
//                                     title: 'Feedback',
//                                     description: 'View client reviews',
//                                     gradient: const LinearGradient(
//                                       colors: [
//                                         Color(0xFFE67E22),
//                                         Color(0xFFF39C12),
//                                       ],
//                                     ),
//                                     onTap: () {
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (context) => viewfeedback(),
//                                         ),
//                                       );
//                                     },
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 30),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//       ),
//     );
//   }

//   Widget _buildDrawerInfoRow(IconData icon, String text) {
//     return Row(
//       children: [
//         Icon(icon, color: Colors.white70, size: 16),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Text(
//             text,
//             style: const TextStyle(color: Colors.white70, fontSize: 13),
//             overflow: TextOverflow.ellipsis,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildDrawerTile({
//     required IconData icon,
//     required String title,
//     required Color color,
//     required VoidCallback onTap,
//   }) {
//     return ListTile(
//       leading: Container(
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.2),
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Icon(icon, color: color, size: 22),
//       ),
//       title: Text(
//         title,
//         style: const TextStyle(color: Colors.white, fontSize: 16),
//       ),
//       onTap: onTap,
//     );
//   }

//   Widget _buildActionCard({
//     required IconData icon,
//     required String title,
//     required String description,
//     required Gradient gradient,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//           gradient: gradient,
//           borderRadius: BorderRadius.circular(20),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.2),
//               blurRadius: 10,
//               offset: const Offset(0, 5),
//             ),
//           ],
//         ),
//         child: Stack(
//           children: [
//             Positioned(
//               top: -20,
//               right: -20,
//               child: Container(
//                 width: 80,
//                 height: 80,
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.1),
//                   shape: BoxShape.circle,
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(10),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.2),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Icon(icon, color: Colors.white, size: 28),
//                   ),
//                   const SizedBox(height: 15),
//                   Text(
//                     title,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   Text(
//                     description,
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.9),
//                       fontSize: 11,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:advocatebooking/advocate/case_status.dart';
import 'package:advocatebooking/advocate/clients.dart';
import 'package:advocatebooking/advocate/payment%20history.dart';
import 'package:advocatebooking/advocate/profileadv.dart';
import 'package:advocatebooking/advocate/view_feedback.dart';
import 'package:advocatebooking/advocate/view_work_details.dart';
import 'package:advocatebooking/advocate/viewcase_request.dart';
import 'package:advocatebooking/user/login.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class AdvocateHomePage extends StatefulWidget {
  const AdvocateHomePage({super.key});

  @override
  State<AdvocateHomePage> createState() => _AdvocateHomePageState();
}

Map<String, dynamic> view_profile = {};

class _AdvocateHomePageState extends State<AdvocateHomePage>
    with SingleTickerProviderStateMixin {
  final Dio _dio = Dio();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  bool _isLoading = true;

  // Color palette
  static const Color primaryBlue = Color(0xFF1B3A6B);
  static const Color accentBlue = Color(0xFF2557A7);
  static const Color lightBlue = Color(0xFFE8EEF7);
  static const Color sectionBg = Color(0xFFF4F6FA);
  static const Color borderColor = Color(0xFFD0D9E8);
  static const Color labelColor = Color(0xFF4A5568);

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    get_profile();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> get_profile() async {
    try {
      final response = await _dio.get('$baseurl/ViewProfileadv/$loginid/');
      print(response.data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        if (data is List && data.isNotEmpty && data[0] is Map<String, dynamic>) {
          setState(() {
            view_profile = data[0];
            _isLoading = false;
          });
        } else if (data is Map<String, dynamic>) {
          setState(() {
            view_profile = data;
            _isLoading = false;
          });
        } else {
          showError('Unexpected response format');
          setState(() => _isLoading = false);
        }
      } else {
        showError('Failed to load profile');
        setState(() => _isLoading = false);
      }
      _animationController.forward();
    } catch (e) {
      print('Error: $e');
      showError('Error: $e');
      setState(() => _isLoading = false);
    }
  }

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void logout(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  spreadRadius: 2,
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFE5E5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.logout, color: Colors.red, size: 32),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Logout',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: primaryBlue,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Are you sure you want to logout?',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          side: const BorderSide(color: borderColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            color: labelColor,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => login()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Logout',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl =
        view_profile['image'] != null &&
            view_profile['image'].toString().isNotEmpty
        ? '$baseurl${view_profile['image']}'
        : 'https://ui-avatars.com/api/?name=${view_profile['Name'] ?? 'Advocate'}&background=1B3A6B&color=fff&size=200';

    return Scaffold(
      backgroundColor: sectionBg,
      appBar: AppBar(
        backgroundColor: primaryBlue,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white, size: 26),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text(
          'Advocate Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfilePageadv()),
                );
              },
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white.withOpacity(0.2),
                backgroundImage: NetworkImage(imageUrl),
                onBackgroundImageError: (_, __) {},
                child: view_profile['image'] == null
                    ? const Icon(Icons.person, color: Colors.white, size: 22)
                    : null,
              ),
            ),
          ),
        ],
      ),

      // ── DRAWER ──
      drawer: Drawer(
        width: MediaQuery.of(context).size.width * 0.82,
        backgroundColor: Colors.white,
        child: _isLoading
            ? const Center(child: CircularProgressIndicator(color: primaryBlue))
            : ListView(
                padding: EdgeInsets.zero,
                children: [
                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).padding.top + 20,
                      bottom: 24,
                      left: 20,
                      right: 20,
                    ),
                    color: primaryBlue,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ProfilePageadv(),
                                  ),
                                );
                              },
                              child: CircleAvatar(
                                radius: 36,
                                backgroundColor: Colors.white,
                                backgroundImage: NetworkImage(imageUrl),
                                onBackgroundImageError: (_, __) {},
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    view_profile['Name'] ?? 'Advocate',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      view_profile['Expertise'] ?? 'Legal Professional',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildDrawerInfoRow(Icons.email_outlined,
                            view_profile['Email'] ?? 'Email not available'),
                        const SizedBox(height: 8),
                        _buildDrawerInfoRow(Icons.phone_outlined,
                            view_profile['Phone']?.toString() ?? 'Phone not available'),
                        const SizedBox(height: 8),
                        _buildDrawerInfoRow(Icons.school_outlined,
                            view_profile['Qualification']?.toString() ?? 'Qualification not available'),
                        const SizedBox(height: 8),
                        _buildDrawerInfoRow(Icons.work_history_outlined,
                            view_profile['Experience']?.toString() ?? 'Experience not available'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildDrawerTile(
                    icon: Icons.star_outline,
                    title: 'View Feedback',
                    iconColor: const Color(0xFFF59E0B),
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => viewfeedback()));
                    },
                  ),
                  _buildDrawerTile(
                    icon: Icons.groups_outlined,
                    title: 'View Clients',
                    iconColor: accentBlue,
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => ViewClientsPage()));
                    },
                  ),
                  const Divider(height: 1, color: borderColor, indent: 16, endIndent: 16),
                  _buildDrawerTile(
                    icon: Icons.history,
                    title: 'Payment History',
                    iconColor: labelColor,
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => PaymentHistoryPageadv()));
                    },
                  ),
                  const Divider(height: 1, color: borderColor, indent: 16, endIndent: 16),
                  _buildDrawerTile(
                    icon: Icons.logout,
                    title: 'Logout',
                    iconColor: Colors.red,
                    onTap: () {
                      Navigator.pop(context);
                      logout(context);
                    },
                  ),
                ],
              ),
      ),

      // ── BODY ──
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: primaryBlue))
          : FadeTransition(
              opacity: _fadeAnimation,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── WELCOME BANNER ──
                    Container(
                      width: double.infinity,
                      color: Colors.white,
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Welcome, ${view_profile['Name'] ?? 'Advocate'}!',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w800,
                                    color: primaryBlue,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  view_profile['Expertise'] ?? 'Legal Professional',
                                  style: const TextStyle(
                                      fontSize: 13, color: labelColor),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: lightBlue,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.gavel,
                                color: primaryBlue, size: 28),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),

                    // ── QUICK ACTIONS SECTION HEADER ──
                    Container(
                      color: lightBlue,
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
                      child: const Text(
                        'Quick Actions',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: primaryBlue,
                        ),
                      ),
                    ),

                    // ── QUICK ACTION GRID ──
                    Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(16),
                      child: GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        childAspectRatio: 1.55,
                        children: [
                          _buildActionCard(
                            icon: Icons.request_page_outlined,
                            label: 'View Requests',
                            iconBgColor: accentBlue,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const ViewCaseResult()),
                              );
                            },
                          ),
                          _buildActionCard(
                            icon: Icons.work_outline,
                            label: 'My Cases',
                            iconBgColor: const Color(0xFF2E7D32),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const AdvocateCaseDetailsPage()),
                              );
                            },
                          ),
                          _buildActionCard(
                            icon: Icons.currency_rupee,
                            label: 'Payment History',
                            iconBgColor: const Color(0xFFE65100),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => PaymentHistoryPageadv()),
                              );
                            },
                          ),
                          _buildActionCard(
                            icon: Icons.person_outline,
                            label: 'My Profile',
                            iconBgColor: primaryBlue,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ProfilePageadv()),
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),

                    // ── PROFILE INFO SECTION ──
                    Container(
                      color: lightBlue,
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
                      child: const Text(
                        'Profile Info',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: primaryBlue,
                        ),
                      ),
                    ),
                    Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _buildInfoRow(
                            Icons.badge_outlined,
                            'Bar Council ID',
                            view_profile['Barcouncilid']?.toString() ?? '—',
                          ),
                          _buildDivider(),
                          _buildInfoRow(
                            Icons.account_balance_outlined,
                            'Court Location',
                            view_profile['courtlocation']?.toString() ?? '—',
                          ),
                          _buildDivider(),
                          _buildInfoRow(
                            Icons.currency_rupee,
                            'Consultation Fee',
                            '${view_profile['consultationfee']?.toString() ?? '—'}',
                          ),
                          _buildDivider(),
                          _buildInfoRow(
                            Icons.location_on_outlined,
                            'Place',
                            view_profile['Address']?.toString() ?? '—',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),

                    // ── LOGOUT BUTTON ──
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                      child: SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: () => logout(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Logout',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  // ─── Drawer Info Row ──────────────────────────────────────────────────────
  Widget _buildDrawerInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 14),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  // ─── Drawer Tile ──────────────────────────────────────────────────────────
  Widget _buildDrawerTile({
    required IconData icon,
    required String title,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF1A202C),
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(Icons.chevron_right, color: labelColor, size: 20),
      onTap: onTap,
    );
  }

  // ─── Quick Action Card ────────────────────────────────────────────────────
  Widget _buildActionCard({
    required IconData icon,
    required String label,
    required Color iconBgColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: iconBgColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconBgColor, size: 24),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A202C),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Profile Info Row ─────────────────────────────────────────────────────
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: lightBlue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: accentBlue, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(fontSize: 11, color: labelColor)),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A202C),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() =>
      const Divider(height: 1, color: borderColor, indent: 48);
}