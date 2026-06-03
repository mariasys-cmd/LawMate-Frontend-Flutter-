// import 'package:advocatebooking/user/payement%20history.dart';
// import 'package:advocatebooking/user/payement.dart';
// import 'package:advocatebooking/user/registration.dart';
// import 'package:advocatebooking/user/view_adv.dart';
// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:advocatebooking/user/login.dart';
// import 'package:intl/intl.dart';

// class CaseHistoryPage extends StatefulWidget {
//   const CaseHistoryPage({super.key});

//   @override
//   State<CaseHistoryPage> createState() => _CaseHistoryPageState();
// }

// class _CaseHistoryPageState extends State<CaseHistoryPage>
//     with SingleTickerProviderStateMixin {
//   Dio dio = Dio();
//   List<dynamic> caseHistory = [];
//   List<dynamic> filteredCases = [];
//   bool isLoading = true;
//   bool hasError = false;
//   String _selectedFilter = 'All';
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;

//   final List<String> _filterOptions = [
//     'All',
//     'Pending',
//     'Accepted',
//     'Rejected',
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );
//     fetchCaseHistory();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   Future<void> fetchCaseHistory() async {
//     try {
//       final response = await dio.get('$baseurl/RequestHistory/$loginid');
//       print(response.data);
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         print(response.data);
//         setState(() {
//           caseHistory = response.data;
//           _applyFilter();
//           isLoading = false;
//           hasError = false;
//         });
//         _animationController.forward();
//       } else {
//         setState(() {
//           hasError = true;
//           isLoading = false;
//         });
//       }
//     } catch (e) {
//       print('Error fetching case history: $e');
//       setState(() {
//         hasError = true;
//         isLoading = false;
//       });
//     }
//   }

//   void _applyFilter() {
//     if (_selectedFilter == 'All') {
//       filteredCases = caseHistory;
//     } else {
//       filteredCases = caseHistory.where((caseItem) {
//         final status = (caseItem['Status'] ?? 'Requested').toLowerCase();
//         return status == _selectedFilter.toLowerCase();
//       }).toList();
//     }
//   }

//   void _updateFilter(String filter) {
//     setState(() {
//       _selectedFilter = filter;
//       _applyFilter();
//     });
//   }

//   Color getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'accepted':
//         return const Color(0xFF2E7D32);
//       case 'rejected':
//         return const Color(0xFFC62828);
//       case 'pending':
//       case 'requested':
//         return const Color(0xFFED6C02);
//       default:
//         return Colors.grey;
//     }
//   }

//   IconData getStatusIcon(String status) {
//     switch (status.toLowerCase()) {
//       case 'accepted':
//         return Icons.check_circle;
//       case 'rejected':
//         return Icons.cancel;
//       case 'pending':
//       case 'requested':
//         return Icons.pending;
//       default:
//         return Icons.help;
//     }
//   }

//   String _formatDate(String? dateString) {
//     if (dateString == null) return 'Date not available';
//     try {
//       final date = DateTime.parse(dateString);
//       return DateFormat('MMM dd, yyyy').format(date);
//     } catch (e) {
//       return 'Invalid date';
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
//                 Icons.history_edu,
//                 color: Colors.white,
//                 size: 24,
//               ),
//             ),
//             const SizedBox(width: 12),
//             const Text(
//               'Case History',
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
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => PaymentHistoryPage()),
//                 );
//               },
//               icon: const Icon(Icons.history, color: Colors.white),
//               tooltip: 'payement',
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
//             ? Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.all(20),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.1),
//                         shape: BoxShape.circle,
//                       ),
//                       child: const Icon(
//                         Icons.error_outline,
//                         size: 60,
//                         color: Colors.white,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     const Text(
//                       'Failed to load case history',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       'Tap refresh to try again',
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.7),
//                         fontSize: 14,
//                       ),
//                     ),
//                     const SizedBox(height: 24),
//                     ElevatedButton.icon(
//                       onPressed: fetchCaseHistory,
//                       icon: const Icon(Icons.refresh),
//                       label: const Text('Retry'),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF4A3B94),
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 24,
//                           vertical: 12,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               )
//             : caseHistory.isEmpty
//             ? Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.all(20),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.1),
//                         shape: BoxShape.circle,
//                       ),
//                       child: const Icon(
//                         Icons.history_toggle_off,
//                         size: 60,
//                         color: Colors.white,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     const Text(
//                       'No case requests found',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       'Your case history will appear here',
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.7),
//                         fontSize: 16,
//                       ),
//                     ),
//                     const SizedBox(height: 24),
//                     ElevatedButton.icon(
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => const view_adv(),
//                           ),
//                         );
//                       },
//                       icon: const Icon(Icons.gavel),
//                       label: const Text('Find Advocates'),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF4A3B94),
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 24,
//                           vertical: 12,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               )
//             : Column(
//                 children: [
//                   // Stats Summary

//                   // Filter Chips

//                   // Case List
//                   Expanded(
//                     child: RefreshIndicator(
//                       onRefresh: fetchCaseHistory,
//                       color: const Color(0xFF4A3B94),
//                       child: filteredCases.isEmpty
//                           ? Center(
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.filter_alt_off,
//                                     size: 48,
//                                     color: Colors.white.withOpacity(0.5),
//                                   ),
//                                   const SizedBox(height: 16),
//                                   Text(
//                                     'No ${_selectedFilter.toLowerCase()} cases',
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 16,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             )
//                           : ListView.builder(
//                               padding: const EdgeInsets.all(16),
//                               itemCount: filteredCases.length,
//                               itemBuilder: (context, index) {
//                                 final caseItem = filteredCases[index];
//                                 return FadeTransition(
//                                   opacity: _animationController,
//                                   child: SlideTransition(
//                                     position:
//                                         Tween<Offset>(
//                                           begin: const Offset(0, 0.2),
//                                           end: Offset.zero,
//                                         ).animate(
//                                           CurvedAnimation(
//                                             parent: _animationController,
//                                             curve: Interval(
//                                               (index * 0.05).clamp(0.0, 0.8),
//                                               1.0,
//                                             ),
//                                           ),
//                                         ),
//                                     child: _buildCaseCard(context, caseItem),
//                                   ),
//                                 );
//                               },
//                             ),
//                     ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }

//   Widget _buildStatItem(String label, String value, IconData icon) {
//     return Column(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color: Colors.white.withOpacity(0.2),
//             shape: BoxShape.circle,
//           ),
//           child: Icon(icon, color: Colors.white, size: 20),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           value,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         Text(
//           label,
//           style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 12),
//         ),
//       ],
//     );
//   }

//   Widget _buildCaseCard(BuildContext context, dynamic caseItem) {
//     final advocateName = caseItem['adv_Name'] ?? 'Unknown Advocate';
//     final caseType = caseItem['case_Casetype'] ?? 'Not specified';
//     final caseDesc = caseItem['case_description'] ?? 'No description provided';
//     final status = caseItem['Status'] ?? 'Requested';
//     final username = caseItem['user_name'] ?? 'No user name provided';
//     final dateSubmitted = caseItem['submitted_date'] ?? caseItem['created_at'];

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
//           // Header with Advocate Info and Status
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
//                   padding: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: const Color(0xFF4A3B94).withOpacity(0.1),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(
//                     Icons.gavel,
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
//                         advocateName,
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF1A1A3D),
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         'Case ID: #${caseItem['id'] ?? 'N/A'}',
//                         style: TextStyle(fontSize: 12, color: Colors.grey[600]),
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
//                     color: getStatusColor(status).withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(30),
//                     border: Border.all(
//                       color: getStatusColor(status).withOpacity(0.3),
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         getStatusIcon(status),
//                         size: 16,
//                         color: getStatusColor(status),
//                       ),
//                       const SizedBox(width: 6),
//                       Text(
//                         status.toUpperCase(),
//                         style: TextStyle(
//                           color: getStatusColor(status),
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
//                 _buildDetailRow(Icons.category, 'Case Type', caseType),
//                 const SizedBox(height: 12),
//                 _buildDetailRow(
//                   Icons.description,
//                   'Description',
//                   caseDesc,
//                   isDescription: true,
//                 ),
//                 const SizedBox(height: 12),
//                 _buildDetailRow(Icons.person_outline, 'Client', username),
//                 const SizedBox(height: 12),
//                 // _buildDetailRow(
//                 //   Icons.calendar_today,
//                 //   'Submitted',
//                 //   _formatDate(dateSubmitted),
//                 // ),
//               ],
//             ),
//           ),

//           // Action Buttons
//           if (status.toLowerCase() == 'accepted')
//             Container(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               child: Row(
//                 children: [
//                   TextButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => PaymentPage(
//                             adid: caseItem['ADVOCATEID'],
//                             caseid: caseItem['CASEID'],
//                           ),
//                         ),
//                       );
//                     },
//                     child: Text('Pay Now'),
//                     style: TextButton.styleFrom(
//                       backgroundColor: const Color.fromARGB(255, 23, 80, 127),
//                       foregroundColor: Colors.white,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadiusGeometry.circular(10),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(width: 12),
//                 ],
//               ),
//             ),

//           if (status.toLowerCase() == 'rejected')
//             Container(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               width: double.infinity,
//               child: OutlinedButton.icon(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => const view_adv()),
//                   );
//                 },
//                 icon: const Icon(Icons.refresh, size: 18),
//                 label: const Text('Find Another Advocate'),
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: const Color(0xFF4A3B94),
//                   side: const BorderSide(color: Color(0xFF4A3B94)),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   padding: const EdgeInsets.symmetric(vertical: 12),
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDetailRow(
//     IconData icon,
//     String label,
//     String value, {
//     bool isDescription = false,
//   }) {
//     return Row(
//       crossAxisAlignment: isDescription
//           ? CrossAxisAlignment.start
//           : CrossAxisAlignment.center,
//       children: [
//         Container(
//           padding: const EdgeInsets.all(6),
//           decoration: BoxDecoration(
//             color: const Color(0xFF4A3B94).withOpacity(0.1),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: Icon(icon, size: 16, color: const Color(0xFF4A3B94)),
//         ),
//         const SizedBox(width: 12),
//         SizedBox(
//           width: 80,
//           child: Text(
//             label,
//             style: TextStyle(
//               fontSize: 13,
//               color: Colors.grey[600],
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//         Expanded(
//           child: Text(
//             value,
//             style: TextStyle(
//               fontSize: isDescription ? 13 : 14,
//               color: isDescription ? Colors.grey[700] : const Color(0xFF1A1A3D),
//               fontWeight: isDescription ? FontWeight.normal : FontWeight.w500,
//               height: isDescription ? 1.4 : 1,
//             ),
//             overflow: isDescription ? TextOverflow.ellipsis : null,
//             maxLines: isDescription ? 3 : 2,
//           ),
//         ),
//       ],
//     );
//   }
// }



import 'package:advocatebooking/user/payement%20history.dart';
import 'package:advocatebooking/user/payement.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:advocatebooking/user/view_adv.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:advocatebooking/user/login.dart';
import 'package:intl/intl.dart';

class CaseHistoryPage extends StatefulWidget {
  const CaseHistoryPage({super.key});

  @override
  State<CaseHistoryPage> createState() => _CaseHistoryPageState();
}

class _CaseHistoryPageState extends State<CaseHistoryPage>
    with SingleTickerProviderStateMixin {
  Dio dio = Dio();
  List<dynamic> caseHistory = [];
  List<dynamic> filteredCases = [];
  bool isLoading = true;
  bool hasError = false;
  String _selectedFilter = 'All';
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final List<String> _filterOptions = ['All', 'Pending', 'Accepted', 'Rejected'];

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
    fetchCaseHistory();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> fetchCaseHistory() async {
    setState(() { isLoading = true; hasError = false; });
    try {
      final response = await dio.get('$baseurl/RequestHistory/$loginid');
      print(response.data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(() {
          caseHistory = response.data;
          _applyFilter();
          isLoading = false;
        });
        _animationController.forward();
      } else {
        setState(() { hasError = true; isLoading = false; });
      }
    } catch (e) {
      print('Error fetching case history: $e');
      setState(() { hasError = true; isLoading = false; });
    }
  }

  void _applyFilter() {
    if (_selectedFilter == 'All') {
      filteredCases = caseHistory;
    } else {
      filteredCases = caseHistory.where((c) {
        final status = (c['Status'] ?? 'Requested').toLowerCase();
        return status == _selectedFilter.toLowerCase();
      }).toList();
    }
  }

  void _updateFilter(String filter) {
    setState(() { _selectedFilter = filter; _applyFilter(); });
  }

  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':  return const Color(0xFF2E7D32);
      case 'rejected':  return const Color(0xFFC62828);
      case 'pending':
      case 'requested': return const Color(0xFFED6C02);
      default:          return Colors.grey;
    }
  }

  IconData getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':  return Icons.check_circle;
      case 'rejected':  return Icons.cancel;
      case 'pending':
      case 'requested': return Icons.pending;
      default:          return Icons.help;
    }
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return 'Date not available';
    try {
      return DateFormat('MMM dd, yyyy').format(DateTime.parse(dateString));
    } catch (_) {
      return 'Invalid date';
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
          'Case History',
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
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => PaymentHistoryPage()),
            ),
            icon: const Icon(Icons.history, color: Colors.white, size: 22),
            tooltip: 'Payment History',
          ),
        ],
      ),

      // ── BODY ──────────────────────────────────────────────────────────────
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: primaryBlue))
          : hasError
              ? _buildErrorState()
              : caseHistory.isEmpty
                  ? _buildEmptyState()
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
                                  'Case History',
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
                                    '${caseHistory.length} Cases',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // ── FILTER BAR ──
                          Container(
                            color: lightBlue,
                            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: primaryBlue,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    '${filteredCases.length} Showing',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: _filterOptions.map((filter) {
                                        final isSelected =
                                            _selectedFilter == filter;
                                        return Padding(
                                          padding: const EdgeInsets.only(right: 8),
                                          child: GestureDetector(
                                            onTap: () => _updateFilter(filter),
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 12, vertical: 5),
                                              decoration: BoxDecoration(
                                                color: isSelected
                                                    ? primaryBlue
                                                    : Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                border: Border.all(
                                                  color: isSelected
                                                      ? primaryBlue
                                                      : borderColor,
                                                  width: 1.2,
                                                ),
                                              ),
                                              child: Text(
                                                filter,
                                                style: TextStyle(
                                                  color: isSelected
                                                      ? Colors.white
                                                      : labelColor,
                                                  fontSize: 12,
                                                  fontWeight: isSelected
                                                      ? FontWeight.w700
                                                      : FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // ── LIST ──
                          Expanded(
                            child: RefreshIndicator(
                              onRefresh: fetchCaseHistory,
                              color: primaryBlue,
                              child: filteredCases.isEmpty
                                  ? Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const Icon(Icons.filter_alt_off,
                                              size: 64, color: borderColor),
                                          const SizedBox(height: 16),
                                          Text(
                                            'No ${_selectedFilter.toLowerCase()} cases',
                                            style: const TextStyle(
                                                fontSize: 16,
                                                color: labelColor),
                                          ),
                                        ],
                                      ),
                                    )
                                  : ListView.builder(
                                      padding: const EdgeInsets.fromLTRB(
                                          16, 12, 16, 24),
                                      itemCount: filteredCases.length,
                                      itemBuilder: (context, index) {
                                        return SlideTransition(
                                          position: Tween<Offset>(
                                            begin: const Offset(0, 0.15),
                                            end: Offset.zero,
                                          ).animate(CurvedAnimation(
                                            parent: _animationController,
                                            curve: Interval(
                                                (index * 0.05).clamp(0.0, 0.8),
                                                1.0),
                                          )),
                                          child: _buildCaseCard(
                                              context, filteredCases[index]),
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

  // ── ERROR STATE ────────────────────────────────────────────────────────────
  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: borderColor),
          const SizedBox(height: 16),
          const Text('Failed to load case history',
              style: TextStyle(
                  fontSize: 17, fontWeight: FontWeight.w600, color: labelColor)),
          const SizedBox(height: 6),
          const Text('Tap retry to try again',
              style: TextStyle(fontSize: 13, color: Colors.grey)),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: fetchCaseHistory,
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
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.history_toggle_off, size: 64, color: borderColor),
          const SizedBox(height: 16),
          const Text('No case requests found',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: labelColor)),
          const SizedBox(height: 6),
          const Text('Your case history will appear here',
              style: TextStyle(fontSize: 13, color: Colors.grey)),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const view_adv())),
            icon: const Icon(Icons.gavel, size: 16),
            label: const Text('Find Advocates'),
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

  // ── CASE CARD ──────────────────────────────────────────────────────────────
  Widget _buildCaseCard(BuildContext context, dynamic caseItem) {
    final advocateName = caseItem['adv_Name']        ?? 'Unknown Advocate';
    final caseType     = caseItem['case_Casetype']   ?? 'Not specified';
    final caseDesc     = caseItem['case_description'] ?? 'No description provided';
    final status       = caseItem['Status']          ?? 'Requested';
    final username     = caseItem['user_name']       ?? 'N/A';
    final statusColor  = getStatusColor(status);
    final statusIcon   = getStatusIcon(status);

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
                  child: const Icon(Icons.gavel, color: accentBlue, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        advocateName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A202C),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Case #${caseItem['id'] ?? 'N/A'}',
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
                    border:
                        Border.all(color: statusColor.withOpacity(0.3)),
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

            // ── DETAILS ──
            _buildDetailRow(Icons.category_outlined, 'Case Type', caseType),
            const SizedBox(height: 8),
            _buildDetailRow(Icons.description_outlined, 'Description',
                caseDesc, isDescription: true),
            const SizedBox(height: 8),
            _buildDetailRow(Icons.person_outline, 'Client', username),

            // ── PAY NOW button (accepted) ──
            if (status.toLowerCase() == 'accepted') ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 42,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PaymentPage(
                        adid:   caseItem['ADVOCATEID'],
                        caseid: caseItem['CASEID'],
                      ),
                    ),
                  ),
                  icon: const Icon(Icons.payment, size: 16),
                  label: const Text('Pay Now'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    elevation: 0,
                    textStyle: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],

            // ── FIND ANOTHER button (rejected) ──
            if (status.toLowerCase() == 'rejected') ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 42,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const view_adv())),
                  icon: const Icon(Icons.refresh, size: 16),
                  label: const Text('Find Another Advocate'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: accentBlue,
                    side:
                        const BorderSide(color: accentBlue, width: 1.2),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    textStyle: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600),
                  ),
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
    bool isDescription = false,
  }) {
    return Row(
      crossAxisAlignment:
          isDescription ? CrossAxisAlignment.start : CrossAxisAlignment.center,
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
          width: 80,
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
              fontSize: isDescription ? 12 : 13,
              color: const Color(0xFF1A202C),
              fontWeight:
                  isDescription ? FontWeight.normal : FontWeight.w500,
              height: isDescription ? 1.4 : 1,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: isDescription ? 3 : 2,
          ),
        ),
      ],
    );
  }
}