// import 'package:advocatebooking/user/case_status.dart';
// import 'package:advocatebooking/user/chat.dart';
// import 'package:advocatebooking/user/complaint.dart';
// import 'package:advocatebooking/user/history.dart';
// import 'package:advocatebooking/user/login.dart';
// import 'package:advocatebooking/user/profile.dart';
// import 'package:advocatebooking/user/view_adv.dart';
// import 'package:flutter/material.dart';

// class Home_page extends StatelessWidget {
//   const Home_page({super.key});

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
//                         onPressed: () {
//                           Navigator.of(context).pop();
//                         },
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
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F7FA),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF1A1A3D),
//         elevation: 0,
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
//               'Law Mate',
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
//             margin: const EdgeInsets.only(right: 8),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.2),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: IconButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ChatPage()),
//                 );
//               },
//               icon: const Icon(Icons.chat_bubble, color: Colors.white),
//               tooltip: 'Chat with Gemini',
//             ),
//           ),
//           Container(
//             margin: const EdgeInsets.only(right: 12),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.2),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: IconButton(
//               onPressed: () {
//                 logout(context);
//               },
//               icon: const Icon(Icons.logout, color: Colors.white),
//               tooltip: 'Logout',
//             ),
//           ),
//         ],
//       ),
//       body: Container(
//         height: double.infinity,
//         width: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [Color(0xFF1A1A3D), Color(0xFF2A2A5A), Color(0xFF3A3A7A)],
//           ),
//         ),
//         child: SafeArea(
//           child: SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Welcome Section
//                   InkWell(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => ProfilePage()),
//                       );
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.all(20),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(
//                           color: Colors.white.withOpacity(0.2),
//                         ),
//                       ),
//                       child: Row(
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.all(12),
//                             decoration: BoxDecoration(
//                               color: const Color(0xFF4A3B94),
//                               borderRadius: BorderRadius.circular(15),
//                             ),
//                             child: const Icon(
//                               Icons.person,
//                               color: Colors.white,
//                               size: 30,
//                             ),
//                           ),
//                           const SizedBox(width: 15),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: const [
//                               Text(
//                                 'Welcome back!',
//                                 style: TextStyle(
//                                   color: Colors.white70,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                               SizedBox(height: 5),
//                               Text(
//                                 'User Dashboard',
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 22,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 30),

//                   // Quick Actions Header
//                   const Text(
//                     'Quick Actions',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       letterSpacing: 1,
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   const Text(
//                     'What would you like to do today?',
//                     style: TextStyle(color: Colors.white70, fontSize: 14),
//                   ),
//                   const SizedBox(height: 20),

//                   // Card Grid
//                   GridView.count(
//                     shrinkWrap: true,
//                     physics: const NeverScrollableScrollPhysics(),
//                     crossAxisCount: 2,
//                     crossAxisSpacing: 16,
//                     mainAxisSpacing: 16,
//                     childAspectRatio: 0.9,
//                     children: [
//                       _buildDashboardCard(
//                         context,
//                         icon: Icons.groups_rounded,
//                         label: 'Find Advocates',
//                         description: 'Browse legal professionals',
//                         gradient: const LinearGradient(
//                           colors: [Color(0xFF4A3B94), Color(0xFF6B4E9E)],
//                         ),
//                         onTap: () => Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => view_adv()),
//                         ),
//                       ),
//                       _buildDashboardCard(
//                         context,
//                         icon: Icons.history_edu,
//                         label: 'Case History',
//                         description: 'View your past cases',
//                         gradient: const LinearGradient(
//                           colors: [Color(0xFF2C3E50), Color(0xFF3498DB)],
//                         ),
//                         onTap: () => Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => CaseHistoryPage(),
//                           ),
//                         ),
//                       ),
//                       _buildDashboardCard(
//                         context,
//                         icon: Icons.auto_mode_rounded,
//                         label: 'Case Status',
//                         description: 'Track ongoing cases',
//                         gradient: const LinearGradient(
//                           colors: [Color(0xFF8E44AD), Color(0xFF9B59B6)],
//                         ),
//                         onTap: () => Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => case_status(),
//                           ),
//                         ),
//                       ),
//                       _buildDashboardCard(
//                         context,
//                         icon: Icons.comment_rounded,
//                         label: 'Complaint',
//                         description: 'File a new complaint',
//                         gradient: const LinearGradient(
//                           colors: [Color(0xFFE67E22), Color(0xFFF39C12)],
//                         ),
//                         onTap: () => Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => usr_comp()),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 30),

//                   // Recent Activity Section
//                   // Container(
//                   //   padding: const EdgeInsets.all(20),
//                   //   decoration: BoxDecoration(
//                   //     color: Colors.white,
//                   //     borderRadius: BorderRadius.circular(20),
//                   //     boxShadow: [
//                   //       BoxShadow(
//                   //         color: Colors.black.withOpacity(0.1),
//                   //         blurRadius: 10,
//                   //         offset: const Offset(0, 5),
//                   //       ),
//                   //     ],
//                   //   ),
//                   //   child: Column(
//                   //     crossAxisAlignment: CrossAxisAlignment.start,
//                   //     children: [
//                   //       Row(
//                   //         children: const [
//                   //           Icon(
//                   //             Icons.access_time,
//                   //             color: Color(0xFF4A3B94),
//                   //             size: 20,
//                   //           ),
//                   //           SizedBox(width: 10),
//                   //           Text(
//                   //             'Recent Activity',
//                   //             style: TextStyle(
//                   //               fontSize: 18,
//                   //               fontWeight: FontWeight.bold,
//                   //               color: Color(0xFF1A1A3D),
//                   //             ),
//                   //           ),
//                   //         ],
//                   //       ),
//                   //       const SizedBox(height: 20),
//                   //       _buildActivityTile(
//                   //         icon: Icons.assignment,
//                   //         title: 'Case Status Checked',
//                   //         time: '2 hours ago',
//                   //       ),
//                   //       const Divider(height: 25),
//                   //       _buildActivityTile(
//                   //         icon: Icons.chat,
//                   //         title: 'Chat with Advocate',
//                   //         time: 'Yesterday',
//                   //       ),
//                   //       const Divider(height: 25),
//                   //       _buildActivityTile(
//                   //         icon: Icons.person_add,
//                   //         title: 'New Advocate Consultation',
//                   //         time: '2 days ago',
//                   //       ),
//                   //     ],
//                   //   ),
//                   // ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildDashboardCard(
//     BuildContext context, {
//     required IconData icon,
//     required String label,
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
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.2),
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Icon(icon, color: Colors.white, size: 30),
//                   ),
//                   const SizedBox(height: 15),
//                   Text(
//                     label,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   Text(
//                     description,
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.9),
//                       fontSize: 12,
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

//   Widget _buildActivityTile({
//     required IconData icon,
//     required String title,
//     required String time,
//   }) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(10),
//           decoration: BoxDecoration(
//             color: const Color(0xFF4A3B94).withOpacity(0.1),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Icon(icon, color: const Color(0xFF4A3B94), size: 20),
//         ),
//         const SizedBox(width: 15),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w600,
//                   color: Color(0xFF1A1A3D),
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 time,
//                 style: const TextStyle(fontSize: 12, color: Colors.grey),
//               ),
//             ],
//           ),
//         ),
//         Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey[400]),
//       ],
//     );
//   }
// }

import 'package:advocatebooking/user/notification_page.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:advocatebooking/user/case_status.dart';
import 'package:advocatebooking/user/chat.dart';
import 'package:advocatebooking/user/complaint.dart';
import 'package:advocatebooking/user/history.dart';
import 'package:advocatebooking/user/login.dart';
import 'package:advocatebooking/user/profile.dart';
import 'package:advocatebooking/user/view_adv.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class Home_page extends StatefulWidget {
  const Home_page({super.key});

  @override
  State<Home_page> createState() => _Home_pageState();
}

class _Home_pageState extends State<Home_page> {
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
    setupFCM();
  }

  Future<void> setupFCM() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Request permissions (important for iOS)
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      try {
        String? token = await messaging.getToken();
        if (token != null) {
          print("FCM Token: $token");
          sendTokenToBackend(token);
        }
      } catch (e) {
        print("Error getting FCM Token: $e");
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("FCM Error: Check your internet and Play Services"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }

    // Listen for foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (message.notification != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${message.notification!.title}: ${message.notification!.body}',
            ),
            backgroundColor: primaryBlue,
          ),
        );
      }
    });

    // Handle background notification clicks
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const NotificationPage()),
      );
    });
  }

  Future<void> sendTokenToBackend(String token) async {
    try {
      await Dio().post(
        '$baseurl/update_fcm_token/$loginid/',
        data: {'fcm_token': token},
      );
    } catch (e) {
      print("Error syncing FCM token: $e");
    }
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
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE5E5),
                    borderRadius: BorderRadius.circular(12),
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
                  style: TextStyle(fontSize: 14, color: labelColor),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: const BorderSide(color: borderColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            color: labelColor,
                            fontSize: 14,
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
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Logout',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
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
    return Scaffold(
      backgroundColor: sectionBg,
      appBar: AppBar(
        backgroundColor: primaryBlue,
        elevation: 0,
        title: const Text(
          'Law Mate',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationPage(),
                ),
              );
            },
            icon: const Icon(
              Icons.notifications,
              color: Colors.white,
              size: 22,
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChatPage()),
              );
            },
            icon: const Icon(Icons.auto_awesome, color: Colors.white, size: 22),
            tooltip: 'Chat with Gemini',
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfilePage()),
                );
              },
              child: const CircleAvatar(
                radius: 16,
                backgroundColor: Colors.white24,
                child: Icon(Icons.person, color: Colors.white, size: 18),
              ),
            ),
          ),
        ],
      ),
      drawer: _buildDrawer(context),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── WELCOME BANNER ──
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome, User',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Find and book experienced advocates easily.',
                    style: TextStyle(fontSize: 14, color: labelColor),
                  ),
                  const SizedBox(height: 20),

                  // ── SEARCH ADVOCATE BUTTON ──
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => view_adv()),
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: accentBlue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, color: Colors.white, size: 24),
                          SizedBox(width: 14),
                          Text(
                            'Search Advocate',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // ── MENU ITEMS ──
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  _buildMenuItem(
                    context,
                    icon: Icons.calendar_today_outlined,
                    iconColor: accentBlue,
                    label: 'My Bookings',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CaseHistoryPage(),
                      ),
                    ),
                  ),
                  _buildDivider(),
                  _buildMenuItem(
                    context,
                    icon: Icons.description_outlined,
                    iconColor: accentBlue,
                    label: 'Case Status',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const case_status(),
                      ),
                    ),
                  ),
                  _buildDivider(),
                  // _buildMenuItem(
                  //   context,
                  //   icon: Icons.credit_card_outlined,
                  //   iconColor: accentBlue,
                  //   label: 'Payments',
                  //   onTap: () => Navigator.push(
                  //     context,
                  //     MaterialPageRoute(builder: (context) => usr_comp()),
                  //   ),
                  // ),
                  _buildDivider(),
                  _buildMenuItem(
                    context,
                    icon: Icons.warning,
                    iconColor: accentBlue,
                    label: 'complaint',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const usr_comp()),
                    ),
                  ),
                  _buildDivider(),
                  _buildMenuItem(
                    context,
                    icon: Icons.person_outline,
                    iconColor: accentBlue,
                    label: 'My Profile',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ProfilePage()),
                    ),
                  ),
                  _buildDivider(),
                  _buildMenuItem(
                    context,
                    icon: Icons.logout_outlined,
                    iconColor: labelColor,
                    label: 'Logout',
                    onTap: () => logout(context),
                    showChevron: false,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ── MENU ITEM ─────────────────────────────────────────────────────────────
  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String label,
    required VoidCallback onTap,
    bool showChevron = true,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: iconColor == Colors.amber
                    ? Colors.amber.withOpacity(0.1)
                    : lightBlue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A202C),
                ),
              ),
            ),
            if (showChevron)
              const Icon(Icons.chevron_right, color: labelColor, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, indent: 72, color: borderColor);
  }

  // ── DRAWER ────────────────────────────────────────────────────────────────
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 24),
            color: primaryBlue,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.person, color: Colors.white, size: 36),
                ),
                const SizedBox(height: 12),
                const Text(
                  'User Dashboard',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Law Mate',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _buildDrawerItem(
                  icon: Icons.groups_outlined,
                  label: 'Find Advocates',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const view_adv()),
                    );
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.history_edu_outlined,
                  label: 'Case History',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CaseHistoryPage()),
                    );
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.auto_mode_rounded,
                  label: 'Case Status',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const case_status()),
                    );
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.comment_outlined,
                  label: 'Complaint',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const usr_comp()),
                    );
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.chat_bubble_outline,
                  label: 'AI Chat',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ChatPage()),
                    );
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.person_outline,
                  label: 'My Profile',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ProfilePage()),
                    );
                  },
                ),
                const Divider(color: borderColor),
                _buildDrawerItem(
                  icon: Icons.logout,
                  label: 'Logout',
                  iconColor: Colors.red,
                  onTap: () {
                    Navigator.pop(context);
                    logout(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color iconColor = accentBlue,
  }) {
    return ListTile(
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: iconColor == Colors.red
              ? Colors.red.withOpacity(0.1)
              : lightBlue,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: iconColor, size: 18),
      ),
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1A202C),
        ),
      ),
      trailing: const Icon(Icons.chevron_right, color: labelColor, size: 18),
      onTap: onTap,
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
    );
  }
}
