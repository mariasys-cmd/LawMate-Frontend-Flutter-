// import 'package:advocatebooking/advocate/pdfviwer.dart';
// import 'package:advocatebooking/user/login.dart';
// import 'package:advocatebooking/user/registration.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';

// class ViewCaseResult extends StatefulWidget {
//   const ViewCaseResult({super.key});

//   @override
//   State<ViewCaseResult> createState() => _ViewCaseResultState();
// }

// class _ViewCaseResultState extends State<ViewCaseResult>
//     with SingleTickerProviderStateMixin {
//   List<dynamic> request = [];
//   List<dynamic> filteredRequests = [];
//   Dio dio = Dio();
//   bool isLoading = true;
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   String _selectedFilter = 'All';
//   String _searchQuery = '';

//   final List<String> _filterOptions = ['All', 'Accepted', 'Rejected'];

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
//     getRequests();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   // Fetch all requests
//   Future<void> getRequests() async {
//     try {
//       final response = await dio.get('$baseurl/ViewRequest/$loginid');
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         setState(() {
//           request = response.data;
//           _applyFilter();
//           isLoading = false;
//         });
//         _animationController.forward();
//       } else {
//         setState(() => isLoading = false);
//         showError('Failed to load requests');
//       }
//     } catch (e) {
//       print('Error fetching requests: $e');
//       setState(() => isLoading = false);
//       showError('Error loading requests');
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

//   void _applyFilter() {
//     // Apply status filter
//     if (_selectedFilter == 'All') {
//       filteredRequests = request;
//     } else {
//       filteredRequests = request.where((req) {
//         final status = (req['Status'] ?? 'Requested').toLowerCase();
//         return status == _selectedFilter.toLowerCase();
//       }).toList();
//     }

//     // Apply search query
//     if (_searchQuery.isNotEmpty) {
//       filteredRequests = filteredRequests.where((req) {
//         final userName = (req['user_name'] ?? '').toLowerCase();
//         final caseType = (req['case_Casetype'] ?? '').toLowerCase();
//         final query = _searchQuery.toLowerCase();
//         return userName.contains(query) || caseType.contains(query);
//       }).toList();
//     }
//   }

//   void _updateFilter(String filter) {
//     setState(() {
//       _selectedFilter = filter;
//       _applyFilter();
//     });
//   }

//   void _updateSearch(String query) {
//     setState(() {
//       _searchQuery = query;
//       _applyFilter();
//     });
//   }

//   // Accept API call
//   Future<void> acceptCase(int caseId) async {
//     try {
//       final response = await dio.get('$baseurl/CaseStatusPost/$caseId');

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Case accepted successfully'),
//             backgroundColor: Color(0xFF2E7D32),
//             behavior: SnackBarBehavior.floating,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.all(Radius.circular(10)),
//             ),
//           ),
//         );
//         getRequests(); // Refresh list
//       } else {
//         showError('Failed to accept case');
//       }
//     } catch (e) {
//       print('Error accepting case: $e');
//       showError('Error accepting case');
//     }
//   }

//   // Reject API call
//   Future<void> rejectCase(int caseId) async {
//     try {
//       final response = await dio.post('$baseurl/CaseStatusPost/$caseId');

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Case rejected successfully'),
//             backgroundColor: Color(0xFFC62828),
//             behavior: SnackBarBehavior.floating,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.all(Radius.circular(10)),
//             ),
//           ),
//         );
//         getRequests(); // Refresh list
//       } else {
//         showError('Failed to reject case');
//       }
//     } catch (e) {
//       print('Error rejecting case: $e');
//       showError('Error rejecting case');
//     }
//   }

//   Color getStatusColor(String? status) {
//     switch (status?.toLowerCase()) {
//       case 'accepted':
//         return const Color(0xFF2E7D32);
//       case 'rejected':
//         return const Color(0xFFC62828);
//       case 'requested':
//       case 'pending':
//         return const Color(0xFFED6C02);
//       default:
//         return Colors.grey;
//     }
//   }

//   IconData getStatusIcon(String? status) {
//     switch (status?.toLowerCase()) {
//       case 'accepted':
//         return Icons.check_circle;
//       case 'rejected':
//         return Icons.cancel;
//       case 'requested':
//       case 'pending':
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
//       backgroundColor: const Color(0xFF1A1A3D),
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
//                 Icons.request_page,
//                 color: Colors.white,
//                 size: 24,
//               ),
//             ),
//             const SizedBox(width: 12),
//             const Text(
//               'Case Requests',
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
//               onPressed: getRequests,
//               icon: const Icon(Icons.refresh, color: Colors.white),
//               tooltip: 'Refresh',
//             ),
//           ),
//         ],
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
//         child: isLoading
//             ? const Center(
//                 child: CircularProgressIndicator(color: Colors.white),
//               )
//             : SafeArea(
//                 child: Column(
//                   children: [
//                     // Search Bar
//                     Padding(
//                       padding: const EdgeInsets.all(16),
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(15),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               blurRadius: 10,
//                               offset: const Offset(0, 5),
//                             ),
//                           ],
//                         ),
//                         child: TextField(
//                           onChanged: _updateSearch,
//                           decoration: InputDecoration(
//                             hintText: 'Search by client name or case type...',
//                             hintStyle: TextStyle(color: Colors.grey[400]),
//                             prefixIcon: const Icon(
//                               Icons.search,
//                               color: Color(0xFF4A3B94),
//                             ),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(15),
//                               borderSide: BorderSide.none,
//                             ),
//                             filled: true,
//                             fillColor: Colors.white,
//                             contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 20,
//                               vertical: 16,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),

//                     // Stats & Filters
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16),
//                       child: Row(
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 12,
//                               vertical: 6,
//                             ),
//                             decoration: BoxDecoration(
//                               color: Colors.white.withOpacity(0.2),
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: Text(
//                               '${filteredRequests.length} Requests',
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 12),

//                     // Filter Chips
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16),
//                       child: SingleChildScrollView(
//                         scrollDirection: Axis.horizontal,
//                         child: Row(
//                           children: _filterOptions.map((filter) {
//                             final isSelected = _selectedFilter == filter;
//                             return Padding(
//                               padding: const EdgeInsets.only(right: 8),
//                               child: FilterChip(
//                                 label: Text(filter),
//                                 selected: isSelected,
//                                 onSelected: (_) => _updateFilter(filter),
//                                 backgroundColor: Colors.white.withOpacity(0.1),
//                                 selectedColor: const Color(0xFF4A3B94),
//                                 checkmarkColor: Colors.white,
//                                 labelStyle: TextStyle(
//                                   color: isSelected
//                                       ? Colors.white
//                                       : const Color.fromARGB(255, 13, 13, 13).withOpacity(0.9),
//                                   fontWeight: isSelected
//                                       ? FontWeight.bold
//                                       : FontWeight.normal,
//                                 ),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(20),
//                                   side: BorderSide(
//                                     color: isSelected
//                                         ? Colors.transparent
//                                         : Colors.white.withOpacity(0.3),
//                                   ),
//                                 ),
//                               ),
//                             );
//                           }).toList(),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 16),

//                     // Requests List
//                     Expanded(
//                       child: filteredRequests.isEmpty
//                           ? Center(
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Container(
//                                     padding: const EdgeInsets.all(20),
//                                     decoration: BoxDecoration(
//                                       color: Colors.white.withOpacity(0.1),
//                                       shape: BoxShape.circle,
//                                     ),
//                                     child: Icon(
//                                       _searchQuery.isNotEmpty
//                                           ? Icons.search_off
//                                           : Icons.inbox,
//                                       size: 60,
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 20),
//                                   Text(
//                                     _searchQuery.isNotEmpty
//                                         ? 'No matching requests found'
//                                         : 'No requests found',
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 8),
//                                   Text(
//                                     _searchQuery.isNotEmpty
//                                         ? 'Try adjusting your search'
//                                         : 'You have no case requests yet',
//                                     style: TextStyle(
//                                       color: Colors.white.withOpacity(0.7),
//                                       fontSize: 16,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             )
//                           : ListView.builder(
//                               padding: const EdgeInsets.all(16),
//                               itemCount: filteredRequests.length,
//                               itemBuilder: (context, index) {
//                                 final req = filteredRequests[index];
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
//                                     child: _buildRequestCard(req),
//                                   ),
//                                 );
//                               },
//                             ),
//                     ),
//                   ],
//                 ),
//               ),
//       ),
//     );
//   }

//   Widget _buildRequestCard(dynamic req) {
//     final caseFile = req['case_File'] ?? 'No file';
//     final status = req['Status'] ?? 'Requested';
//     final clientName = req['user_name'] ?? 'Unknown Client';
//     final caseId = req['id'];
//     final statusColor = getStatusColor(status);
//     final statusIcon = getStatusIcon(status);
//     final isPending =
//         status.toLowerCase() == 'requested' ||
//         status.toLowerCase() == 'pending';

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
//           // Header with Client Info and Status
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
//                 // Client Avatar
//                 Container(
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: const Color(0xFF4A3B94),
//                       width: 2,
//                     ),
//                   ),
//                   child: CircleAvatar(
//                     radius: 24,
//                     backgroundColor: const Color(0xFF4A3B94).withOpacity(0.1),
//                     child: Text(
//                       clientName.isNotEmpty ? clientName[0].toUpperCase() : '?',
//                       style: const TextStyle(
//                         color: Color(0xFF4A3B94),
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 // Client Name
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         clientName,
//                         style: const TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF1A1A3D),
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         req['case_Casetype'] ?? 'Case Type Not Specified',
//                         style: TextStyle(fontSize: 13, color: Colors.grey[600]),
//                       ),
//                     ],
//                   ),
//                 ),
//                 // Status Chip
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 6,
//                   ),
//                   decoration: BoxDecoration(
//                     color: statusColor.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(30),
//                     border: Border.all(color: statusColor.withOpacity(0.3)),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(statusIcon, size: 14, color: statusColor),
//                       const SizedBox(width: 6),
//                       Text(
//                         status.toUpperCase(),
//                         style: TextStyle(
//                           color: statusColor,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 11,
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
//                 // Case Description
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.all(6),
//                       decoration: BoxDecoration(
//                         color: const Color(0xFF4A3B94).withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: const Icon(
//                         Icons.description,
//                         size: 16,
//                         color: Color(0xFF4A3B94),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     const Text(
//                       'Description:',
//                       style: TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.w600,
//                         color: Color(0xFF1A1A3D),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: Text(
//                         req['case_description'] ?? 'No description provided',
//                         style: TextStyle(fontSize: 13, color: Colors.grey[700]),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),

//                 // Case File
//                 if (req['case_File'] != null)
//                   Container(
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF4A3B94).withOpacity(0.05),
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(
//                         color: const Color(0xFF4A3B94).withOpacity(0.2),
//                       ),
//                     ),
//                     child: Row(
//                       children: [
//                         const Icon(
//                           Icons.picture_as_pdf,
//                           color: Colors.red,
//                           size: 24,
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 'Case File',
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: Colors.grey,
//                                 ),
//                               ),
//                               const SizedBox(height: 4),
//                               InkWell(
//                                 onTap: () {
//                                   final fullUrl = '$baseurl${req['case_File']}';
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) =>
//                                           PdfViewerPage(fileUrl: fullUrl),
//                                     ),
//                                   );
//                                 },
//                                 child: Text(
//                                   caseFile.split('/').last,
//                                   style: const TextStyle(
//                                     color: Color(0xFF4A3B94),
//                                     decoration: TextDecoration.underline,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//               ],
//             ),
//           ),

//           // Action Buttons (Only for Pending/Requested cases)
//           if (isPending)
//             Container(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: OutlinedButton.icon(
//                       onPressed: () => rejectCase(caseId),
//                       icon: const Icon(Icons.close, size: 18),
//                       label: const Text('Reject'),
//                       style: OutlinedButton.styleFrom(
//                         foregroundColor: Colors.red,
//                         side: const BorderSide(color: Colors.red),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       onPressed: () => acceptCase(caseId),
//                       icon: const Icon(Icons.check, size: 18),
//                       label: const Text('Accept'),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF2E7D32),
//                         foregroundColor: Colors.white,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                         elevation: 0,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//           // View Only Indicator for Processed Cases
//           if (!isPending)
//             Container(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               width: double.infinity,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 12),
//                 decoration: BoxDecoration(
//                   color: Colors.grey.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Center(
//                   child: Text(
//                     'Case already processed',
//                     style: TextStyle(
//                       color: Colors.grey,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }



import 'package:advocatebooking/advocate/pdfviwer.dart';
import 'package:advocatebooking/user/login.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ViewCaseResult extends StatefulWidget {
  const ViewCaseResult({super.key});

  @override
  State<ViewCaseResult> createState() => _ViewCaseResultState();
}

class _ViewCaseResultState extends State<ViewCaseResult>
    with SingleTickerProviderStateMixin {
  List<dynamic> request = [];
  List<dynamic> filteredRequests = [];
  Dio dio = Dio();
  bool isLoading = true;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  String _selectedFilter = 'All';
  String _searchQuery = '';

  final List<String> _filterOptions = ['All', 'Accepted', 'Rejected'];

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
    getRequests();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> getRequests() async {
    try {
      final response = await dio.get('$baseurl/ViewRequest/$loginid');
      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(() {
          request = response.data;
          _applyFilter();
          isLoading = false;
        });
        _animationController.forward();
      } else {
        setState(() => isLoading = false);
        showError('Failed to load requests');
      }
    } catch (e) {
      print('Error fetching requests: $e');
      setState(() => isLoading = false);
      showError('Error loading requests');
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

  void _applyFilter() {
    if (_selectedFilter == 'All') {
      filteredRequests = request;
    } else {
      filteredRequests = request.where((req) {
        final status = (req['Status'] ?? 'Requested').toLowerCase();
        return status == _selectedFilter.toLowerCase();
      }).toList();
    }

    if (_searchQuery.isNotEmpty) {
      filteredRequests = filteredRequests.where((req) {
        final userName = (req['user_name'] ?? '').toLowerCase();
        final caseType = (req['case_Casetype'] ?? '').toLowerCase();
        final query = _searchQuery.toLowerCase();
        return userName.contains(query) || caseType.contains(query);
      }).toList();
    }
  }

  void _updateFilter(String filter) {
    setState(() {
      _selectedFilter = filter;
      _applyFilter();
    });
  }

  void _updateSearch(String query) {
    setState(() {
      _searchQuery = query;
      _applyFilter();
    });
  }

  Future<void> acceptCase(int caseId) async {
    try {
      final response = await dio.get('$baseurl/CaseStatusPost/$caseId');
      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Case accepted successfully'),
            backgroundColor: Color(0xFF2E7D32),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
          ),
        );
        getRequests();
      } else {
        showError('Failed to accept case');
      }
    } catch (e) {
      print('Error accepting case: $e');
      showError('Error accepting case');
    }
  }

  Future<void> rejectCase(int caseId) async {
    try {
      final response = await dio.post('$baseurl/CaseStatusPost/$caseId');
      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Case rejected successfully'),
            backgroundColor: Color(0xFFC62828),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
          ),
        );
        getRequests();
      } else {
        showError('Failed to reject case');
      }
    } catch (e) {
      print('Error rejecting case: $e');
      showError('Error rejecting case');
    }
  }

  Color getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'accepted':
        return const Color(0xFF2E7D32);
      case 'rejected':
        return const Color(0xFFC62828);
      case 'requested':
      case 'pending':
        return const Color(0xFFED6C02);
      default:
        return Colors.grey;
    }
  }

  IconData getStatusIcon(String? status) {
    switch (status?.toLowerCase()) {
      case 'accepted':
        return Icons.check_circle;
      case 'rejected':
        return Icons.cancel;
      case 'requested':
      case 'pending':
        return Icons.pending;
      default:
        return Icons.help;
    }
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return 'Date not available';
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return 'Invalid date';
    }
  }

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
          'View Requests',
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
            onPressed: getRequests,
            icon: const Icon(Icons.refresh, color: Colors.white, size: 22),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: primaryBlue))
          : FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── PAGE TITLE + SEARCH ──
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'View Requests',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: primaryBlue,
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Search bar
                        TextField(
                          onChanged: _updateSearch,
                          style: const TextStyle(fontSize: 14),
                          decoration: InputDecoration(
                            hintText: 'Search by client name or case type...',
                            hintStyle: TextStyle(
                                color: Colors.grey[400], fontSize: 13),
                            prefixIcon: const Icon(Icons.search,
                                color: accentBlue, size: 20),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: borderColor, width: 1.2),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: accentBlue, width: 1.8),
                            ),
                            filled: true,
                            fillColor: sectionBg,
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 12),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ── FILTER CHIPS + COUNT ──
                  Container(
                    color: lightBlue,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Row(
                      children: [
                        // Count badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: primaryBlue,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${filteredRequests.length} Requests',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Filter chips
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: _filterOptions.map((filter) {
                                final isSelected = _selectedFilter == filter;
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: GestureDetector(
                                    onTap: () => _updateFilter(filter),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 14, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? primaryBlue
                                            : Colors.white,
                                        borderRadius: BorderRadius.circular(20),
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
                    child: filteredRequests.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _searchQuery.isNotEmpty
                                      ? Icons.search_off
                                      : Icons.inbox_outlined,
                                  size: 64,
                                  color: borderColor,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  _searchQuery.isNotEmpty
                                      ? 'No matching requests'
                                      : 'No requests found',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: labelColor,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  _searchQuery.isNotEmpty
                                      ? 'Try adjusting your search'
                                      : 'You have no case requests yet',
                                  style: const TextStyle(
                                      fontSize: 13, color: Colors.grey),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                            itemCount: filteredRequests.length,
                            itemBuilder: (context, index) {
                              final req = filteredRequests[index];
                              return SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0, 0.15),
                                  end: Offset.zero,
                                ).animate(CurvedAnimation(
                                  parent: _animationController,
                                  curve: Interval(
                                      (index * 0.05).clamp(0.0, 0.8), 1.0),
                                )),
                                child: _buildRequestCard(req),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildRequestCard(dynamic req) {
    final status = req['Status'] ?? 'Requested';
    final clientName = req['user_name'] ?? 'Unknown Client';
    final caseId = req['id'];
    final statusColor = getStatusColor(status);
    final statusIcon = getStatusIcon(status);
    final isPending = status.toLowerCase() == 'requested' ||
        status.toLowerCase() == 'pending';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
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
      child: Column(
        children: [
          // ── CLIENT HEADER ──
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                CircleAvatar(
                  radius: 26,
                  backgroundColor: lightBlue,
                  child: Text(
                    clientName.isNotEmpty
                        ? clientName[0].toUpperCase()
                        : '?',
                    style: const TextStyle(
                      color: primaryBlue,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Name + case type + date
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        clientName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A202C),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Case:  ${req['case_Casetype'] ?? 'Not Specified'}',
                        style: const TextStyle(
                            fontSize: 13, color: labelColor),
                      ),
                      if (req['created_at'] != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          'Date:  ${_formatDate(req['created_at'])}',
                          style: const TextStyle(
                              fontSize: 13, color: labelColor),
                        ),
                      ],
                    ],
                  ),
                ),
                // Status badge
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: statusColor.withOpacity(0.4)),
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
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── DIVIDER ──
          const Divider(height: 1, color: borderColor),

          // ── DESCRIPTION ──
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Description: ',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A202C),
                  ),
                ),
                Expanded(
                  child: Text(
                    req['case_description'] ?? 'No description provided',
                    style: const TextStyle(fontSize: 13, color: labelColor),
                  ),
                ),
              ],
            ),
          ),

          // ── CASE FILE ──
          if (req['case_File'] != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
              child: GestureDetector(
                onTap: () {
                  final fullUrl = '$baseurl${req['case_File']}';
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PdfViewerPage(fileUrl: fullUrl),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: lightBlue,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: borderColor),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.picture_as_pdf,
                          color: Colors.red, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          req['case_File'].toString().split('/').last,
                          style: const TextStyle(
                            color: accentBlue,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.underline,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const Icon(Icons.open_in_new,
                          color: accentBlue, size: 14),
                    ],
                  ),
                ),
              ),
            ),

          // ── ACTION BUTTONS ──
          if (isPending)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: ElevatedButton(
                        onPressed: () => acceptCase(caseId),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E7D32),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Accept',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: ElevatedButton(
                        onPressed: () => rejectCase(caseId),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFC62828),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Reject',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // ── PROCESSED INDICATOR ──
          if (!isPending)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: sectionBg,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: borderColor),
                ),
                child: const Center(
                  child: Text(
                    'Case already processed',
                    style: TextStyle(
                      color: labelColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}