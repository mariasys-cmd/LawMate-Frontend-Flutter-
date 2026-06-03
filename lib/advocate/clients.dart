// import 'package:advocatebooking/user/registration.dart';
// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:advocatebooking/user/login.dart';

// class ViewClientsPage extends StatefulWidget {
//   const ViewClientsPage({Key? key}) : super(key: key);

//   @override
//   State<ViewClientsPage> createState() => _ViewClientsPageState();
// }

// class _ViewClientsPageState extends State<ViewClientsPage> with SingleTickerProviderStateMixin {
//   List<dynamic> clients = [];
//   List<dynamic> filteredClients = [];
//   bool isLoading = true;
//   final Dio dio = Dio();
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
//     fetchClients();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   Future<void> fetchClients() async {
//     try {
//       final response = await dio.get('$baseurl/ViewClients/$loginid');

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         print(response.data);
//         setState(() {
//           clients = response.data;
//           filteredClients = response.data;
//           isLoading = false;
//         });
//         _animationController.forward();
//       } else {
//         showError('Failed to load clients.');
//       }
//     } catch (e) {
//       print('Error: $e');
//       showError('Something went wrong.');
//     }
//   }

//   void _filterClients(String query) {
//     setState(() {
//       _searchQuery = query.toLowerCase();
//       if (_searchQuery.isEmpty) {
//         filteredClients = clients;
//       } else {
//         filteredClients = clients.where((client) {
//           final name = client['user_Name']?.toLowerCase() ?? '';
//           final email = client['user_Email']?.toLowerCase() ?? '';
//           final caseType = client['case_Casetype']?.toLowerCase() ?? '';
//           return name.contains(_searchQuery) ||
//               email.contains(_searchQuery) ||
//               caseType.contains(_searchQuery);
//         }).toList();
//       }
//     });
//   }

//   void showError(String message) {
//     setState(() => isLoading = false);
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: Colors.red,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//       ),
//     );
//   }

//   Future<void> _makePhoneCall(String phoneNumber) async {
//     final Uri phoneUri = Uri.parse('tel:$phoneNumber');
//     try {
//       if (await canLaunchUrl(phoneUri)) {
//         await launchUrl(phoneUri);
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Could not make phone call'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }

//   Future<void> _sendEmail(String email) async {
//     final Uri emailUri = Uri.parse('mailto:$email');
//     try {
//       if (await canLaunchUrl(emailUri)) {
//         await launchUrl(emailUri);
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Could not open email app'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }

//   Color _getCaseTypeColor(String caseType) {
//     switch (caseType.toLowerCase()) {
//       case 'criminal case':
//         return Colors.red;
//       case 'divorce case':
//         return Colors.purple;
//       case 'civil suit':
//         return Colors.blue;
//       case 'property dispute':
//         return Colors.orange;
//       case 'child custody case':
//         return Colors.teal;
//       default:
//         return const Color(0xFF4A3B94);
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
//               child: const Icon(Icons.groups, color: Colors.white, size: 24),
//             ),
//             const SizedBox(width: 12),
//             const Text(
//               'My Clients',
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
//               onPressed: fetchClients,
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
//                           onChanged: _filterClients,
//                           decoration: InputDecoration(
//                             hintText: 'Search clients by name, email, case type...',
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

//                     // Stats Row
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
//                               '${filteredClients.length} Clients',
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

//                     // Clients List
//                     Expanded(
//                       child: filteredClients.isEmpty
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
//                                       Icons.people_outline,
//                                       size: 60,
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 20),
//                                   const Text(
//                                     'No clients found',
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 8),
//                                   Text(
//                                     _searchQuery.isEmpty
//                                         ? 'You have no clients yet'
//                                         : 'Try adjusting your search',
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
//                               itemCount: filteredClients.length,
//                               itemBuilder: (context, index) {
//                                 final client = filteredClients[index];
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
//                                     child: _buildClientCard(client),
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

//   Widget _buildClientCard(dynamic client) {
//     final clientName = client['user_Name'] ?? 'Unnamed Client';
//     const fallbackInitial = '?';
//     final initial = clientName is String && clientName.isNotEmpty
//         ? clientName[0].toUpperCase()
//         : fallbackInitial;
//     final caseType = client['case_Casetype'] ?? 'N/A';
//     final caseTypeColor = _getCaseTypeColor(caseType);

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
//           // Header with Client Info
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
//                     radius: 30,
//                     backgroundColor: const Color(0xFF4A3B94),
//                     child: Text(
//                       initial,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 // Client Name and Case Type
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         clientName,
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF1A1A3D),
//                         ),
//                       ),
//                       const SizedBox(height: 6),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 10,
//                           vertical: 4,
//                         ),
//                         decoration: BoxDecoration(
//                           color: caseTypeColor.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(20),
//                           border: Border.all(
//                             color: caseTypeColor.withOpacity(0.3),
//                           ),
//                         ),
//                         child: Text(
//                           caseType,
//                           style: TextStyle(
//                             color: caseTypeColor,
//                             fontSize: 11,
//                             fontWeight: FontWeight.w600,
//                           ),
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // Contact Information
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 _buildContactRow(
//                   icon: Icons.email_outlined,
//                   label: 'Email',
//                   value: client['user_Email'] ?? 'N/A',
//                   onTap: () => _sendEmail(client['user_Email'] ?? ''),
//                 ),
//                 const SizedBox(height: 12),
//                 _buildContactRow(
//                   icon: Icons.phone_outlined,
//                   label: 'Phone',
//                   value: client['user_Phone'] ?? 'N/A',
//                   onTap: () => _makePhoneCall(client['user_Phone'] ?? ''),
//                 ),
//               ],
//             ),
//           ),

//           // Case Description
//           if (client['case_description'] != null &&
//               client['case_description'].toString().isNotEmpty)
//             Container(
//               margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: const Color(0xFF4A3B94).withOpacity(0.05),
//                 borderRadius: BorderRadius.circular(15),
//                 border: Border.all(
//                   color: const Color(0xFF4A3B94).withOpacity(0.2),
//                 ),
//               ),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Icon(
//                     Icons.description,
//                     size: 18,
//                     color: Color(0xFF4A3B94),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Text(
//                           'Case Description',
//                           style: TextStyle(
//                             fontSize: 13,
//                             fontWeight: FontWeight.w600,
//                             color: Color(0xFF1A1A3D),
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           client['case_description'],
//                           style: TextStyle(
//                             fontSize: 13,
//                             color: Colors.grey[700],
//                             height: 1.4,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//           // Action Buttons
//           Container(
//             padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//             child: Row(
//               children: [

//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     onPressed: () => _makePhoneCall(client['user_Phone'] ?? ''),
//                     icon: const Icon(Icons.phone, size: 18),
//                     label: const Text('Call'),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF4A3B94),
//                       foregroundColor: Colors.white,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                       elevation: 0,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildContactRow({
//     required IconData icon,
//     required String label,
//     required String value,
//     required VoidCallback onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(12),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 4),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: const Color(0xFF4A3B94).withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(
//                 icon,
//                 size: 18,
//                 color: const Color(0xFF4A3B94),
//               ),
//             ),
//             const SizedBox(width: 12),
//             SizedBox(
//               width: 50,
//               child: Text(
//                 label,
//                 style: TextStyle(
//                   fontSize: 13,
//                   color: Colors.grey[600],
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//             Expanded(
//               child: Text(
//                 value,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   color: Color(0xFF1A1A3D),
//                   fontWeight: FontWeight.w500,
//                 ),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//             const Icon(
//               Icons.chevron_right,
//               size: 18,
//               color: Colors.grey,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:advocatebooking/user/registration.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:advocatebooking/user/login.dart';

class ViewClientsPage extends StatefulWidget {
  const ViewClientsPage({Key? key}) : super(key: key);

  @override
  State<ViewClientsPage> createState() => _ViewClientsPageState();
}

class _ViewClientsPageState extends State<ViewClientsPage>
    with SingleTickerProviderStateMixin {
  List<dynamic> clients = [];
  List<dynamic> filteredClients = [];
  bool isLoading = true;
  final Dio dio = Dio();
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
    fetchClients();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> fetchClients() async {
    try {
      final response = await dio.get('$baseurl/ViewClients/$loginid');
      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.data);
        setState(() {
          clients = response.data;
          filteredClients = response.data;
          isLoading = false;
        });
        _animationController.forward();
      } else {
        showError('Failed to load clients.');
      }
    } catch (e) {
      print('Error: $e');
      showError('Something went wrong.');
    }
  }

  void _filterClients(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
      if (_searchQuery.isEmpty) {
        filteredClients = clients;
      } else {
        filteredClients = clients.where((client) {
          final name = client['user_Name']?.toLowerCase() ?? '';
          final email = client['user_Email']?.toLowerCase() ?? '';
          final caseType = client['case_Casetype']?.toLowerCase() ?? '';
          return name.contains(_searchQuery) ||
              email.contains(_searchQuery) ||
              caseType.contains(_searchQuery);
        }).toList();
      }
    });
  }

  void showError(String message) {
    setState(() => isLoading = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri phoneUri = Uri.parse('tel:$phoneNumber');
    try {
      if (await canLaunchUrl(phoneUri)) {
        await launchUrl(phoneUri);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not make phone call'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _sendEmail(String email) async {
    final Uri emailUri = Uri.parse('mailto:$email');
    try {
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open email app'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Color _getCaseTypeColor(String caseType) {
    switch (caseType.toLowerCase()) {
      case 'criminal case':
        return const Color(0xFFC62828);
      case 'divorce case':
        return const Color(0xFF6A1B9A);
      case 'civil suit':
        return accentBlue;
      case 'property dispute':
        return const Color(0xFFE65100);
      case 'child custody case':
        return const Color(0xFF00695C);
      default:
        return primaryBlue;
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
          'My Clients',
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
            onPressed: fetchClients,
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
                              'My Clients',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: primaryBlue,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: primaryBlue,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${filteredClients.length} Clients',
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
                          onChanged: _filterClients,
                          style: const TextStyle(fontSize: 14),
                          decoration: InputDecoration(
                            hintText:
                                'Search clients by name, email, case type...',
                            hintStyle: TextStyle(
                              color: Colors.grey[400],
                              fontSize: 13,
                            ),
                            prefixIcon: const Icon(
                              Icons.search,
                              color: accentBlue,
                              size: 20,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: borderColor,
                                width: 1.2,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: accentBlue,
                                width: 1.8,
                              ),
                            ),
                            filled: true,
                            fillColor: sectionBg,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ── SECTION LABEL ──
                  Container(
                    color: lightBlue,
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                    child: Text(
                      '${filteredClients.length} Client${filteredClients.length == 1 ? '' : 's'} found',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: primaryBlue,
                      ),
                    ),
                  ),

                  // ── LIST ──
                  Expanded(
                    child: filteredClients.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.people_outline,
                                  size: 64,
                                  color: borderColor,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  _searchQuery.isEmpty
                                      ? 'No clients yet'
                                      : 'No matching clients',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: labelColor,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  _searchQuery.isEmpty
                                      ? 'Your clients will appear here'
                                      : 'Try adjusting your search',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                            itemCount: filteredClients.length,
                            itemBuilder: (context, index) {
                              final client = filteredClients[index];
                              return SlideTransition(
                                position:
                                    Tween<Offset>(
                                      begin: const Offset(0, 0.15),
                                      end: Offset.zero,
                                    ).animate(
                                      CurvedAnimation(
                                        parent: _animationController,
                                        curve: Interval(
                                          (index * 0.05).clamp(0.0, 0.8),
                                          1.0,
                                        ),
                                      ),
                                    ),
                                child: _buildClientCard(client),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildClientCard(dynamic client) {
    final clientName = client['user_Name'] ?? 'Unnamed Client';
    final initial = clientName is String && clientName.isNotEmpty
        ? clientName[0].toUpperCase()
        : '?';
    final caseType = client['case_Casetype'] ?? 'N/A';
    final caseTypeColor = _getCaseTypeColor(caseType);
    final email = client['user_Email'] ?? '';
    final phone = client['user_Phone']?.toString() ?? '';
    final description = client['case_description'] ?? '';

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
            // ── CLIENT HEADER ──
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                CircleAvatar(
                  radius: 26,
                  backgroundColor: lightBlue,
                  child: Text(
                    initial,
                    style: const TextStyle(
                      color: primaryBlue,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Name + case type badge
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
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: caseTypeColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: caseTypeColor.withOpacity(0.3),
                          ),
                        ),
                        child: Text(
                          caseType,
                          style: TextStyle(
                            color: caseTypeColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            const Divider(height: 1, color: borderColor),
            const SizedBox(height: 10),

            // ── CONTACT ROWS ──
            if (email.isNotEmpty)
              _buildContactRow(
                icon: Icons.email_outlined,
                value: email,
                onTap: () => _sendEmail(email),
              ),
            if (email.isNotEmpty && phone.isNotEmpty) const SizedBox(height: 8),
            if (phone.isNotEmpty)
              _buildContactRow(
                icon: Icons.phone_outlined,
                value: phone,
                onTap: () => _makePhoneCall(phone),
              ),

            // ── CASE DESCRIPTION ──
            if (description.toString().isNotEmpty) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: lightBlue,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: borderColor),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.description_outlined,
                      size: 16,
                      color: accentBlue,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        description,
                        style: const TextStyle(
                          fontSize: 12,
                          color: labelColor,
                          height: 1.5,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // ── CALL BUTTON ──
            if (phone.isNotEmpty) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 42,
                child: ElevatedButton.icon(
                  onPressed: () => _makePhoneCall(phone),
                  icon: const Icon(Icons.phone, size: 16),
                  label: const Text('Call Client'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                    textStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildContactRow({
    required IconData icon,
    required String value,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: lightBlue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: accentBlue),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF1A202C),
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Icon(Icons.chevron_right, size: 16, color: labelColor),
        ],
      ),
    );
  }
}
