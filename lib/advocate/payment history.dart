// import 'package:advocatebooking/user/login.dart';
// import 'package:advocatebooking/user/registration.dart';
// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:intl/intl.dart';

// class PaymentHistoryPageadv extends StatefulWidget {
//   @override
//   _PaymentHistoryPageadvState createState() => _PaymentHistoryPageadvState();
// }

// class _PaymentHistoryPageadvState extends State<PaymentHistoryPageadv> with SingleTickerProviderStateMixin {
//   final Dio _dio = Dio();
//   List<dynamic> _payments = [];
//   List<dynamic> _filteredPayments = [];
//   bool _loading = true;
//   String? _error;
//   String _searchQuery = '';
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
  
//   // Track expanded states for each user
//   final Map<int, bool> _expandedStates = {};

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
//     fetchPaymentHistory();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   Future<void> fetchPaymentHistory() async {
//     setState(() {
//       _loading = true;
//       _error = null;
//     });

//     try {
//       final response = await _dio.get('$baseurl/PaymentApiadv/$loginid');
//       if (response.statusCode == 200) {
//         setState(() {
//           _payments = response.data;
//           _filteredPayments = response.data;
//           _loading = false;
          
//           // Initialize expanded states
//           final groupedPayments = _getGroupedPayments(_filteredPayments);
//           for (var entry in groupedPayments.entries) {
//             _expandedStates[entry.key] = false; // All collapsed by default
//           }
//         });
//         _animationController.forward();
//       } else {
//         setState(() {
//           _error = 'Failed to load payments: ${response.statusCode}';
//           _loading = false;
//         });
//       }
//     } catch (e) {
//       setState(() {
//         _error = 'Error: $e';
//         _loading = false;
//       });
//     }
//   }

//   Map<int, List<dynamic>> _getGroupedPayments(List<dynamic> payments) {
//     Map<int, List<dynamic>> grouped = {};

//     for (var payment in payments) {
//       int userId;
//       if (payment['user_id'] is String) {
//         userId = int.tryParse(payment['user_id']) ?? 0;
//       } else if (payment['user_id'] is int) {
//         userId = payment['user_id'];
//       } else {
//         userId = 0;
//       }

//       if (!grouped.containsKey(userId)) {
//         grouped[userId] = [];
//       }
//       grouped[userId]!.add(payment);
//     }
//     return grouped;
//   }

//   void _updateSearch(String query) {
//     setState(() {
//       _searchQuery = query.toLowerCase();
//       _filteredPayments = _payments.where((payment) {
//         final name = (payment['Name'] ?? '').toString().toLowerCase();
//         final email = (payment['Email'] ?? '').toString().toLowerCase();
//         final method = (payment['payment_method'] ?? '').toString().toLowerCase();
//         final phone = (payment['Phone'] ?? '').toString().toLowerCase();
//         final userId = payment['user_id'].toString();
//         return name.contains(_searchQuery) ||
//             email.contains(_searchQuery) ||
//             method.contains(_searchQuery) ||
//             phone.contains(_searchQuery) ||
//             userId.contains(_searchQuery);
//       }).toList();
      
//       // Reset expanded states for filtered results
//       final groupedPayments = _getGroupedPayments(_filteredPayments);
//       for (var entry in groupedPayments.entries) {
//         _expandedStates[entry.key] = false;
//       }
//     });
//   }

//   void _toggleExpanded(int userId) {
//     setState(() {
//       _expandedStates[userId] = !(_expandedStates[userId] ?? false);
//     });
//   }

//   String formatDate(String? dateStr) {
//     if (dateStr == null) return '';
//     try {
//       final date = DateTime.parse(dateStr);
//       return DateFormat('dd MMM yyyy, hh:mm a').format(date);
//     } catch (_) {
//       return dateStr;
//     }
//   }

//   String getPaymentMethodIcon(String? method) {
//     if (method == null) return '💰';
//     if (method.toLowerCase().contains('card')) return '💳';
//     if (method.toLowerCase().contains('upi')) return '📱';
//     if (method.toLowerCase().contains('net')) return '🏦';
//     return '💰';
//   }

//   Color getPaymentMethodColor(String? method) {
//     if (method == null) return const Color(0xFF4A3B94);
//     if (method.toLowerCase().contains('card')) return const Color(0xFF2E7D32);
//     if (method.toLowerCase().contains('upi')) return const Color(0xFF1565C0);
//     if (method.toLowerCase().contains('net')) return const Color(0xFFED6C02);
//     return const Color(0xFF4A3B94);
//   }

//   Color getStatusColor(String? status) {
//     if (status == null) return Colors.grey;
//     switch (status.toLowerCase()) {
//       case 'success':
//       case 'completed':
//       case 'paid':
//         return const Color(0xFF2E7D32);
//       case 'pending':
//         return const Color(0xFFED6C02);
//       case 'failed':
//       case 'rejected':
//         return const Color(0xFFC62828);
//       default:
//         return Colors.grey;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final groupedPayments = _getGroupedPayments(_filteredPayments);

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
//               child: const Icon(Icons.payments, color: Colors.white, size: 24),
//             ),
//             const SizedBox(width: 12),
//             const Text(
//               'Payment History',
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
//               onPressed: fetchPaymentHistory,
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
//         child: _loading
//             ? const Center(child: CircularProgressIndicator(color: Colors.white))
//             : _error != null
//                 ? Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.all(20),
//                           decoration: BoxDecoration(
//                             color: Colors.white.withOpacity(0.1),
//                             shape: BoxShape.circle,
//                           ),
//                           child: const Icon(
//                             Icons.error_outline,
//                             size: 60,
//                             color: Colors.white,
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                         Text(
//                           _error!,
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 16,
//                           ),
//                           textAlign: TextAlign.center,
//                         ),
//                         const SizedBox(height: 16),
//                         ElevatedButton.icon(
//                           onPressed: fetchPaymentHistory,
//                           icon: const Icon(Icons.refresh),
//                           label: const Text('Retry'),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color(0xFF4A3B94),
//                             foregroundColor: Colors.white,
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 24,
//                               vertical: 12,
//                             ),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                 : SafeArea(
//                     child: Column(
//                       children: [
//                         // Search Bar
//                         Padding(
//                           padding: const EdgeInsets.all(16),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(15),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black.withOpacity(0.1),
//                                   blurRadius: 10,
//                                   offset: const Offset(0, 5),
//                                 ),
//                               ],
//                             ),
//                             child: TextField(
//                               onChanged: _updateSearch,
//                               decoration: InputDecoration(
//                                 hintText: 'Search by client name, email, phone...',
//                                 hintStyle: TextStyle(color: Colors.grey[400]),
//                                 prefixIcon: const Icon(
//                                   Icons.search,
//                                   color: Color(0xFF4A3B94),
//                                 ),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(15),
//                                   borderSide: BorderSide.none,
//                                 ),
//                                 filled: true,
//                                 fillColor: Colors.white,
//                                 contentPadding: const EdgeInsets.symmetric(
//                                   horizontal: 20,
//                                   vertical: 16,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),

//                         // Stats Summary
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 16),
//                           child: Row(
//                             children: [
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 12,
//                                   vertical: 6,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: Colors.white.withOpacity(0.2),
//                                   borderRadius: BorderRadius.circular(20),
//                                 ),
//                                 child: Text(
//                                   '${groupedPayments.length} Clients • ${_filteredPayments.length} Payments',
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 13,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(height: 16),

//                         // Payment List
//                         Expanded(
//                           child: _filteredPayments.isEmpty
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
//                                         child: Icon(
//                                           _searchQuery.isNotEmpty
//                                               ? Icons.search_off
//                                               : Icons.payment_outlined,
//                                           size: 60,
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 20),
//                                       Text(
//                                         _searchQuery.isNotEmpty
//                                             ? 'No matching payments found'
//                                             : 'No payment history found',
//                                         style: const TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 20,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 8),
//                                       Text(
//                                         _searchQuery.isNotEmpty
//                                             ? 'Try adjusting your search'
//                                             : 'Your payment transactions will appear here',
//                                         style: TextStyle(
//                                           color: Colors.white.withOpacity(0.7),
//                                           fontSize: 16,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 )
//                               : RefreshIndicator(
//                                   onRefresh: fetchPaymentHistory,
//                                   color: const Color(0xFF4A3B94),
//                                   child: ListView.builder(
//                                     padding: const EdgeInsets.all(16),
//                                     itemCount: groupedPayments.length,
//                                     itemBuilder: (context, index) {
//                                       final entry = groupedPayments.entries.elementAt(index);
//                                       final userId = entry.key;
//                                       final userPayments = entry.value;
//                                       final isExpanded = _expandedStates[userId] ?? false;

//                                       // Calculate total amount
//                                       double totalAmount = 0;
//                                       for (var p in userPayments) {
//                                         double amt = 0;
//                                         if (p['amount'] is int) {
//                                           amt = (p['amount'] as int).toDouble();
//                                         } else if (p['amount'] is double) {
//                                           amt = p['amount'];
//                                         } else if (p['amount'] is String) {
//                                           amt = double.tryParse(p['amount']) ?? 0;
//                                         }
//                                         totalAmount += amt;
//                                       }

//                                       return FadeTransition(
//                                         opacity: _animationController,
//                                         child: SlideTransition(
//                                           position: Tween<Offset>(
//                                             begin: const Offset(0, 0.2),
//                                             end: Offset.zero,
//                                           ).animate(
//                                             CurvedAnimation(
//                                               parent: _animationController,
//                                               curve: Interval(
//                                                 (index * 0.05).clamp(0.0, 0.8),
//                                                 1.0,
//                                               ),
//                                             ),
//                                           ),
//                                           child: _buildExpandablePaymentCard(
//                                             userId,
//                                             userPayments,
//                                             totalAmount,
//                                             isExpanded,
//                                           ),
//                                         ),
//                                       );
//                                     },
//                                   ),
//                                 ),
//                         ),
//                       ],
//                     ),
//                   ),
//       ),
//     );
//   }

//   Widget _buildExpandablePaymentCard(
//     int userId,
//     List<dynamic> payments,
//     double totalAmount,
//     bool isExpanded,
//   ) {
//     final firstPayment = payments.first;
//     final clientName = firstPayment['Name'] ?? 'Unknown Client';
//     final clientEmail = firstPayment['Email'] ?? '';
//     final clientPhone = firstPayment['Phone'] ?? '';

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
//           // Header - Clickable to expand/collapse
//           InkWell(
//             onTap: () => _toggleExpanded(userId),
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
//             child: Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFF8F9FA),
//                 borderRadius: const BorderRadius.vertical(
//                   top: Radius.circular(20),
//                 ),
//                 border: Border(
//                   bottom: BorderSide(
//                     color: Colors.grey.withOpacity(isExpanded ? 0.2 : 0),
//                   ),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   // Client Avatar
//                   Container(
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         color: const Color(0xFF4A3B94),
//                         width: 2,
//                       ),
//                     ),
//                     child: CircleAvatar(
//                       radius: 28,
//                       backgroundColor: const Color(0xFF4A3B94).withOpacity(0.1),
//                       child: Text(
//                         clientName.isNotEmpty ? clientName[0].toUpperCase() : 'C',
//                         style: const TextStyle(
//                           color: Color(0xFF4A3B94),
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   // Client Details
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           clientName,
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: Color(0xFF1A1A3D),
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           'Client ID: #$userId',
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Colors.grey[600],
//                           ),
//                         ),
//                         if (clientEmail.isNotEmpty)
//                           Text(
//                             clientEmail,
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Colors.grey[500],
//                             ),
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                       ],
//                     ),
//                   ),
//                   // Total Amount & Expand Icon
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       const Text(
//                         'Total Received',
//                         style: TextStyle(
//                           fontSize: 11,
//                           color: Colors.grey,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         '₹${totalAmount.toStringAsFixed(2)}',
//                         style: const TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF2E7D32),
//                         ),
//                       ),
//                       Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Text(
//                             '${payments.length} ${payments.length == 1 ? 'payment' : 'payments'}',
//                             style: TextStyle(
//                               fontSize: 11,
//                               color: Colors.grey[500],
//                             ),
//                           ),
//                           const SizedBox(width: 8),
//                           Icon(
//                             isExpanded 
//                               ? Icons.keyboard_arrow_up 
//                               : Icons.keyboard_arrow_down,
//                             color: const Color(0xFF4A3B94),
//                             size: 20,
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // Expanded Payment Details
//           if (isExpanded)
//             ListView.separated(
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               padding: const EdgeInsets.all(16),
//               itemCount: payments.length,
//               separatorBuilder: (context, index) => const Divider(
//                 height: 24,
//                 indent: 16,
//                 endIndent: 16,
//               ),
//               itemBuilder: (context, index) {
//                 final payment = payments[index];
                
//                 // Safe amount conversion
//                 String amountStr = '';
//                 double amountValue = 0;
//                 if (payment['amount'] is int) {
//                   amountValue = (payment['amount'] as int).toDouble();
//                   amountStr = amountValue.toStringAsFixed(2);
//                 } else if (payment['amount'] is double) {
//                   amountValue = payment['amount'];
//                   amountStr = amountValue.toStringAsFixed(2);
//                 } else if (payment['amount'] is String) {
//                   amountValue = double.tryParse(payment['amount']) ?? 0;
//                   amountStr = amountValue.toStringAsFixed(2);
//                 }
                
//                 final method = payment['payment_method'] ?? 'Unknown';
//                 final date = formatDate(payment['payment_date']);
//                 final phone = payment['Phone'] ?? '';
//                 final status = payment['status'] ?? 'Completed';
//                 final statusColor = getStatusColor(status);

//                 return Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Payment Method Icon
//                     Container(
//                       padding: const EdgeInsets.all(10),
//                       decoration: BoxDecoration(
//                         color: getPaymentMethodColor(method).withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Text(
//                         getPaymentMethodIcon(method),
//                         style: const TextStyle(fontSize: 20),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     // Payment Details
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               Text(
//                                 '₹$amountStr',
//                                 style: const TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.bold,
//                                   color: Color(0xFF1A1A3D),
//                                 ),
//                               ),
//                               const SizedBox(width: 8),
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 8,
//                                   vertical: 2,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: getPaymentMethodColor(method).withOpacity(0.1),
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 child: Text(
//                                   method,
//                                   style: TextStyle(
//                                     fontSize: 10,
//                                     color: getPaymentMethodColor(method),
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 8),
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 8,
//                                   vertical: 2,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: statusColor.withOpacity(0.1),
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 child: Text(
//                                   status,
//                                   style: TextStyle(
//                                     fontSize: 10,
//                                     color: statusColor,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             date,
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Colors.grey[600],
//                             ),
//                           ),
//                           if (phone.isNotEmpty)
//                             Padding(
//                               padding: const EdgeInsets.only(top: 4),
//                               child: Row(
//                                 children: [
//                                   const Icon(
//                                     Icons.phone,
//                                     size: 12,
//                                     color: Colors.grey,
//                                   ),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     phone,
//                                     style: TextStyle(
//                                       fontSize: 11,
//                                       color: Colors.grey[700],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 );
//               },
//             ),
//         ],
//       ),
//     );
//   }
// }



import 'package:advocatebooking/user/login.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:intl/intl.dart';

class PaymentHistoryPageadv extends StatefulWidget {
  @override
  _PaymentHistoryPageadvState createState() => _PaymentHistoryPageadvState();
}

class _PaymentHistoryPageadvState extends State<PaymentHistoryPageadv>
    with SingleTickerProviderStateMixin {
  final Dio _dio = Dio();
  List<dynamic> _payments = [];
  List<dynamic> _filteredPayments = [];
  bool _loading = true;
  String? _error;
  String _searchQuery = '';
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  final Map<int, bool> _expandedStates = {};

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
    fetchPaymentHistory();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> fetchPaymentHistory() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final response = await _dio.get('$baseurl/PaymentApiadv/$loginid');
      if (response.statusCode == 200) {
        setState(() {
          _payments = response.data;
          _filteredPayments = response.data;
          _loading = false;
          final groupedPayments = _getGroupedPayments(_filteredPayments);
          for (var entry in groupedPayments.entries) {
            _expandedStates[entry.key] = false;
          }
        });
        _animationController.forward();
      } else {
        setState(() {
          _error = 'Failed to load payments: ${response.statusCode}';
          _loading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Error: $e';
        _loading = false;
      });
    }
  }

  Map<int, List<dynamic>> _getGroupedPayments(List<dynamic> payments) {
    Map<int, List<dynamic>> grouped = {};
    for (var payment in payments) {
      int userId;
      if (payment['user_id'] is String) {
        userId = int.tryParse(payment['user_id']) ?? 0;
      } else if (payment['user_id'] is int) {
        userId = payment['user_id'];
      } else {
        userId = 0;
      }
      if (!grouped.containsKey(userId)) {
        grouped[userId] = [];
      }
      grouped[userId]!.add(payment);
    }
    return grouped;
  }

  void _updateSearch(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
      _filteredPayments = _payments.where((payment) {
        final name = (payment['Name'] ?? '').toString().toLowerCase();
        final email = (payment['Email'] ?? '').toString().toLowerCase();
        final method = (payment['payment_method'] ?? '').toString().toLowerCase();
        final phone = (payment['Phone'] ?? '').toString().toLowerCase();
        final userId = payment['user_id'].toString();
        return name.contains(_searchQuery) ||
            email.contains(_searchQuery) ||
            method.contains(_searchQuery) ||
            phone.contains(_searchQuery) ||
            userId.contains(_searchQuery);
      }).toList();
      final groupedPayments = _getGroupedPayments(_filteredPayments);
      for (var entry in groupedPayments.entries) {
        _expandedStates[entry.key] = false;
      }
    });
  }

  void _toggleExpanded(int userId) {
    setState(() {
      _expandedStates[userId] = !(_expandedStates[userId] ?? false);
    });
  }

  String formatDate(String? dateStr) {
    if (dateStr == null) return '';
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('dd MMM yyyy, hh:mm a').format(date);
    } catch (_) {
      return dateStr;
    }
  }

  IconData getPaymentMethodIcon(String? method) {
    if (method == null) return Icons.payments_outlined;
    if (method.toLowerCase().contains('card')) return Icons.credit_card;
    if (method.toLowerCase().contains('upi')) return Icons.phone_android;
    if (method.toLowerCase().contains('net')) return Icons.account_balance;
    return Icons.payments_outlined;
  }

  Color getPaymentMethodColor(String? method) {
    if (method == null) return accentBlue;
    if (method.toLowerCase().contains('card')) return const Color(0xFF2E7D32);
    if (method.toLowerCase().contains('upi')) return const Color(0xFF1565C0);
    if (method.toLowerCase().contains('net')) return const Color(0xFFED6C02);
    return accentBlue;
  }

  Color getStatusColor(String? status) {
    if (status == null) return Colors.grey;
    switch (status.toLowerCase()) {
      case 'success':
      case 'completed':
      case 'paid':
        return const Color(0xFF2E7D32);
      case 'pending':
        return const Color(0xFFED6C02);
      case 'failed':
      case 'rejected':
        return const Color(0xFFC62828);
      default:
        return Colors.grey;
    }
  }

  double _parseAmount(dynamic amount) {
    if (amount is int) return amount.toDouble();
    if (amount is double) return amount;
    if (amount is String) return double.tryParse(amount) ?? 0;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final groupedPayments = _getGroupedPayments(_filteredPayments);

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
          'Payment History',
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
            onPressed: fetchPaymentHistory,
            icon: const Icon(Icons.refresh, color: Colors.white, size: 22),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: primaryBlue))
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, size: 60, color: borderColor),
                      const SizedBox(height: 16),
                      Text(_error!,
                          style: const TextStyle(color: labelColor),
                          textAlign: TextAlign.center),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: fetchPaymentHistory,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Retry'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryBlue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ],
                  ),
                )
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
                                  'Payments',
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
                                    '${groupedPayments.length} Clients',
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
                                hintText:
                                    'Search by client name, email, phone...',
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

                      // ── STATS BAR ──
                      Container(
                        color: lightBlue,
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                        child: Text(
                          '${_filteredPayments.length} Payment${_filteredPayments.length == 1 ? '' : 's'} · ${groupedPayments.length} Client${groupedPayments.length == 1 ? '' : 's'}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: primaryBlue,
                          ),
                        ),
                      ),

                      // ── LIST ──
                      Expanded(
                        child: _filteredPayments.isEmpty
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      _searchQuery.isNotEmpty
                                          ? Icons.search_off
                                          : Icons.payment_outlined,
                                      size: 64,
                                      color: borderColor,
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      _searchQuery.isNotEmpty
                                          ? 'No matching payments found'
                                          : 'No payment history found',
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
                                          : 'Your payment transactions will appear here',
                                      style: const TextStyle(
                                          fontSize: 13, color: Colors.grey),
                                    ),
                                  ],
                                ),
                              )
                            : RefreshIndicator(
                                onRefresh: fetchPaymentHistory,
                                color: primaryBlue,
                                child: ListView.builder(
                                  padding:
                                      const EdgeInsets.fromLTRB(16, 12, 16, 24),
                                  itemCount: groupedPayments.length,
                                  itemBuilder: (context, index) {
                                    final entry =
                                        groupedPayments.entries.elementAt(index);
                                    final userId = entry.key;
                                    final userPayments = entry.value;
                                    final isExpanded =
                                        _expandedStates[userId] ?? false;

                                    double totalAmount = 0;
                                    for (var p in userPayments) {
                                      totalAmount += _parseAmount(p['amount']);
                                    }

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
                                      child: _buildPaymentCard(
                                        userId,
                                        userPayments,
                                        totalAmount,
                                        isExpanded,
                                      ),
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

  Widget _buildPaymentCard(
    int userId,
    List<dynamic> payments,
    double totalAmount,
    bool isExpanded,
  ) {
    final firstPayment = payments.first;
    final clientName = firstPayment['Name'] ?? 'Unknown Client';
    final clientEmail = firstPayment['Email'] ?? '';
    final method = firstPayment['payment_method'];
    final status = firstPayment['status'] ?? 'Paid';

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
      child: Column(
        children: [
          // ── MAIN CONTENT ──
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                // Top row: Avatar + Name + method badge
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: lightBlue,
                      child: Text(
                        clientName.isNotEmpty
                            ? clientName[0].toUpperCase()
                            : 'C',
                        style: const TextStyle(
                          color: primaryBlue,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  clientName,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1A202C),
                                  ),
                                ),
                              ),
                              // Payment method badge
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: getPaymentMethodColor(method)
                                      .withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: getPaymentMethodColor(method)
                                        .withOpacity(0.3),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      getPaymentMethodIcon(method),
                                      size: 12,
                                      color: getPaymentMethodColor(method),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      method ?? 'Cash',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: getPaymentMethodColor(method),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          if (clientEmail.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              clientEmail,
                              style: const TextStyle(
                                  fontSize: 12, color: labelColor),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                          if (firstPayment['payment_date'] != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              formatDate(firstPayment['payment_date']),
                              style: const TextStyle(
                                  fontSize: 12, color: labelColor),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),

                // ── DIVIDER ──
                const SizedBox(height: 12),
                const Divider(height: 1, color: borderColor),
                const SizedBox(height: 10),

                // ── FEE ROW ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Consultation Fee',
                          style: TextStyle(fontSize: 12, color: labelColor),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '₹${totalAmount.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF2E7D32),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '₹${totalAmount.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1A202C),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          status,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: getStatusColor(status),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // ── VIEW RECEIPT LINK ──
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () => _toggleExpanded(userId),
                    child: Text(
                      isExpanded ? 'Hide Details ▲' : 'View Receipt ▼',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: accentBlue,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── EXPANDED PAYMENT DETAILS ──
          if (isExpanded) ...[
            const Divider(height: 1, color: borderColor),
            Container(
              decoration: BoxDecoration(
                color: sectionBg,
                borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(12)),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(14),
                itemCount: payments.length,
                separatorBuilder: (_, __) =>
                    const Divider(height: 16, color: borderColor),
                itemBuilder: (context, index) {
                  final payment = payments[index];
                  final amountValue = _parseAmount(payment['amount']);
                  final pMethod = payment['payment_method'] ?? 'Unknown';
                  final date = formatDate(payment['payment_date']);
                  final phone = payment['Phone'] ?? '';
                  final pStatus = payment['status'] ?? 'Completed';

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color:
                              getPaymentMethodColor(pMethod).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          getPaymentMethodIcon(pMethod),
                          color: getPaymentMethodColor(pMethod),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  '₹${amountValue.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1A202C),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color:
                                        getStatusColor(pStatus).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    pStatus,
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: getStatusColor(pStatus),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              pMethod,
                              style: TextStyle(
                                fontSize: 12,
                                color: getPaymentMethodColor(pMethod),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            if (date.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(date,
                                  style: const TextStyle(
                                      fontSize: 11, color: labelColor)),
                            ],
                            if (phone.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  const Icon(Icons.phone,
                                      size: 11, color: labelColor),
                                  const SizedBox(width: 4),
                                  Text(phone,
                                      style: const TextStyle(
                                          fontSize: 11, color: labelColor)),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
} 