// import 'package:advocatebooking/user/login.dart';
// import 'package:advocatebooking/user/registration.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';

// class viewfeedback extends StatefulWidget {
//   const viewfeedback({super.key});

//   @override
//   State<viewfeedback> createState() => _viewfeedbackState();
// }

// List<dynamic> view_feedback = [];
// Dio dio = Dio();

// class _viewfeedbackState extends State<viewfeedback> with SingleTickerProviderStateMixin {
//   bool isLoading = true;
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   String _selectedRating = 'All';
//   String _searchQuery = '';

//   final List<String> _ratingOptions = ['All', '5 ★', '4 ★', '3 ★', '2 ★', '1 ★'];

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
//     get_ffeedback();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   Future<void> get_ffeedback() async {
//     setState(() {
//       isLoading = true;
//     });
    
//     try {
//       final response = await dio.get('$baseurl/FeedbackAPI/$loginid');
//       print(response.data);
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         setState(() {
//           view_feedback = response.data;
//           isLoading = false;
//         });
//         _animationController.forward();
//       } else {
//         setState(() {
//           isLoading = false;
//         });
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Failed to get feedback'),
//             backgroundColor: Colors.red,
//             behavior: SnackBarBehavior.floating,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//           ),
//         );
//       }
//     } catch (e) {
//       print(e);
//       setState(() {
//         isLoading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error loading feedback'),
//           backgroundColor: Colors.red,
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//         ),
//       );
//     }
//   }

//   List<dynamic> get _filteredFeedback {
//     return view_feedback.where((feedback) {
//       // Apply rating filter
//       if (_selectedRating != 'All') {
//         final ratingValue = int.parse(_selectedRating.split(' ')[0]);
//         if ((feedback['Rating'] as num).toInt() != ratingValue) {
//           return false;
//         }
//       }
      
//       // Apply search query
//       if (_searchQuery.isNotEmpty) {
//         final feedbackText = (feedback['Feedback'] ?? '').toString().toLowerCase();
//         final query = _searchQuery.toLowerCase();
//         if (!feedbackText.contains(query)) {
//           return false;
//         }
//       }
      
//       return true;
//     }).toList();
//   }

//   double get _averageRating {
//     if (view_feedback.isEmpty) return 0;
//     final sum = view_feedback.fold<double>(0, (total, item) {
//       return total + (item['Rating'] ?? 0).toDouble();
//     });
//     return sum / view_feedback.length;
//   }

//   Map<int, int> get _ratingDistribution {
//     final distribution = {5: 0, 4: 0, 3: 0, 2: 0, 1: 0};
//     for (var feedback in view_feedback) {
//       final rating = (feedback['Rating'] ?? 0).toInt();
//       if (rating >= 1 && rating <= 5) {
//         distribution[rating] = distribution[rating]! + 1;
//       }
//     }
//     return distribution;
//   }

//   String _formatDate(String? dateString) {
//     if (dateString == null) return '';
//     try {
//       final date = DateTime.parse(dateString);
//       return DateFormat('MMM dd, yyyy').format(date);
//     } catch (e) {
//       return '';
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final filteredFeedback = _filteredFeedback;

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
//               child: const Icon(Icons.star, color: Colors.amber, size: 24),
//             ),
//             const SizedBox(width: 12),
//             const Text(
//               'Client Feedback',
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
//               onPressed: get_ffeedback,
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
//                     // Padding(
//                     //   padding: const EdgeInsets.all(16),
//                     //   child: Container(
//                     //     decoration: BoxDecoration(
//                     //       color: Colors.white,
//                     //       borderRadius: BorderRadius.circular(15),
//                     //       boxShadow: [
//                     //         BoxShadow(
//                     //           color: Colors.black.withOpacity(0.1),
//                     //           blurRadius: 10,
//                     //           offset: const Offset(0, 5),
//                     //         ),
//                     //       ],
//                     //     ),
//                     //     child: TextField(
//                     //       onChanged: (value) {
//                     //         setState(() {
//                     //           _searchQuery = value;
//                     //         });
//                     //       },
//                     //       decoration: InputDecoration(
//                     //         hintText: 'Search feedback...',
//                     //         hintStyle: TextStyle(color: Colors.grey[400]),
//                     //         prefixIcon: const Icon(
//                     //           Icons.search,
//                     //           color: Color(0xFF4A3B94),
//                     //         ),
//                     //         border: OutlineInputBorder(
//                     //           borderRadius: BorderRadius.circular(15),
//                     //           borderSide: BorderSide.none,
//                     //         ),
//                     //         filled: true,
//                     //         fillColor: Colors.white,
//                     //         contentPadding: const EdgeInsets.symmetric(
//                     //           horizontal: 20,
//                     //           vertical: 16,
//                     //         ),
//                     //       ),
//                     //     ),
//                     //   ),
//                     // ),

//                     // Rating Summary Card
//                     if (view_feedback.isNotEmpty)
//                       Container(
//                         margin: const EdgeInsets.symmetric(horizontal: 16),
//                         padding: const EdgeInsets.all(20),
//                         decoration: BoxDecoration(
//                           gradient: const LinearGradient(
//                             colors: [Color(0xFF4A3B94), Color(0xFF6B4E9E)],
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                           ),
//                           borderRadius: BorderRadius.circular(20),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               blurRadius: 10,
//                               offset: const Offset(0, 5),
//                             ),
//                           ],
//                         ),
//                         child: Row(
//                           children: [
//                             // Average Rating
//                             Expanded(
//                               flex: 2,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   const Text(
//                                     'Average Rating',
//                                     style: TextStyle(
//                                       color: Colors.white70,
//                                       fontSize: 13,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 8),
//                                   Row(
//                                     crossAxisAlignment: CrossAxisAlignment.end,
//                                     children: [
//                                       Text(
//                                         _averageRating.toStringAsFixed(1),
//                                         style: const TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 36,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                       const SizedBox(width: 4),
//                                       const Text(
//                                         '/5',
//                                         style: TextStyle(
//                                           color: Colors.white70,
//                                           fontSize: 18,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Row(
//                                     children: [
//                                       ...List.generate(5, (index) {
//                                         return Icon(
//                                           index < _averageRating.round()
//                                               ? Icons.star
//                                               : Icons.star_border,
//                                           color: Colors.amber,
//                                           size: 16,
//                                         );
//                                       }),
//                                       const SizedBox(width: 8),
//                                       Text(
//                                         '${view_feedback.length} ${view_feedback.length == 1 ? 'review' : 'reviews'}',
//                                         style: const TextStyle(
//                                           color: Colors.white70,
//                                           fontSize: 12,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             // Rating Distribution
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.end,
//                                 children: [
//                                   ...List.generate(5, (index) {
//                                     final rating = 5 - index;
//                                     final count = _ratingDistribution[rating] ?? 0;
//                                     final percentage = view_feedback.isEmpty
//                                         ? 0
//                                         : (count / view_feedback.length * 100);
//                                     return Padding(
//                                       padding: const EdgeInsets.only(bottom: 4),
//                                       child: Row(
//                                         mainAxisSize: MainAxisSize.min,
//                                         children: [
//                                           Text(
//                                             '$rating ★',
//                                             style: const TextStyle(
//                                               color: Colors.white70,
//                                               fontSize: 11,
//                                             ),
//                                           ),
//                                           const SizedBox(width: 6),
//                                           Container(
//                                             width: 60,
//                                             height: 6,
//                                             decoration: BoxDecoration(
//                                               color: Colors.white.withOpacity(0.2),
//                                               borderRadius: BorderRadius.circular(3),
//                                             ),
//                                             child: FractionallySizedBox(
//                                               alignment: Alignment.centerLeft,
//                                               widthFactor: percentage / 100,
//                                               child: Container(
//                                                 decoration: BoxDecoration(
//                                                   color: Colors.amber,
//                                                   borderRadius: BorderRadius.circular(3),
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                           const SizedBox(width: 6),
//                                           Text(
//                                             '$count',
//                                             style: const TextStyle(
//                                               color: Colors.white70,
//                                               fontSize: 11,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     );
//                                   }),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                     const SizedBox(height: 16),

//                     // Filter Chips
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16),
//                       child: SingleChildScrollView(
//                         scrollDirection: Axis.horizontal,
//                         child: Row(
//                           children: _ratingOptions.map((filter) {
//                             final isSelected = _selectedRating == filter;
//                             return Padding(
//                               padding: const EdgeInsets.only(right: 8),
//                               child: FilterChip(
//                                 label: Text(filter),
//                                 selected: isSelected,
//                                 onSelected: (_) {
//                                   setState(() {
//                                     _selectedRating = filter;
//                                   });
//                                 },
//                                 backgroundColor: Colors.white.withOpacity(0.1),
//                                 selectedColor: const Color(0xFF4A3B94),
//                                 checkmarkColor: Colors.white,
//                                 labelStyle: TextStyle(
//                                   color: isSelected
//                                       ? Colors.white
//                                       : const Color.fromARGB(255, 10, 10, 10).withOpacity(0.9),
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

//                     // Feedback Stats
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
//                               '${filteredFeedback.length} ${filteredFeedback.length == 1 ? 'Feedback' : 'Feedbacks'}',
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
//                     const SizedBox(height: 8),

//                     // Feedback List
//                     Expanded(
//                       child: view_feedback.isEmpty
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
//                                     child: const Icon(
//                                       Icons.star_border,
//                                       size: 60,
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 20),
//                                   const Text(
//                                     'No feedback yet',
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 8),
//                                   Text(
//                                     'Client feedback will appear here',
//                                     style: TextStyle(
//                                       color: Colors.white.withOpacity(0.7),
//                                       fontSize: 16,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             )
//                           : filteredFeedback.isEmpty
//                               ? Center(
//                                   child: Column(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Container(
//                                         padding: const EdgeInsets.all(20),
//                                         decoration: BoxDecoration(
//                                           color: Colors.white.withOpacity(0.1),
//                                           shape: BoxShape.circle,
//                                         ),
//                                         child: const Icon(
//                                           Icons.filter_alt_off,
//                                           size: 60,
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 20),
//                                       const Text(
//                                         'No matching feedback',
//                                         style: TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 20,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 8),
//                                       Text(
//                                         'Try adjusting your filters',
//                                         style: TextStyle(
//                                           color: Colors.white.withOpacity(0.7),
//                                           fontSize: 16,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 )
//                               : ListView.builder(
//                                   padding: const EdgeInsets.all(16),
//                                   itemCount: filteredFeedback.length,
//                                   itemBuilder: (context, index) {
//                                     final vf = filteredFeedback[index];
//                                     return FadeTransition(
//                                       opacity: _animationController,
//                                       child: SlideTransition(
//                                         position: Tween<Offset>(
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
//                                         child: _buildFeedbackCard(vf),
//                                       ),
//                                     );
//                                   },
//                                 ),
//                     ),
//                   ],
//                 ),
//               ),
//       ),
//     );
//   }

//   Widget _buildFeedbackCard(dynamic feedback) {
//     final rating = (feedback['Rating'] ?? 0).toInt();
//     final comment = feedback['Feedback'] ?? 'No comment provided';
//     final date = _formatDate(feedback['created_at']);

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
//           // Header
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
//                 // Avatar with initials
//                 Container(
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: const Color(0xFF4A3B94),
//                       width: 2,
//                     ),
//                   ),
//                   child: CircleAvatar(
//                     radius: 22,
//                     backgroundColor: const Color(0xFF4A3B94).withOpacity(0.1),
//                     child: Text(
//                       'C',
//                       style: const TextStyle(
//                         color: Color(0xFF4A3B94),
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 // Client info
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         'Client Feedback',
//                         style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w600,
//                           color: Color(0xFF1A1A3D),
//                         ),
//                       ),
//                       if (date.isNotEmpty)
//                         Text(
//                           date,
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Colors.grey[600],
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//                 // Rating display
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 6,
//                   ),
//                   decoration: BoxDecoration(
//                     color: _getRatingColor(rating).withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(30),
//                     border: Border.all(
//                       color: _getRatingColor(rating).withOpacity(0.3),
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       const Icon(
//                         Icons.star,
//                         color: Colors.amber,
//                         size: 16,
//                       ),
//                       const SizedBox(width: 4),
//                       Text(
//                         '$rating.0',
//                         style: TextStyle(
//                           color: _getRatingColor(rating),
//                           fontWeight: FontWeight.bold,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // Feedback content
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Rating stars
//                 Row(
//                   children: List.generate(5, (index) {
//                     return Icon(
//                       index < rating ? Icons.star : Icons.star_border,
//                       color: Colors.amber,
//                       size: 18,
//                     );
//                   }),
//                 ),
//                 const SizedBox(height: 12),
//                 // Comment
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: const Color(0xFF4A3B94).withOpacity(0.05),
//                     borderRadius: BorderRadius.circular(15),
//                     border: Border.all(
//                       color: const Color(0xFF4A3B94).withOpacity(0.2),
//                     ),
//                   ),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Icon(
//                         Icons.format_quote,
//                         size: 18,
//                         color: Color(0xFF4A3B94),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: Text(
//                           comment,
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.grey[700],
//                             height: 1.4,
//                             fontStyle: FontStyle.italic,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Color _getRatingColor(int rating) {
//     switch (rating) {
//       case 5:
//         return const Color(0xFF2E7D32);
//       case 4:
//         return const Color(0xFF2E7D32);
//       case 3:
//         return const Color(0xFFED6C02);
//       case 2:
//         return const Color(0xFFC62828);
//       case 1:
//         return const Color(0xFFC62828);
//       default:
//         return Colors.grey;
//     }
//   }
// }


import 'package:advocatebooking/user/login.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class viewfeedback extends StatefulWidget {
  const viewfeedback({super.key});

  @override
  State<viewfeedback> createState() => _viewfeedbackState();
}

List<dynamic> view_feedback = [];
Dio dio = Dio();

class _viewfeedbackState extends State<viewfeedback>
    with SingleTickerProviderStateMixin {
  bool isLoading = true;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  String _selectedRating = 'All';
  String _searchQuery = '';

  final List<String> _ratingOptions = [
    'All', '5 ★', '4 ★', '3 ★', '2 ★', '1 ★'
  ];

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
    get_ffeedback();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> get_ffeedback() async {
    setState(() => isLoading = true);
    try {
      final response = await dio.get('$baseurl/FeedbackAPI/$loginid');
      print(response.data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(() {
          view_feedback = response.data;
          isLoading = false;
        });
        _animationController.forward();
      } else {
        setState(() => isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Failed to get feedback'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    } catch (e) {
      print(e);
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Error loading feedback'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  List<dynamic> get _filteredFeedback {
    return view_feedback.where((feedback) {
      if (_selectedRating != 'All') {
        final ratingValue = int.parse(_selectedRating.split(' ')[0]);
        if ((feedback['Rating'] as num).toInt() != ratingValue) return false;
      }
      if (_searchQuery.isNotEmpty) {
        final feedbackText =
            (feedback['Feedback'] ?? '').toString().toLowerCase();
        if (!feedbackText.contains(_searchQuery.toLowerCase())) return false;
      }
      return true;
    }).toList();
  }

  double get _averageRating {
    if (view_feedback.isEmpty) return 0;
    final sum = view_feedback.fold<double>(
        0, (total, item) => total + (item['Rating'] ?? 0).toDouble());
    return sum / view_feedback.length;
  }

  Map<int, int> get _ratingDistribution {
    final distribution = {5: 0, 4: 0, 3: 0, 2: 0, 1: 0};
    for (var feedback in view_feedback) {
      final rating = (feedback['Rating'] ?? 0).toInt();
      if (rating >= 1 && rating <= 5) {
        distribution[rating] = distribution[rating]! + 1;
      }
    }
    return distribution;
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return '';
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return '';
    }
  }

  Color _getRatingColor(int rating) {
    if (rating >= 4) return const Color(0xFF2E7D32);
    if (rating == 3) return const Color(0xFFED6C02);
    return const Color(0xFFC62828);
  }

  @override
  Widget build(BuildContext context) {
    final filteredFeedback = _filteredFeedback;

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
          'Client Feedback',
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
            onPressed: get_ffeedback,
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Client Feedback',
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
                                '${view_feedback.length} Reviews',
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
                        // Search
                        TextField(
                          onChanged: (value) =>
                              setState(() => _searchQuery = value),
                          style: const TextStyle(fontSize: 14),
                          decoration: InputDecoration(
                            hintText: 'Search feedback...',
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

                  // ── RATING SUMMARY CARD ──
                  if (view_feedback.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: primaryBlue,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: primaryBlue.withOpacity(0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // Average rating
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Average Rating',
                                  style: TextStyle(
                                      color: Colors.white70, fontSize: 12),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      _averageRating.toStringAsFixed(1),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 34,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.only(bottom: 6),
                                      child: Text(
                                        ' /5',
                                        style: TextStyle(
                                            color: Colors.white70,
                                            fontSize: 16),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    ...List.generate(5, (index) {
                                      return Icon(
                                        index < _averageRating.round()
                                            ? Icons.star
                                            : Icons.star_border,
                                        color: Colors.amber,
                                        size: 15,
                                      );
                                    }),
                                    const SizedBox(width: 6),
                                    Text(
                                      '${view_feedback.length} ${view_feedback.length == 1 ? 'review' : 'reviews'}',
                                      style: const TextStyle(
                                          color: Colors.white70, fontSize: 11),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          // Distribution bars
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: List.generate(5, (index) {
                                final rating = 5 - index;
                                final count =
                                    _ratingDistribution[rating] ?? 0;
                                final percentage = view_feedback.isEmpty
                                    ? 0.0
                                    : count / view_feedback.length;
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '$rating ★',
                                        style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 10),
                                      ),
                                      const SizedBox(width: 6),
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(3),
                                        child: SizedBox(
                                          width: 56,
                                          height: 6,
                                          child: Stack(
                                            children: [
                                              Container(
                                                  color: Colors.white
                                                      .withOpacity(0.2)),
                                              FractionallySizedBox(
                                                widthFactor: percentage,
                                                child: Container(
                                                    color: Colors.amber),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        '$count',
                                        style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 10),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 12),

                  // ── FILTER CHIPS + COUNT ──
                  Container(
                    color: lightBlue,
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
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
                            '${filteredFeedback.length} ${filteredFeedback.length == 1 ? 'Feedback' : 'Feedbacks'}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Filter chips
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: _ratingOptions.map((filter) {
                                final isSelected = _selectedRating == filter;
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: GestureDetector(
                                    onTap: () => setState(
                                        () => _selectedRating = filter),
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
                    child: view_feedback.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.star_border_outlined,
                                    size: 64, color: borderColor),
                                const SizedBox(height: 16),
                                const Text(
                                  'No feedback yet',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: labelColor,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                const Text(
                                  'Client feedback will appear here',
                                  style: TextStyle(
                                      fontSize: 13, color: Colors.grey),
                                ),
                              ],
                            ),
                          )
                        : filteredFeedback.isEmpty
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.filter_alt_off,
                                        size: 64, color: borderColor),
                                    const SizedBox(height: 16),
                                    const Text(
                                      'No matching feedback',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: labelColor,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    const Text(
                                      'Try adjusting your filters',
                                      style: TextStyle(
                                          fontSize: 13, color: Colors.grey),
                                    ),
                                  ],
                                ),
                              )
                            : ListView.builder(
                                padding:
                                    const EdgeInsets.fromLTRB(16, 12, 16, 24),
                                itemCount: filteredFeedback.length,
                                itemBuilder: (context, index) {
                                  final vf = filteredFeedback[index];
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
                                    child: _buildFeedbackCard(vf),
                                  );
                                },
                              ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildFeedbackCard(dynamic feedback) {
    final rating = (feedback['Rating'] ?? 0).toInt();
    final comment = feedback['Feedback'] ?? 'No comment provided';
    final date = _formatDate(feedback['created_at']);
    final ratingColor = _getRatingColor(rating);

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
              children: [
                // Avatar
                CircleAvatar(
                  radius: 22,
                  backgroundColor: lightBlue,
                  child: const Text(
                    'C',
                    style: TextStyle(
                      color: primaryBlue,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Client Feedback',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1A202C),
                        ),
                      ),
                      if (date.isNotEmpty)
                        Text(
                          date,
                          style: const TextStyle(
                              fontSize: 12, color: labelColor),
                        ),
                    ],
                  ),
                ),
                // Rating badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: ratingColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border:
                        Border.all(color: ratingColor.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        '$rating.0',
                        style: TextStyle(
                          color: ratingColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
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

            // ── STAR ROW ──
            Row(
              children: List.generate(5, (index) {
                return Icon(
                  index < rating ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 18,
                );
              }),
            ),

            const SizedBox(height: 10),

            // ── COMMENT BOX ──
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: lightBlue,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: borderColor),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.format_quote,
                      size: 16, color: accentBlue),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      comment,
                      style: const TextStyle(
                        fontSize: 13,
                        color: labelColor,
                        height: 1.5,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}