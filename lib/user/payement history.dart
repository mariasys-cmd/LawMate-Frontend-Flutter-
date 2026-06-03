// import 'package:advocatebooking/user/login.dart';
// import 'package:advocatebooking/user/registration.dart';
// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:intl/intl.dart';

// class PaymentHistoryPage extends StatefulWidget {
//   const PaymentHistoryPage({Key? key}) : super(key: key);

//   @override
//   State<PaymentHistoryPage> createState() => _PaymentHistoryPageState();
// }

// class _PaymentHistoryPageState extends State<PaymentHistoryPage> with SingleTickerProviderStateMixin {
//   bool _isLoading = true;
//   List<dynamic> _payments = [];
//   List<dynamic> _filteredPayments = [];
//   String _searchQuery = '';
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
  
//   // Track expanded states for each advocate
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
//     try {
//       final response = await dio.get("$baseurl/PaymentApi/$loginid");
//       print(response.data);
//       setState(() {
//         _payments = response.data;
//         _filteredPayments = response.data;
//         _isLoading = false;
        
//         // Initialize expanded states
//         final groupedPayments = _getGroupedPayments(_filteredPayments);
//         for (var entry in groupedPayments.entries) {
//           _expandedStates[entry.key] = false; // All collapsed by default
//         }
//       });
//       _animationController.forward();
//     } on DioException catch (e) {
//       setState(() => _isLoading = false);
//       String error = e.response?.data["error"]?.toString() ?? "Failed to load history";
//       _showErrorSnackBar(error);
//     } catch (e) {
//       setState(() => _isLoading = false);
//       _showErrorSnackBar("Something went wrong");
//     }
//   }

//   Map<int, List<dynamic>> _getGroupedPayments(List<dynamic> payments) {
//     Map<int, List<dynamic>> groupedPayments = {};
//     for (var payment in payments) {
//       final adId = int.tryParse(payment['ad_id'].toString()) ?? 0;
//       if (!groupedPayments.containsKey(adId)) {
//         groupedPayments[adId] = [];
//       }
//       groupedPayments[adId]!.add(payment);
//     }
//     return groupedPayments;
//   }

//   void _showErrorSnackBar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: Colors.red,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//       ),
//     );
//   }

//   void _updateSearch(String query) {
//     setState(() {
//       _searchQuery = query.toLowerCase();
//       _filteredPayments = _payments.where((payment) {
//         final name = (payment['Name'] ?? '').toString().toLowerCase();
//         final email = (payment['Email'] ?? '').toString().toLowerCase();
//         final method = (payment['payment_method'] ?? '').toString().toLowerCase();
//         final adId = payment['ad_id'].toString();
//         return name.contains(_searchQuery) ||
//             email.contains(_searchQuery) ||
//             method.contains(_searchQuery) ||
//             adId.contains(_searchQuery);
//       }).toList();
      
//       // Reset expanded states for filtered results
//       final groupedPayments = _getGroupedPayments(_filteredPayments);
//       for (var entry in groupedPayments.entries) {
//         _expandedStates[entry.key] = false;
//       }
//     });
//   }

//   void _toggleExpanded(int adId) {
//     setState(() {
//       _expandedStates[adId] = !(_expandedStates[adId] ?? false);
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
//               child: const Icon(Icons.history, color: Colors.white, size: 24),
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
//         child: _isLoading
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
//                             hintText: 'Search by name, email, payment method...',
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

//                     // Stats Summary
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
//                               '${groupedPayments.length} Advocates • ${_filteredPayments.length} Payments',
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

//                     // Payment List - Expandable Cards
//                     Expanded(
//                       child: _filteredPayments.isEmpty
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
//                                           : Icons.payment_outlined,
//                                       size: 60,
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 20),
//                                   Text(
//                                     _searchQuery.isNotEmpty
//                                         ? 'No matching payments found'
//                                         : 'No payment history found',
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
//                                         : 'Your payment transactions will appear here',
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
//                               itemCount: groupedPayments.length,
//                               itemBuilder: (context, index) {
//                                 final entry = groupedPayments.entries.elementAt(index);
//                                 final adId = entry.key;
//                                 final payments = entry.value;
//                                 final isExpanded = _expandedStates[adId] ?? false;

//                                 // Calculate total amount
//                                 final totalAmount = payments.fold<double>(
//                                   0,
//                                   (sum, p) => sum + (double.tryParse(p['amount']?.toString() ?? '0') ?? 0),
//                                 );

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
//                                     child: _buildExpandablePaymentCard(
//                                       adId, 
//                                       payments, 
//                                       totalAmount, 
//                                       isExpanded,
//                                     ),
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

//   Widget _buildExpandablePaymentCard(
//     int adId, 
//     List<dynamic> payments, 
//     double totalAmount,
//     bool isExpanded,
//   ) {
//     final firstPayment = payments.first;
//     final advocateName = firstPayment['Name'] ?? 'Unknown Advocate';
//     final advocateEmail = firstPayment['Email'] ?? '';
//     final advocatePhone = firstPayment['Phone'] ?? '';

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
//             onTap: () => _toggleExpanded(adId),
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
//                   // Advocate Avatar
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
//                         advocateName.isNotEmpty ? advocateName[0].toUpperCase() : 'A',
//                         style: const TextStyle(
//                           color: Color(0xFF4A3B94),
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   // Advocate Details
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           advocateName,
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: Color(0xFF1A1A3D),
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           'Advocate ID: #$adId',
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Colors.grey[600],
//                           ),
//                         ),
//                         if (advocateEmail.isNotEmpty)
//                           Text(
//                             advocateEmail,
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
//                         'Total Paid',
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
//                 final amount = double.tryParse(payment['amount']?.toString() ?? '0') ?? 0;
//                 final method = payment['payment_method'] ?? 'Unknown';
//                 final date = formatDate(payment['payment_date']);
//                 final phone = payment['Phone'] ?? '';

//                 return Row(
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
//                                 '₹${amount.toStringAsFixed(2)}',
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
//                         ],
//                       ),
//                     ),
//                     // Phone Number
//                     if (phone.isNotEmpty)
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 8,
//                           vertical: 4,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.grey.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Icon(
//                               Icons.phone,
//                               size: 12,
//                               color: Colors.grey,
//                             ),
//                             const SizedBox(width: 4),
//                             Text(
//                               phone,
//                               style: TextStyle(
//                                 fontSize: 11,
//                                 color: Colors.grey[700],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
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

class PaymentHistoryPage extends StatefulWidget {
  const PaymentHistoryPage({Key? key}) : super(key: key);

  @override
  State<PaymentHistoryPage> createState() => _PaymentHistoryPageState();
}

class _PaymentHistoryPageState extends State<PaymentHistoryPage>
    with SingleTickerProviderStateMixin {
  bool _isLoading = true;
  List<dynamic> _payments = [];
  List<dynamic> _filteredPayments = [];
  String _searchQuery = '';
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  final Map<int, bool> _expandedStates = {};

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
    fetchPaymentHistory();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> fetchPaymentHistory() async {
    try {
      final response = await dio.get("$baseurl/PaymentApi/$loginid");
      print(response.data);
      setState(() {
        _payments = response.data;
        _filteredPayments = response.data;
        _isLoading = false;
        final grouped = _getGroupedPayments(_filteredPayments);
        for (var entry in grouped.entries) {
          _expandedStates[entry.key] = false;
        }
      });
      _animationController.forward();
    } on DioException catch (e) {
      setState(() => _isLoading = false);
      String error = e.response?.data["error"]?.toString() ?? "Failed to load history";
      _showError(error);
    } catch (e) {
      setState(() => _isLoading = false);
      _showError("Something went wrong");
    }
  }

  Map<int, List<dynamic>> _getGroupedPayments(List<dynamic> payments) {
    Map<int, List<dynamic>> grouped = {};
    for (var payment in payments) {
      final adId = int.tryParse(payment['ad_id'].toString()) ?? 0;
      grouped.putIfAbsent(adId, () => []).add(payment);
    }
    return grouped;
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: Colors.red,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  void _updateSearch(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
      _filteredPayments = _payments.where((p) {
        final name   = (p['Name']           ?? '').toString().toLowerCase();
        final email  = (p['Email']          ?? '').toString().toLowerCase();
        final method = (p['payment_method'] ?? '').toString().toLowerCase();
        final adId   =  p['ad_id'].toString();
        return name.contains(_searchQuery)   ||
               email.contains(_searchQuery)  ||
               method.contains(_searchQuery) ||
               adId.contains(_searchQuery);
      }).toList();
      final grouped = _getGroupedPayments(_filteredPayments);
      for (var entry in grouped.entries) {
        _expandedStates[entry.key] = false;
      }
    });
  }

  void _toggleExpanded(int adId) {
    setState(() => _expandedStates[adId] = !(_expandedStates[adId] ?? false));
  }

  String formatDate(String? dateStr) {
    if (dateStr == null) return '';
    try {
      return DateFormat('dd MMM yyyy, hh:mm a').format(DateTime.parse(dateStr));
    } catch (_) { return dateStr; }
  }

  Color _methodColor(String? method) {
    if (method == null) return accentBlue;
    if (method.toLowerCase().contains('card')) return const Color(0xFF2E7D32);
    if (method.toLowerCase().contains('upi'))  return accentBlue;
    if (method.toLowerCase().contains('net'))  return const Color(0xFFED6C02);
    return primaryBlue;
  }

  IconData _methodIcon(String? method) {
    if (method == null) return Icons.payments_outlined;
    if (method.toLowerCase().contains('card')) return Icons.credit_card;
    if (method.toLowerCase().contains('upi'))  return Icons.qr_code_scanner;
    if (method.toLowerCase().contains('net'))  return Icons.account_balance_outlined;
    return Icons.payments_outlined;
  }

  // ── BUILD ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final groupedPayments = _getGroupedPayments(_filteredPayments);
    final totalPaid = _filteredPayments.fold<double>(
      0, (sum, p) => sum + (double.tryParse(p['amount']?.toString() ?? '0') ?? 0));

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
      body: _isLoading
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
                              'Payment History',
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
                                '${_filteredPayments.length} Payments',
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
                                'Search by name, email, payment method...',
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
                    child: Row(
                      children: [
                        const Icon(Icons.people_outline,
                            size: 14, color: primaryBlue),
                        const SizedBox(width: 4),
                        Text(
                          '${groupedPayments.length} Advocate${groupedPayments.length == 1 ? '' : 's'}',
                          style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: primaryBlue),
                        ),
                        const SizedBox(width: 14),
                        const Icon(Icons.payments_outlined,
                            size: 14, color: primaryBlue),
                        const SizedBox(width: 4),
                        Text(
                          '${_filteredPayments.length} Transactions',
                          style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: primaryBlue),
                        ),
                        const Spacer(),
                        Text(
                          '₹${totalPaid.toStringAsFixed(2)} Total',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF2E7D32),
                          ),
                        ),
                      ],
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
                                      ? 'No matching payments'
                                      : 'No payment history yet',
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: labelColor),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  _searchQuery.isNotEmpty
                                      ? 'Try adjusting your search'
                                      : 'Your transactions will appear here',
                                  style: const TextStyle(
                                      fontSize: 13, color: Colors.grey),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                            itemCount: groupedPayments.length,
                            itemBuilder: (context, index) {
                              final entry =
                                  groupedPayments.entries.elementAt(index);
                              final adId = entry.key;
                              final payments = entry.value;
                              final isExpanded =
                                  _expandedStates[adId] ?? false;
                              final totalAmount = payments.fold<double>(
                                0,
                                (sum, p) =>
                                    sum +
                                    (double.tryParse(
                                            p['amount']?.toString() ?? '0') ??
                                        0),
                              );
                              return SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0, 0.15),
                                  end: Offset.zero,
                                ).animate(CurvedAnimation(
                                  parent: _animationController,
                                  curve: Interval(
                                      (index * 0.05).clamp(0.0, 0.8), 1.0),
                                )),
                                child: _buildPaymentCard(
                                    adId, payments, totalAmount, isExpanded),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
    );
  }

  // ── PAYMENT CARD ───────────────────────────────────────────────────────────
  Widget _buildPaymentCard(
    int adId,
    List<dynamic> payments,
    double totalAmount,
    bool isExpanded,
  ) {
    final first = payments.first;
    final advocateName = first['Name']  ?? 'Unknown Advocate';
    final advocateEmail = first['Email'] ?? '';
    final initial = advocateName.isNotEmpty
        ? advocateName[0].toUpperCase()
        : 'A';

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
          // ── HEADER (tap to expand) ──
          InkWell(
            onTap: () => _toggleExpanded(adId),
            borderRadius: isExpanded
                ? const BorderRadius.vertical(top: Radius.circular(12))
                : BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  // Avatar
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: lightBlue,
                    child: Text(
                      initial,
                      style: const TextStyle(
                        color: primaryBlue,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Name + email + payment method badge
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          advocateName,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A202C),
                          ),
                        ),
                        if (advocateEmail.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            advocateEmail,
                            style: const TextStyle(
                                fontSize: 11, color: labelColor),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            _methodBadge(
                                first['payment_method'] ?? 'Unknown'),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Total + count + chevron
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text('Total Paid',
                          style:
                              TextStyle(fontSize: 10, color: Colors.grey)),
                      const SizedBox(height: 2),
                      Text(
                        '₹${totalAmount.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${payments.length} ${payments.length == 1 ? 'payment' : 'payments'}',
                            style: const TextStyle(
                                fontSize: 10, color: Colors.grey),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            isExpanded
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            color: accentBlue,
                            size: 18,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // ── EXPANDED DETAIL ROWS ──
          if (isExpanded) ...[
            const Divider(height: 1, color: borderColor),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
              itemCount: payments.length,
              separatorBuilder: (_, __) =>
                  const Divider(height: 16, color: borderColor),
              itemBuilder: (context, index) {
                final p = payments[index];
                final amount =
                    double.tryParse(p['amount']?.toString() ?? '0') ?? 0;
                final method = p['payment_method'] ?? 'Unknown';
                final date = formatDate(p['payment_date']);
                final phone = p['Phone'] ?? '';
                final mColor = _methodColor(method);
                final mIcon  = _methodIcon(method);

                return Row(
                  children: [
                    // Method icon box
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: mColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(mIcon, size: 17, color: mColor),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                '₹${amount.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1A202C),
                                ),
                              ),
                              const SizedBox(width: 8),
                              _methodBadge(method),
                            ],
                          ),
                          if (date.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(date,
                                style: const TextStyle(
                                    fontSize: 11, color: labelColor)),
                          ],
                        ],
                      ),
                    ),
                    // Paid badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E7D32).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: const Color(0xFF2E7D32).withOpacity(0.3)),
                      ),
                      child: const Text(
                        'Paid',
                        style: TextStyle(
                          color: Color(0xFF2E7D32),
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _methodBadge(String method) {
    final color = _methodColor(method);
    final icon  = _methodIcon(method);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 10, color: color),
          const SizedBox(width: 4),
          Text(
            method,
            style: TextStyle(
                color: color, fontSize: 10, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}