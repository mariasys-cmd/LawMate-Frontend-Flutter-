// // import 'package:advocatebooking/user/login.dart';
// // import 'package:advocatebooking/user/registration.dart';
// // import 'package:dio/dio.dart';
// // import 'package:flutter/material.dart';

// // class case_status extends StatefulWidget {
// //   const case_status({super.key});

// //   @override
// //   State<case_status> createState() => _case_statusState();
// // }

// // Dio dio = Dio();
// // List<dynamic> casestatus = [];

// // class _case_statusState extends State<case_status> {
// //   Future<void> get_status(context) async {
// //     try {
// //       final response = await dio.get(
// //         '$baseurl/CaseStatus/$loginid',
// //       );
// //       if (response.statusCode == 200 || response.statusCode == 201) {
// //         print(response.data);
// //         setState(() {
// //           casestatus = response.data;
// //         });
// //       } else {
// //         ScaffoldMessenger.of(context)
// //             .showSnackBar(SnackBar(content: Text('Fetching failed')));
// //       }
// //     } catch (e) {
// //       print(e);
// //     }
// //   }

// //   @override
// //   void initState() {
// //     super.initState();
// //     get_status(context);
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("My Case Status"),
// //         backgroundColor: Colors.black87,
// //       ),
// //       body: Container(
// //         decoration: BoxDecoration(
// //           image: DecorationImage(
// //             image: NetworkImage(
// //               'https://img.freepik.com/free-photo/photorealistic-lawyer-environment_23-2151152218.jpg',
// //             ),
// //             fit: BoxFit.cover,
// //           ),
// //         ),
// //         child: casestatus.isEmpty
// //             ? Center(
// //                 child: Text(
// //                   "No cases found.",
// //                   style: TextStyle(fontSize: 18, color: Colors.white),
// //                 ),
// //               )
// //             : ListView.builder(
// //                 itemCount: casestatus.length,
// //                 itemBuilder: (context, index) {
// //                   final cs = casestatus[index];

// //                   return Padding(
// //                     padding: const EdgeInsets.symmetric(
// //                         horizontal: 12.0, vertical: 8.0),
// //                     child: Card(
// //                       elevation: 6,
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(12),
// //                       ),
// //                       child: Container(
// //                         padding: const EdgeInsets.all(16.0),
// //                         decoration: BoxDecoration(
// //                           color: Colors.white.withOpacity(0.95),
// //                           borderRadius: BorderRadius.circular(12),
// //                         ),
// //                         child: Column(
// //                           crossAxisAlignment: CrossAxisAlignment.start,
// //                           children: [
// //                             Row(
// //                               children: [
// //                                 Icon(Icons.gavel, color: Colors.black87),
// //                                 SizedBox(width: 8),
// //                                 Text(
// //                                   cs['case_Casetype'] ?? 'Unknown Case Type',
// //                                   style: TextStyle(
// //                                     fontSize: 18,
// //                                     fontWeight: FontWeight.bold,
// //                                   ),
// //                                 ),
// //                               ],
// //                             ),
// //                             Divider(color: Colors.grey[400]),
// //                             SizedBox(height: 6),
// //                             Text(
// //                               'Case Description:',
// //                               style: TextStyle(
// //                                 fontWeight: FontWeight.bold,
// //                                 color: Colors.black87,
// //                               ),
// //                             ),
// //                             Text(
// //                               cs['case_description'] ?? '',
// //                               style: TextStyle(fontSize: 15),
// //                             ),
// //                             SizedBox(height: 10),
// //                             Text(
// //                               'Status:',
// //                               style: TextStyle(
// //                                 fontWeight: FontWeight.bold,
// //                                 color: Colors.black87,
// //                               ),
// //                             ),
// //                             Text(
// //                               cs['Description'] ?? '',
// //                               style: TextStyle(
// //                                 fontSize: 15,
// //                                 color: Colors.deepPurple,
// //                               ),
// //                             ),
// //                             SizedBox(height: 10),
// //                             Text(
// //                               'Next Hearing Date:',
// //                               style: TextStyle(
// //                                 fontWeight: FontWeight.bold,
// //                                 color: Colors.black87,
// //                               ),
// //                             ),
// //                             Text(
// //                               cs['Date'] ?? 'Not Available',
// //                               style: TextStyle(fontSize: 15),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     ),
// //                   );
// //                 },
// //               ),
// //       ),
// //     );
// //   }
// // }
// import 'package:advocatebooking/user/login.dart';
// import 'package:advocatebooking/user/registration.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';

// class case_status extends StatefulWidget {
//   const case_status({super.key});

//   @override
//   State<case_status> createState() => _case_statusState();
// }

// Dio dio = Dio();
// List<dynamic> casestatus = [];

// class _case_statusState extends State<case_status>
//     with SingleTickerProviderStateMixin {
//   bool isLoading = true;
//   bool hasError = false;
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );
//     get_status(context);
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   Future<void> get_status(context) async {
//     setState(() {
//       isLoading = true;
//       hasError = false;
//     });

//     try {
//       final response = await dio.get('$baseurl/CaseStatus/$loginid');
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         print(response.data);
//         setState(() {
//           casestatus = response.data;
//           isLoading = false;
//           hasError = false;
//         });
//         _animationController.forward();
//       } else {
//         setState(() {
//           isLoading = false;
//           hasError = true;
//         });
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Failed to fetch case status'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     } catch (e) {
//       print(e);
//       setState(() {
//         isLoading = false;
//         hasError = true;
//       });
//     }
//   }

//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'pending':
//         return const Color(0xFFED6C02);
//       case 'approved':
//       case 'accepted':
//         return const Color(0xFF2E7D32);
//       case 'rejected':
//         return const Color(0xFFC62828);
//       case 'completed':
//         return const Color(0xFF1565C0);
//       default:
//         return const Color(0xFF4A3B94);
//     }
//   }

//   IconData _getStatusIcon(String status) {
//     switch (status.toLowerCase()) {
//       case 'pending':
//         return Icons.pending;
//       case 'approved':
//       case 'accepted':
//         return Icons.check_circle;
//       case 'rejected':
//         return Icons.cancel;
//       case 'completed':
//         return Icons.done_all;
//       default:
//         return Icons.info;
//     }
//   }

//   String _formatDate(String? dateString) {
//     if (dateString == null ||
//         dateString.isEmpty ||
//         dateString == 'Not Available') {
//       return 'Not scheduled';
//     }
//     try {
//       final date = DateTime.parse(dateString);
//       return DateFormat('EEEE, MMMM dd, yyyy').format(date);
//     } catch (e) {
//       return dateString;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F7FA),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF1A1A3D),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: const Icon(
//                 Icons.auto_mode_rounded,
//                 color: Colors.white,
//                 size: 24,
//               ),
//             ),
//             const SizedBox(width: 12),
//             const Text(
//               'Case Status',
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
//               onPressed: () => get_status(context),
//               icon: const Icon(Icons.refresh, color: Colors.white),
//               tooltip: 'Refresh',
//             ),
//           ),
//         ],
//       ),
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [Color(0xFF1A1A3D), Color(0xFF2A2A5A)],
//           ),
//         ),
//         child: isLoading
//             ? const Center(
//                 child: CircularProgressIndicator(color: Colors.white),
//               )
//             : hasError
//             ? _buildErrorWidget()
//             : casestatus.isEmpty
//             ? _buildEmptyWidget()
//             : Column(
//                 children: [
//                   // Case Summary Stats

//                   // Cases List
//                   Expanded(
//                     child: RefreshIndicator(
//                       onRefresh: () => get_status(context),
//                       color: const Color(0xFF4A3B94),
//                       child: ListView.builder(
//                         padding: const EdgeInsets.all(16),
//                         itemCount: casestatus.length,
//                         itemBuilder: (context, index) {
//                           final cs = casestatus[index];
//                           return FadeTransition(
//                             opacity: _animationController,
//                             child: SlideTransition(
//                               position:
//                                   Tween<Offset>(
//                                     begin: const Offset(0, 0.2),
//                                     end: Offset.zero,
//                                   ).animate(
//                                     CurvedAnimation(
//                                       parent: _animationController,
//                                       curve: Interval(
//                                         (index * 0.05).clamp(0.0, 0.8),
//                                         1.0,
//                                       ),
//                                     ),
//                                   ),
//                               child: _buildCaseCard(context, cs, index),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }

//   Widget _buildStatsSummary() {
//     final totalCases = casestatus.length;
//     final pendingCases = casestatus
//         .where(
//           (c) => (c['Description'] ?? '').toLowerCase().contains('pending'),
//         )
//         .length;
//     final completedCases = casestatus
//         .where(
//           (c) =>
//               (c['Description'] ?? '').toLowerCase().contains('completed') ||
//               (c['Description'] ?? '').toLowerCase().contains('accepted'),
//         )
//         .length;

//     return Container(
//       margin: const EdgeInsets.all(16),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFF4A3B94), Color(0xFF6B4E9E)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 10,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           _buildStatColumn('Total', totalCases.toString(), Icons.assignment),
//           _buildStatColumn('Pending', pendingCases.toString(), Icons.pending),
//           _buildStatColumn(
//             'Completed',
//             completedCases.toString(),
//             Icons.done_all,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatColumn(String label, String value, IconData icon) {
//     return Column(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(10),
//           decoration: BoxDecoration(
//             color: Colors.white.withOpacity(0.2),
//             shape: BoxShape.circle,
//           ),
//           child: Icon(icon, color: Colors.white, size: 24),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           value,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 22,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         Text(
//           label,
//           style: TextStyle(
//             color: Colors.white.withOpacity(0.9),
//             fontSize: 13,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildCaseCard(BuildContext context, dynamic cs, int index) {
//     final caseType = cs['case_Casetype'] ?? 'Unknown Case Type';
//     final caseDescription = cs['case_description'] ?? 'No description provided';
//     final status = cs['Description'] ?? 'Pending Review';
//     final nextHearingDate = _formatDate(cs['Date']);
//     final statusColor = _getStatusColor(status);
//     final statusIcon = _getStatusIcon(status);

//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           // Case Header with Status
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: const Color(0xFFF8F9FA),
//               borderRadius: const BorderRadius.vertical(
//                 top: Radius.circular(20),
//               ),
//               border: Border(
//                 bottom: BorderSide(color: Colors.grey.withOpacity(0.2)),
//               ),
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: const Color(0xFF4A3B94).withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Icon(
//                     Icons.assignment,
//                     color: Color(0xFF4A3B94),
//                     size: 24,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Case #${index + 1}',
//                         style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         caseType,
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF1A1A3D),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 8,
//                   ),
//                   decoration: BoxDecoration(
//                     color: statusColor.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(30),
//                     border: Border.all(color: statusColor.withOpacity(0.3)),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(statusIcon, size: 16, color: statusColor),
//                       const SizedBox(width: 6),
//                       Text(
//                         status.toUpperCase(),
//                         style: TextStyle(
//                           color: statusColor,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 12,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // Case Details
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 _buildDetailSection(
//                   icon: Icons.description,
//                   title: 'Case Description',
//                   content: caseDescription,
//                   isMultiline: true,
//                 ),
//                 const SizedBox(height: 16),

//                 // Hearing Date Card
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: const Color(0xFF4A3B94).withOpacity(0.05),
//                     borderRadius: BorderRadius.circular(16),
//                     border: Border.all(
//                       color: const Color(0xFF4A3B94).withOpacity(0.2),
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(10),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFF4A3B94).withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: const Icon(
//                           Icons.calendar_today,
//                           color: Color(0xFF4A3B94),
//                           size: 20,
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             const Text(
//                               'Next Hearing Date',
//                               style: TextStyle(
//                                 fontSize: 13,
//                                 color: Colors.grey,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                             const SizedBox(height: 4),
//                             Text(
//                               nextHearingDate,
//                               style: const TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w600,
//                                 color: Color(0xFF1A1A3D),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 // Timeline/Progress Indicator for Pending Cases
//                 if (status.toLowerCase().contains('pending'))
//                   Padding(
//                     padding: const EdgeInsets.only(top: 16),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Text(
//                           'Case Progress',
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                             color: Color(0xFF1A1A3D),
//                           ),
//                         ),
//                         const SizedBox(height: 12),
//                         LinearProgressIndicator(
//                           value: 0.3,
//                           backgroundColor: Colors.grey[200],
//                           valueColor: const AlwaysStoppedAnimation<Color>(
//                             Color(0xFF4A3B94),
//                           ),
//                           minHeight: 6,
//                           borderRadius: BorderRadius.circular(3),
//                         ),
//                         const SizedBox(height: 8),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               'Under Review',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Colors.grey[600],
//                               ),
//                             ),
//                             Text(
//                               'Estimated: 2-3 days',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Colors.grey[600],
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//               ],
//             ),
//           ),

//           // Action Buttons
         
//         ],
//       ),
//     );
//   }

//   Widget _buildDetailSection({
//     required IconData icon,
//     required String title,
//     required String content,
//     bool isMultiline = false,
//   }) {
//     return Row(
//       crossAxisAlignment: isMultiline
//           ? CrossAxisAlignment.start
//           : CrossAxisAlignment.center,
//       children: [
//         Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color: const Color(0xFF4A3B94).withOpacity(0.1),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: Icon(icon, size: 18, color: const Color(0xFF4A3B94)),
//         ),
//         const SizedBox(width: 12),
//         SizedBox(
//           width: 90,
//           child: Text(
//             title,
//             style: TextStyle(
//               fontSize: 13,
//               color: Colors.grey[600],
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//         Expanded(
//           child: Text(
//             content,
//             style: const TextStyle(
//               fontSize: 14,
//               color: Color(0xFF1A1A3D),
//               height: 1.4,
//             ),
//             overflow: isMultiline ? TextOverflow.ellipsis : null,
//             maxLines: isMultiline ? 3 : 2,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildErrorWidget() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.1),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(
//               Icons.error_outline,
//               size: 60,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 20),
//           const Text(
//             'Failed to load case status',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 18,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             'Pull down to refresh or tap retry',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.7),
//               fontSize: 14,
//             ),
//           ),
//           const SizedBox(height: 24),
//           ElevatedButton.icon(
//             onPressed: () => get_status(context),
//             icon: const Icon(Icons.refresh),
//             label: const Text('Retry'),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF4A3B94),
//               foregroundColor: Colors.white,
//               padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildEmptyWidget() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.1),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(
//               Icons.assignment_turned_in,
//               size: 60,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 20),
//           const Text(
//             'No cases found',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             'Your case status will appear here',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.7),
//               fontSize: 16,
//             ),
//           ),
//           const SizedBox(height: 24),
//           ElevatedButton.icon(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             icon: const Icon(Icons.arrow_back),
//             label: const Text('Go Back'),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF4A3B94),
//               foregroundColor: Colors.white,
//               padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }




import 'package:advocatebooking/user/login.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class case_status extends StatefulWidget {
  const case_status({super.key});

  @override
  State<case_status> createState() => _case_statusState();
}

Dio dio = Dio();
List<dynamic> casestatus = [];

class _case_statusState extends State<case_status>
    with SingleTickerProviderStateMixin {
  bool isLoading = true;
  bool hasError = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  // ── Color palette ──────────────────────────────────────────────────────────
  static const Color primaryBlue = Color(0xFF1B3A6B);
  static const Color accentBlue  = Color(0xFF2557A7);
  static const Color lightBlue   = Color(0xFFE8EEF7);
  static const Color sectionBg   = Color(0xFFF4F6FA);
  static const Color borderColor = Color(0xFFD0D9E8);
  static const Color labelColor  = Color(0xFF4A5568);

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
    get_status(context);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> get_status(context) async {
    setState(() { isLoading = true; hasError = false; });
    try {
      final response = await dio.get('$baseurl/CaseStatus/$loginid');
      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.data);
        setState(() {
          casestatus = response.data;
          isLoading = false;
        });
        _animationController.forward();
      } else {
        setState(() { isLoading = false; hasError = true; });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to fetch case status'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      print(e);
      setState(() { isLoading = false; hasError = true; });
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':   return const Color(0xFFED6C02);
      case 'approved':
      case 'accepted':  return const Color(0xFF2E7D32);
      case 'rejected':  return const Color(0xFFC62828);
      case 'completed': return accentBlue;
      default:          return primaryBlue;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'pending':   return Icons.pending;
      case 'approved':
      case 'accepted':  return Icons.check_circle;
      case 'rejected':  return Icons.cancel;
      case 'completed': return Icons.done_all;
      default:          return Icons.info;
    }
  }

  String _formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty || dateString == 'Not Available') {
      return 'Not scheduled';
    }
    try {
      return DateFormat('EEEE, MMMM dd, yyyy').format(DateTime.parse(dateString));
    } catch (e) {
      return dateString;
    }
  }

  // ── BUILD ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: sectionBg,
      appBar: AppBar(
        backgroundColor: primaryBlue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Case Status',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => get_status(context),
            icon: const Icon(Icons.refresh, color: Colors.white, size: 22),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: primaryBlue))
          : hasError
              ? _buildErrorWidget()
              : casestatus.isEmpty
                  ? _buildEmptyWidget()
                  : FadeTransition(
                      opacity: _fadeAnimation,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ── PAGE TITLE ──
                          Container(
                            color: Colors.white,
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Case Status',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w800,
                                    color: primaryBlue,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: primaryBlue,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    '${casestatus.length} Cases',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // ── STATS BAR ──
                          Container(
                            color: lightBlue,
                            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                            child: Row(
                              children: [
                                _statChip(Icons.assignment_outlined,
                                    '${casestatus.length}', 'Total'),
                                const SizedBox(width: 10),
                                _statChip(
                                    Icons.pending_outlined,
                                    '${casestatus.where((c) => (c['Description'] ?? '').toLowerCase().contains('pending')).length}',
                                    'Pending'),
                                const SizedBox(width: 10),
                                _statChip(
                                    Icons.done_all,
                                    '${casestatus.where((c) { final s = (c['Description'] ?? '').toLowerCase(); return s.contains('completed') || s.contains('accepted'); }).length}',
                                    'Resolved'),
                              ],
                            ),
                          ),

                          // ── LIST ──
                          Expanded(
                            child: RefreshIndicator(
                              onRefresh: () => get_status(context),
                              color: primaryBlue,
                              child: ListView.builder(
                                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                                itemCount: casestatus.length,
                                itemBuilder: (context, index) {
                                  final cs = casestatus[index];
                                  return SlideTransition(
                                    position: Tween<Offset>(
                                      begin: const Offset(0, 0.15),
                                      end: Offset.zero,
                                    ).animate(CurvedAnimation(
                                      parent: _animationController,
                                      curve: Interval(
                                          (index * 0.05).clamp(0.0, 0.8), 1.0),
                                    )),
                                    child: _buildCaseCard(context, cs, index),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
    );
  }

  // ── STAT CHIP ──────────────────────────────────────────────────────────────
  Widget _statChip(IconData icon, String value, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: primaryBlue),
        const SizedBox(width: 4),
        Text(
          '$value $label',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: primaryBlue,
          ),
        ),
      ],
    );
  }

  // ── CASE CARD ──────────────────────────────────────────────────────────────
  Widget _buildCaseCard(BuildContext context, dynamic cs, int index) {
    final caseType        = cs['case_Casetype']    ?? 'Unknown Case Type';
    final caseDescription = cs['case_description'] ?? 'No description provided';
    final status          = cs['Description']      ?? 'Pending Review';
    final nextHearingDate = _formatDate(cs['Date']);
    final statusColor     = _getStatusColor(status);
    final statusIcon      = _getStatusIcon(status);
    final isPending       = status.toLowerCase().contains('pending');

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── HEADER ROW ──
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: lightBlue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.assignment_outlined,
                      color: accentBlue, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        caseType,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A202C),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Case #${index + 1}',
                        style: const TextStyle(
                            fontSize: 12, color: labelColor),
                      ),
                    ],
                  ),
                ),
                // Status badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: statusColor.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(statusIcon, size: 12, color: statusColor),
                      const SizedBox(width: 4),
                      Text(
                        status.toUpperCase(),
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
            const Divider(height: 1, color: borderColor),
            const SizedBox(height: 10),

            // ── CASE DESCRIPTION ──
            _buildDetailRow(
              Icons.description_outlined,
              'Description',
              caseDescription,
              isMultiline: true,
            ),

            const SizedBox(height: 10),

            // ── NEXT HEARING DATE ──
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: lightBlue,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: borderColor),
              ),
              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: borderColor),
                    ),
                    child: const Icon(Icons.calendar_today_outlined,
                        color: accentBlue, size: 16),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Next Hearing Date',
                          style: TextStyle(
                            fontSize: 11,
                            color: labelColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          nextHearingDate,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1A202C),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── PROGRESS BAR (pending) ──
            if (isPending) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF8F0),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: const Color(0xFFED6C02).withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.timelapse,
                            size: 14, color: Color(0xFFED6C02)),
                        SizedBox(width: 6),
                        Text(
                          'Case Progress',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFED6C02),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: 0.3,
                        backgroundColor: Colors.grey[200],
                        valueColor: const AlwaysStoppedAnimation<Color>(
                            Color(0xFFED6C02)),
                        minHeight: 6,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Under Review',
                            style: TextStyle(
                                fontSize: 11, color: Colors.grey[600])),
                        Text('Est. 2–3 days',
                            style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ── DETAIL ROW ─────────────────────────────────────────────────────────────
  Widget _buildDetailRow(
    IconData icon,
    String label,
    String value, {
    bool isMultiline = false,
  }) {
    return Row(
      crossAxisAlignment:
          isMultiline ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: lightBlue,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, size: 15, color: accentBlue),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 86,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: labelColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: isMultiline ? 12 : 13,
              color: const Color(0xFF1A202C),
              fontWeight:
                  isMultiline ? FontWeight.normal : FontWeight.w500,
              height: isMultiline ? 1.4 : 1,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: isMultiline ? 3 : 2,
          ),
        ),
      ],
    );
  }

  // ── ERROR STATE ────────────────────────────────────────────────────────────
  Widget _buildErrorWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: borderColor),
          const SizedBox(height: 16),
          const Text('Failed to load case status',
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: labelColor)),
          const SizedBox(height: 6),
          const Text('Pull down to refresh or tap retry',
              style: TextStyle(fontSize: 13, color: Colors.grey)),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => get_status(context),
            icon: const Icon(Icons.refresh, size: 16),
            label: const Text('Retry'),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }

  // ── EMPTY STATE ────────────────────────────────────────────────────────────
  Widget _buildEmptyWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.assignment_turned_in_outlined,
              size: 64, color: borderColor),
          const SizedBox(height: 16),
          const Text('No cases found',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: labelColor)),
          const SizedBox(height: 6),
          const Text('Your case status will appear here',
              style: TextStyle(fontSize: 13, color: Colors.grey)),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, size: 16),
            label: const Text('Go Back'),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }
}