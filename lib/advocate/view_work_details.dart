// import 'package:advocatebooking/advocate/pdfviwer.dart';
// import 'package:advocatebooking/user/login.dart';
// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:advocatebooking/user/registration.dart';
// import 'package:intl/intl.dart';

// class AdvocateCaseDetailsPage extends StatefulWidget {
//   const AdvocateCaseDetailsPage({super.key});

//   @override
//   State<AdvocateCaseDetailsPage> createState() =>
//       _AdvocateCaseDetailsPageState();
// }

// class _AdvocateCaseDetailsPageState extends State<AdvocateCaseDetailsPage> with SingleTickerProviderStateMixin {
//   List<dynamic> caseDetails = [];
//   List<dynamic> acceptedCases = [];
//   bool isLoading = true;
//   Dio dio = Dio();
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   String _searchQuery = '';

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
//     getCaseDetails();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   Future<void> getCaseDetails() async {
//     try {
//       final response = await dio.get('$baseurl/AdvocateHistory/$loginid');
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         setState(() {
//           caseDetails = response.data;
//           // Filter only accepted cases
//           acceptedCases = caseDetails.where((caseData) {
//             final status = (caseData['Status'] ?? '').toLowerCase();
//             return status == 'accepted';
//           }).toList();
//           _applySearch();
//           isLoading = false;
//         });
//         _animationController.forward();
//       } else {
//         setState(() {
//           isLoading = false;
//         });
//         showError('Failed to fetch cases');
//       }
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//       print(e);
//       showError('Error fetching cases');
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

//   void _applySearch() {
//     if (_searchQuery.isNotEmpty) {
//       acceptedCases = acceptedCases.where((caseData) {
//         final clientName = (caseData['user_name'] ?? '').toLowerCase();
//         final caseType = (caseData['case_Casetype'] ?? '').toLowerCase();
//         final query = _searchQuery.toLowerCase();
//         return clientName.contains(query) || caseType.contains(query);
//       }).toList();
//     }
//   }

//   void _updateSearch(String query) {
//     setState(() {
//       _searchQuery = query;
//       // Re-filter from original accepted cases
//       acceptedCases = caseDetails.where((caseData) {
//         final status = (caseData['Status'] ?? '').toLowerCase();
//         return status == 'accepted';
//       }).toList();
//       _applySearch();
//     });
//   }

//   Color getStatusColor(String status) {
//     switch (status.toLowerCase()) {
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

//   IconData getStatusIcon(String status) {
//     switch (status.toLowerCase()) {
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

//   // Open update dialog
//   Future<void> showUpdateDialog(Map<String, dynamic> caseData) async {
//     final TextEditingController noteController = TextEditingController();
//     DateTime? selectedDate;

//     await showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) {
//         return StatefulBuilder(builder: (context, setStateDialog) {
//           return Dialog(
//             elevation: 0,
//             backgroundColor: Colors.transparent,
//             child: Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(24),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(30),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.2),
//                     spreadRadius: 5,
//                     blurRadius: 15,
//                     offset: const Offset(0, 5),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFF4A3B94).withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                         child: const Icon(
//                           Icons.update,
//                           color: Color(0xFF4A3B94),
//                           size: 28,
//                         ),
//                       ),
//                       const SizedBox(width: 16),
//                       const Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Update Case',
//                               style: TextStyle(
//                                 fontSize: 22,
//                                 fontWeight: FontWeight.bold,
//                                 color: Color(0xFF1A1A3D),
//                               ),
//                             ),
//                             SizedBox(height: 4),
//                             Text(
//                               'Add hearing date and notes',
//                               style: TextStyle(
//                                 fontSize: 13,
//                                 color: Colors.grey,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 24),
                  
//                   // Case Info Summary
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF4A3B94).withOpacity(0.05),
//                       borderRadius: BorderRadius.circular(15),
//                       border: Border.all(
//                         color: const Color(0xFF4A3B94).withOpacity(0.2),
//                       ),
//                     ),
//                     child: Row(
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.all(8),
//                           decoration: BoxDecoration(
//                             color: const Color(0xFF4A3B94).withOpacity(0.1),
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: const Icon(
//                             Icons.info_outline,
//                             color: Color(0xFF4A3B94),
//                             size: 20,
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Case #${caseData['id']}',
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                   color: Color(0xFF1A1A3D),
//                                 ),
//                               ),
//                               const SizedBox(height: 4),
//                               Text(
//                                 caseData['case_Casetype'] ?? 'N/A',
//                                 style: TextStyle(
//                                   fontSize: 13,
//                                   color: Colors.grey[600],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
                  
//                   const SizedBox(height: 20),
                  
//                   // Notes Field
//                   const Text(
//                     'Case Notes',
//                     style: TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w600,
//                       color: Color(0xFF1A1A3D),
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Container(
//                     decoration: BoxDecoration(
//                       color: Colors.grey.withOpacity(0.05),
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: TextFormField(
//                       controller: noteController,
//                       maxLines: 5,
//                       minLines: 3,
//                       decoration: InputDecoration(
//                         hintText: 'Enter notes, remarks, or case updates...',
//                         hintStyle: TextStyle(color: Colors.grey[400]),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15),
//                           borderSide: BorderSide.none,
//                         ),
//                         filled: true,
//                         fillColor: Colors.transparent,
//                         contentPadding: const EdgeInsets.all(16),
//                       ),
//                     ),
//                   ),
                  
//                   const SizedBox(height: 20),
                  
//                   // Date Picker
//                   const Text(
//                     'Next Hearing Date',
//                     style: TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w600,
//                       color: Color(0xFF1A1A3D),
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   InkWell(
//                     onTap: () async {
//                       final picked = await showDatePicker(
//                         context: context,
//                         initialDate: selectedDate ?? DateTime.now(),
//                         firstDate: DateTime.now(),
//                         lastDate: DateTime.now().add(const Duration(days: 365)),
//                         builder: (context, child) {
//                           return Theme(
//                             data: Theme.of(context).copyWith(
//                               colorScheme: const ColorScheme.light(
//                                 primary: Color(0xFF4A3B94),
//                               ),
//                             ),
//                             child: child!,
//                           );
//                         },
//                       );
//                       if (picked != null) {
//                         setStateDialog(() {
//                           selectedDate = picked;
//                         });
//                       }
//                     },
//                     child: Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//                       decoration: BoxDecoration(
//                         color: Colors.grey.withOpacity(0.05),
//                         borderRadius: BorderRadius.circular(15),
//                         border: Border.all(
//                           color: selectedDate != null
//                               ? const Color(0xFF4A3B94)
//                               : Colors.grey.withOpacity(0.3),
//                         ),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.calendar_today,
//                             color: selectedDate != null
//                                 ? const Color(0xFF4A3B94)
//                                 : Colors.grey,
//                             size: 20,
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Text(
//                               selectedDate == null
//                                   ? 'Select hearing date'
//                                   : DateFormat('EEEE, MMMM dd, yyyy').format(selectedDate!),
//                               style: TextStyle(
//                                 color: selectedDate == null
//                                     ? Colors.grey
//                                     : const Color(0xFF1A1A3D),
//                                 fontSize: 15,
//                                 fontWeight: selectedDate != null
//                                     ? FontWeight.w500
//                                     : FontWeight.normal,
//                               ),
//                             ),
//                           ),
//                           if (selectedDate != null)
//                             IconButton(
//                               onPressed: () {
//                                 setStateDialog(() {
//                                   selectedDate = null;
//                                 });
//                               },
//                               icon: const Icon(
//                                 Icons.close,
//                                 size: 18,
//                                 color: Colors.grey,
//                               ),
//                             ),
//                         ],
//                       ),
//                     ),
//                   ),
                  
//                   const SizedBox(height: 24),
                  
//                   // Action Buttons
//                   Row(
//                     children: [
//                       Expanded(
//                         child: TextButton(
//                           onPressed: () {
//                             Navigator.pop(context);
//                           },
//                           style: TextButton.styleFrom(
//                             padding: const EdgeInsets.symmetric(vertical: 15),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(15),
//                               side: const BorderSide(color: Colors.grey),
//                             ),
//                           ),
//                           child: const Text(
//                             'Cancel',
//                             style: TextStyle(
//                               color: Colors.grey,
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 16),
//                       Expanded(
//                         child: ElevatedButton(
//                           onPressed: () async {
//                             if (noteController.text.isEmpty || selectedDate == null) {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                   content: Text('Please enter notes and select a date'),
//                                   backgroundColor: Color(0xFFED6C02),
//                                   behavior: SnackBarBehavior.floating,
//                                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
//                                 ),
//                               );
//                               return;
//                             }

//                             try {
//                               final response = await dio.post(
//                                 '$baseurl/Casepost/$loginid',
//                                 data: {
//                                   'Description': noteController.text,
//                                   'Date': DateFormat('yyyy-MM-dd').format(selectedDate!),
//                                   'REQUESTID': caseData['id']
//                                 },
//                               );

//                               if (response.statusCode == 200 || response.statusCode == 201) {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   const SnackBar(
//                                     content: Text('Case updated successfully'),
//                                     backgroundColor: Color(0xFF2E7D32),
//                                     behavior: SnackBarBehavior.floating,
//                                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
//                                   ),
//                                 );
//                                 Navigator.pop(context);
//                                 getCaseDetails();
//                               } else {
//                                 showError('Failed to update case');
//                               }
//                             } catch (e) {
//                               print('Error updating case: $e');
//                               showError('Error updating case');
//                             }
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color(0xFF4A3B94),
//                             padding: const EdgeInsets.symmetric(vertical: 15),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(15),
//                             ),
//                             elevation: 0,
//                           ),
//                           child: const Text(
//                             'Update Case',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           );
//         });
//       },
//     );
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
//               child: const Icon(Icons.work_outline, color: Colors.white, size: 24),
//             ),
//             const SizedBox(width: 12),
//             const Text(
//               'Accepted Cases',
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
//               onPressed: getCaseDetails,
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
//             ? const Center(child: CircularProgressIndicator(color: Colors.white))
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
//                             hintText: 'Search by client or case type...',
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

//                     // Stats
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
//                               '${acceptedCases.length} Accepted ${acceptedCases.length == 1 ? 'Case' : 'Cases'}',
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
//                     const SizedBox(height: 16),

//                     // Cases List
//                     Expanded(
//                       child: acceptedCases.isEmpty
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
//                                           : Icons.check_circle_outline,
//                                       size: 60,
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 20),
//                                   Text(
//                                     _searchQuery.isNotEmpty
//                                         ? 'No matching accepted cases found'
//                                         : 'No accepted cases yet',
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
//                                         : 'Your accepted cases will appear here',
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
//                               itemCount: acceptedCases.length,
//                               itemBuilder: (context, index) {
//                                 final caseData = acceptedCases[index];
//                                 return FadeTransition(
//                                   opacity: _animationController,
//                                   child: SlideTransition(
//                                     position: Tween<Offset>(
//                                       begin: const Offset(0, 0.2),
//                                       end: Offset.zero,
//                                     ).animate(
//                                       CurvedAnimation(
//                                         parent: _animationController,
//                                         curve: Interval(
//                                           (index * 0.05).clamp(0.0, 0.8),
//                                           1.0,
//                                         ),
//                                       ),
//                                     ),
//                                     child: _buildCaseCard(caseData),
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

//   Widget _buildCaseCard(dynamic caseData) {
//     final status = caseData['Status'] ?? 'Accepted';
//     final fileUrl = '$baseurl${caseData['case_File']}';
//     final caseType = caseData['case_Casetype'] ?? 'N/A';
//     final clientName = caseData['user_name'] ?? 'N/A';
//     final description = caseData['case_description'] ?? 'No description provided';
//     final statusColor = getStatusColor(status);
//     final statusIcon = getStatusIcon(status);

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
//                 bottom: BorderSide(
//                   color: Colors.grey.withOpacity(0.2),
//                 ),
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
//                 // Client Name and Case Type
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
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 8,
//                           vertical: 2,
//                         ),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFF4A3B94).withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Text(
//                           caseType,
//                           style: TextStyle(
//                             fontSize: 11,
//                             color: const Color(0xFF4A3B94),
//                             fontWeight: FontWeight.w600,
//                           ),
//                           overflow: TextOverflow.ellipsis,
//                         ),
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
//                     border: Border.all(
//                       color: statusColor.withOpacity(0.3),
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         statusIcon,
//                         size: 14,
//                         color: statusColor,
//                       ),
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
//                         description,
//                         style: TextStyle(
//                           fontSize: 13,
//                           color: Colors.grey[700],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),

//                 // Case File
//                 if (caseData['case_File'] != null)
//                   Container(
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF4A3B94).withOpacity(0.05),
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(
//                         color: const Color(0xFF4A3B94).withOpacity(0.2),
//                       ),
//                     ),
//                     child: InkWell(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => PdfViewerPage(fileUrl: fileUrl),
//                           ),
//                         );
//                       },
//                       child: Row(
//                         children: [
//                           const Icon(
//                             Icons.picture_as_pdf,
//                             color: Colors.red,
//                             size: 24,
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Text(
//                                   'Case File',
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.grey,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   caseData['case_File'].split('/').last,
//                                   style: const TextStyle(
//                                     color: Color(0xFF4A3B94),
//                                     decoration: TextDecoration.underline,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                               ],
//                             ),
//                           ),
//                           const Icon(
//                             Icons.open_in_new,
//                             size: 18,
//                             color: Color(0xFF4A3B94),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ),

//           // Update Button
//           Container(
//             padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//             child: ElevatedButton.icon(
//               onPressed: () {
//                 showUpdateDialog(caseData);
//               },
//               icon: const Icon(Icons.update, size: 18),
//               label: const Text('Update Case Progress'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF4A3B94),
//                 foregroundColor: Colors.white,
//                 minimumSize: const Size(double.infinity, 50),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 elevation: 0,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:advocatebooking/advocate/pdfviwer.dart';
import 'package:advocatebooking/user/login.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:intl/intl.dart';

class AdvocateCaseDetailsPage extends StatefulWidget {
  const AdvocateCaseDetailsPage({super.key});

  @override
  State<AdvocateCaseDetailsPage> createState() =>
      _AdvocateCaseDetailsPageState();
}

class _AdvocateCaseDetailsPageState extends State<AdvocateCaseDetailsPage>
    with SingleTickerProviderStateMixin {
  List<dynamic> caseDetails = [];
  List<dynamic> acceptedCases = [];
  bool isLoading = true;
  Dio dio = Dio();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  String _searchQuery = '';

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
    getCaseDetails();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> getCaseDetails() async {
    try {
      final response = await dio.get('$baseurl/AdvocateHistory/$loginid');
      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(() {
          caseDetails = response.data;
          acceptedCases = caseDetails.where((caseData) {
            final status = (caseData['Status'] ?? '').toLowerCase();
            return status == 'accepted';
          }).toList();
          _applySearch();
          isLoading = false;
        });
        _animationController.forward();
      } else {
        setState(() => isLoading = false);
        showError('Failed to fetch cases');
      }
    } catch (e) {
      setState(() => isLoading = false);
      print(e);
      showError('Error fetching cases');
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

  void _applySearch() {
    if (_searchQuery.isNotEmpty) {
      acceptedCases = acceptedCases.where((caseData) {
        final clientName = (caseData['user_name'] ?? '').toLowerCase();
        final caseType = (caseData['case_Casetype'] ?? '').toLowerCase();
        final query = _searchQuery.toLowerCase();
        return clientName.contains(query) || caseType.contains(query);
      }).toList();
    }
  }

  void _updateSearch(String query) {
    setState(() {
      _searchQuery = query;
      acceptedCases = caseDetails.where((caseData) {
        final status = (caseData['Status'] ?? '').toLowerCase();
        return status == 'accepted';
      }).toList();
      _applySearch();
    });
  }

  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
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

  IconData getStatusIcon(String status) {
    switch (status.toLowerCase()) {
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

  // ── UPDATE DIALOG ─────────────────────────────────────────────────────────
  Future<void> showUpdateDialog(Map<String, dynamic> caseData) async {
    final TextEditingController noteController = TextEditingController();
    DateTime? selectedDate;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(builder: (context, setStateDialog) {
          return Dialog(
            elevation: 0,
            backgroundColor: Colors.transparent,
            child: Container(
              width: double.infinity,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Dialog header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(bottom: 16),
                    decoration: const BoxDecoration(
                      border: Border(
                          bottom: BorderSide(color: borderColor, width: 1)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: lightBlue,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.update,
                              color: accentBlue, size: 22),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Update Case',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: primaryBlue,
                                ),
                              ),
                              Text(
                                'Add hearing date and notes',
                                style:
                                    TextStyle(fontSize: 12, color: labelColor),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Case Info
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: lightBlue,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: borderColor),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline,
                            color: accentBlue, size: 18),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Case #${caseData['id']}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: primaryBlue,
                                ),
                              ),
                              Text(
                                caseData['case_Casetype'] ?? 'N/A',
                                style: const TextStyle(
                                    fontSize: 12, color: labelColor),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Notes
                  const Text('Case Notes',
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: primaryBlue)),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: noteController,
                    maxLines: 4,
                    minLines: 3,
                    style: const TextStyle(fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'Enter notes, remarks, or case updates...',
                      hintStyle:
                          TextStyle(color: Colors.grey[400], fontSize: 13),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide:
                            const BorderSide(color: borderColor, width: 1.2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide:
                            const BorderSide(color: accentBlue, width: 1.8),
                      ),
                      filled: true,
                      fillColor: sectionBg,
                      contentPadding: const EdgeInsets.all(12),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Date Picker
                  const Text('Next Hearing Date',
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: primaryBlue)),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: selectedDate ?? DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate:
                            DateTime.now().add(const Duration(days: 365)),
                        builder: (context, child) {
                          return Theme(
                            data: Theme.of(context).copyWith(
                              colorScheme: const ColorScheme.light(
                                  primary: accentBlue),
                            ),
                            child: child!,
                          );
                        },
                      );
                      if (picked != null) {
                        setStateDialog(() => selectedDate = picked);
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 14),
                      decoration: BoxDecoration(
                        color: sectionBg,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: selectedDate != null ? accentBlue : borderColor,
                          width: selectedDate != null ? 1.8 : 1.2,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.calendar_today,
                              color: selectedDate != null
                                  ? accentBlue
                                  : Colors.grey,
                              size: 18),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              selectedDate == null
                                  ? 'Select hearing date'
                                  : DateFormat('EEEE, MMMM dd, yyyy')
                                      .format(selectedDate!),
                              style: TextStyle(
                                color: selectedDate == null
                                    ? Colors.grey
                                    : primaryBlue,
                                fontSize: 13,
                                fontWeight: selectedDate != null
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                          if (selectedDate != null)
                            GestureDetector(
                              onTap: () =>
                                  setStateDialog(() => selectedDate = null),
                              child: const Icon(Icons.close,
                                  size: 16, color: Colors.grey),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            side: const BorderSide(color: borderColor),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text('Cancel',
                              style: TextStyle(
                                  color: labelColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            if (noteController.text.isEmpty ||
                                selectedDate == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      'Please enter notes and select a date'),
                                  backgroundColor: Color(0xFFED6C02),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                              return;
                            }
                            try {
                              final response = await dio.post(
                                '$baseurl/Casepost/$loginid',
                                data: {
                                  'Description': noteController.text,
                                  'Date': DateFormat('yyyy-MM-dd')
                                      .format(selectedDate!),
                                  'REQUESTID': caseData['id']
                                },
                              );
                              if (response.statusCode == 200 ||
                                  response.statusCode == 201) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Case updated successfully'),
                                    backgroundColor: Color(0xFF2E7D32),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                                Navigator.pop(context);
                                getCaseDetails();
                              } else {
                                showError('Failed to update case');
                              }
                            } catch (e) {
                              print('Error updating case: $e');
                              showError('Error updating case');
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryBlue,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                            elevation: 0,
                          ),
                          child: const Text('Update Case',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        });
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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'My Cases',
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
            onPressed: getCaseDetails,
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
                  // ── SEARCH + COUNT ──
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'My Cases',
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
                                '${acceptedCases.length} Cases',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          onChanged: _updateSearch,
                          style: const TextStyle(fontSize: 14),
                          decoration: InputDecoration(
                            hintText: 'Search by client or case type...',
                            hintStyle: TextStyle(
                                color: Colors.grey[400], fontSize: 13),
                            prefixIcon: const Icon(Icons.search,
                                color: accentBlue, size: 20),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                  color: borderColor, width: 1.2),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                  color: accentBlue, width: 1.8),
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

                  // ── ACTIVE CASES LABEL ──
                  Container(
                    color: lightBlue,
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 8),
                          decoration: BoxDecoration(
                            color: primaryBlue,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'Active Cases',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        // const SizedBox(width: 10),
                        // Container(
                        //   padding: const EdgeInsets.symmetric(
                        //       horizontal: 18, vertical: 8),
                        //   decoration: BoxDecoration(
                        //     color: Colors.white,
                        //     borderRadius: BorderRadius.circular(8),
                        //     border: Border.all(color: borderColor),
                        //   ),
                        //   child: const Text(
                        //     'Accepted Cases',
                        //     style: TextStyle(
                        //       color: labelColor,
                        //       fontSize: 13,
                        //       fontWeight: FontWeight.w500,
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                  ),

                  // ── LIST ──
                  Expanded(
                    child: acceptedCases.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _searchQuery.isNotEmpty
                                      ? Icons.search_off
                                      : Icons.check_circle_outline,
                                  size: 64,
                                  color: borderColor,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  _searchQuery.isNotEmpty
                                      ? 'No matching cases found'
                                      : 'No accepted cases yet',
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
                                      : 'Your accepted cases will appear here',
                                  style: const TextStyle(
                                      fontSize: 13, color: Colors.grey),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding:
                                const EdgeInsets.fromLTRB(16, 12, 16, 24),
                            itemCount: acceptedCases.length,
                            itemBuilder: (context, index) {
                              final caseData = acceptedCases[index];
                              return SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0, 0.15),
                                  end: Offset.zero,
                                ).animate(CurvedAnimation(
                                  parent: _animationController,
                                  curve: Interval(
                                      (index * 0.05).clamp(0.0, 0.8), 1.0),
                                )),
                                child: _buildCaseCard(caseData),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildCaseCard(dynamic caseData) {
    final status = caseData['Status'] ?? 'Accepted';
    final fileUrl = '$baseurl${caseData['case_File']}';
    final caseType = caseData['case_Casetype'] ?? 'N/A';
    final clientName = caseData['user_name'] ?? 'N/A';
    final description = caseData['case_description'] ?? 'No description provided';
    final statusColor = getStatusColor(status);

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
            // ── TOP ROW: Name + View Details button ──
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        clientName,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1A202C),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        caseType,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: labelColor,
                        ),
                      ),
                      if (caseData['created_at'] != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Date:  ${_formatDate(caseData['created_at'])}',
                          style: const TextStyle(
                              fontSize: 13, color: labelColor),
                        ),
                      ],
                      const SizedBox(height: 6),
                      // Status badge
                      Row(
                        children: [
                          const Text(
                            'Case Status:  ',
                            style: TextStyle(
                                fontSize: 13, color: labelColor),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: statusColor,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              status,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // View Details button
                ElevatedButton(
                  onPressed: () => showUpdateDialog(caseData),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Update case',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            // ── DESCRIPTION ──
            if (description.isNotEmpty) ...[
              const Divider(height: 16, color: borderColor),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Description: ',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A202C),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      description,
                      style: const TextStyle(
                          fontSize: 12, color: labelColor),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],

            // ── CASE FILE ──
            if (caseData['case_File'] != null) ...[
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PdfViewerPage(fileUrl: fileUrl),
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
                          color: Colors.red, size: 16),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          caseData['case_File'].toString().split('/').last,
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
                          color: accentBlue, size: 13),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}