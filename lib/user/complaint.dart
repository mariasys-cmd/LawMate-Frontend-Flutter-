// import 'package:advocatebooking/user/login.dart';
// import 'package:advocatebooking/user/registration.dart';
// import 'package:advocatebooking/user/view_adv.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';

// final messengerKey = GlobalKey<ScaffoldMessengerState>();

// class usr_comp extends StatefulWidget {
//   const usr_comp({super.key});

//   @override
//   State<usr_comp> createState() => _usr_compState();
// }

// class _usr_compState extends State<usr_comp>
//     with SingleTickerProviderStateMixin {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController complaint = TextEditingController();
//   final TextEditingController subjectController = TextEditingController();
//   final Dio dio = Dio();

//   List<dynamic> reply = [];

//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;

//   bool isSubmitting = false;

//   // ================= POST COMPLAINT =================
//   Future<void> post_comp() async {
//     try {
//       final response = await dio.post(
//         '$baseurl/ComplaintPostAPI/$loginid',
//         data: {'Complaints': complaint.text},
//       );

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         messengerKey.currentState?.showSnackBar(
//           const SnackBar(
//             content: Text('Complaint submitted successfully'),
//             backgroundColor: Color(0xFF2E7D32),
//           ),
//         );

//         complaint.clear();
//         subjectController.clear();

//         await get_replay();
//       } else {
//         messengerKey.currentState?.showSnackBar(
//           const SnackBar(
//             content: Text('Failed to submit complaint'),
//             backgroundColor: Color(0xFFC62828),
//           ),
//         );
//       }
//     } catch (e) {
//       messengerKey.currentState?.showSnackBar(
//         const SnackBar(
//           content: Text('Network error occurred'),
//           backgroundColor: Color(0xFFC62828),
//         ),
//       );
//     }
//   }

//   // ================= GET REPLY =================
//   Future<void> get_replay() async {
//     try {
//       final response = await dio.get('$baseurl/complaintapi/$loginid');
//       if (!mounted) return;

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         setState(() {
//           reply = response.data;
//         });
//       }
//     } catch (e) {
//       debugPrint(e.toString());
//     }
//   }

//   // ================= INIT =================
//   @override
//   void initState() {
//     super.initState();

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       get_replay();
//     });

//     complaint.addListener(() {
//       if (mounted) setState(() {});
//     });

//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );

//     _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
//     );

//     _slideAnimation =
//         Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
//     );

//     _animationController.forward();
//   }

//   // ================= DISPOSE =================
//   @override
//   void dispose() {
//     messengerKey.currentState?.clearSnackBars();
//     _animationController.dispose();
//     complaint.dispose();
//     subjectController.dispose();
//     super.dispose();
//   }

//   // ================= UI =================
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F7FA),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF1A1A3D),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
//           onPressed: () {
//             messengerKey.currentState?.clearSnackBars();
//             Navigator.pop(context);
//           },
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
//                 Icons.comment_rounded,
//                 color: Colors.white,
//                 size: 24,
//               ),
//             ),
//             const SizedBox(width: 12),
//             const Text(
//               'File Complaint',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 letterSpacing: 1.2,
//               ),
//             ),
//           ],
//         ),
//       ),
//       body: Container(
//         height: double.infinity,
//         width: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [Color(0xFF1A1A3D), Color(0xFF2A2A5A)],
//           ),
//         ),
//         child: SafeArea(
//           child: SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: FadeTransition(
//                 opacity: _fadeAnimation,
//                 child: SlideTransition(
//                   position: _slideAnimation,
//                   child: Column(
//                     children: [
//                       const SizedBox(height: 20),

//                       /// ================= COMPLAINT FORM =================
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.all(24),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(30),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               spreadRadius: 2,
//                               blurRadius: 20,
//                               offset: const Offset(0, 10),
//                             ),
//                           ],
//                         ),
//                         child: Form(
//                           key: _formKey,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const SizedBox(height: 20),
//                               TextFormField(
//                                 controller: complaint,
//                                 maxLength: 500,
//                                 validator: (value) {
//                                   if (value == null || value.isEmpty) {
//                                     return 'Please enter your complaint details';
//                                   }
//                                   if (value.length < 20) {
//                                     return 'Minimum 20 characters required';
//                                   }
//                                   return null;
//                                 },
//                                 maxLines: 6,
//                                 minLines: 4,
//                                 decoration: InputDecoration(
//                                   labelText: 'Complaint Details',
//                                   hintText: 'Describe your issue in detail...',
//                                   border: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(15),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(height: 30),
//                               Container(
//                                 width: double.infinity,
//                                 height: 55,
//                                 decoration: BoxDecoration(
//                                   gradient: const LinearGradient(
//                                     colors: [
//                                       Color(0xFF4A3B94),
//                                       Color(0xFF6B4E9E),
//                                     ],
//                                   ),
//                                   borderRadius: BorderRadius.circular(15),
//                                 ),
//                                 child: ElevatedButton(
//                                   onPressed: isSubmitting
//                                       ? null
//                                       : () async {
//                                           if (_formKey.currentState!
//                                               .validate()) {
//                                             setState(() {
//                                               isSubmitting = true;
//                                             });
//                                             await post_comp();
//                                             if (mounted) {
//                                               setState(() {
//                                                 isSubmitting = false;
//                                               });
//                                             }
//                                           }
//                                         },
//                                   style: ElevatedButton.styleFrom(
//                                     backgroundColor: Colors.transparent,
//                                     shadowColor: Colors.transparent,
//                                   ),
//                                   child: isSubmitting
//                                       ? const CircularProgressIndicator(
//                                           color: Colors.white,
//                                         )
//                                       : const Text(
//                                           'Submit Complaint',
//                                           style: TextStyle(
//                                             fontSize: 18,
//                                             fontWeight: FontWeight.bold,
//                                             color: Colors.white,
//                                           ),
//                                         ),
//                                 ),
//                               ),
//                               const SizedBox(height: 16),
//                               Center(
//                                 child: TextButton(
//                                   onPressed: () {
//                                     messengerKey.currentState
//                                         ?.clearSnackBars();
//                                     complaint.clear();
//                                     Navigator.pop(context);
//                                   },
//                                   child: const Text('Cancel'),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 30),

//                       /// ================= DISPLAY EXISTING COMPLAINTS =================
//                       if (reply.isNotEmpty)
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             const Text(
//                               'Your Complaints',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 12),
//                             ListView.builder(
//                               shrinkWrap: true,
//                               physics: const NeverScrollableScrollPhysics(),
//                               itemCount: reply.length,
//                               itemBuilder: (context, index) {
//                                 final item = reply[index];
//                                 return Card(
//                                   color: Colors.white.withOpacity(0.9),
//                                   margin:
//                                       const EdgeInsets.symmetric(vertical: 8),
//                                   child: Padding(
//                                     padding: const EdgeInsets.all(12.0),
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           item['Complaints'] ?? '',
//                                           style: const TextStyle(
//                                             fontWeight: FontWeight.bold,
//                                             color: Colors.black87,
//                                           ),
//                                         ),
//                                         const SizedBox(height: 6),
//                                         Text(
//                                           item['Reply'] ??
//                                               'No reply yet from admin',
//                                           style: TextStyle(
//                                             fontStyle: FontStyle.italic,
//                                             color: Colors.grey[700],
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 );
//                               },
//                             ),
//                           ],
//                         ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:advocatebooking/user/login.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:advocatebooking/user/view_adv.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

final messengerKey = GlobalKey<ScaffoldMessengerState>();

class usr_comp extends StatefulWidget {
  const usr_comp({super.key});

  @override
  State<usr_comp> createState() => _usr_compState();
}

class _usr_compState extends State<usr_comp>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController complaint = TextEditingController();
  final TextEditingController subjectController = TextEditingController();
  final Dio dio = Dio();

  List<dynamic> reply = [];

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  bool isSubmitting = false;

  // ── Color palette ──────────────────────────────────────────────────────────
  static const Color primaryBlue = Color(0xFF1B3A6B);
  static const Color accentBlue  = Color(0xFF2557A7);
  static const Color lightBlue   = Color(0xFFE8EEF7);
  static const Color sectionBg   = Color(0xFFF4F6FA);
  static const Color borderColor = Color(0xFFD0D9E8);
  static const Color labelColor  = Color(0xFF4A5568);
  static const Color requiredRed = Color(0xFFE53E3E);

  // ── POST COMPLAINT ─────────────────────────────────────────────────────────
  Future<void> post_comp() async {
    try {
      final response = await dio.post(
        '$baseurl/ComplaintPostAPI/$loginid',
        data: {'Complaints': complaint.text},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        messengerKey.currentState?.showSnackBar(
          const SnackBar(
            content: Text('Complaint submitted successfully'),
            backgroundColor: Color(0xFF2E7D32),
          ),
        );
        complaint.clear();
        subjectController.clear();
        await get_replay();
      } else {
        messengerKey.currentState?.showSnackBar(
          const SnackBar(
            content: Text('Failed to submit complaint'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      messengerKey.currentState?.showSnackBar(
        const SnackBar(
          content: Text('Network error occurred'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // ── GET REPLY ──────────────────────────────────────────────────────────────
  Future<void> get_replay() async {
    try {
      final response = await dio.get('$baseurl/complaintapi/$loginid');
      if (!mounted) return;
      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(() { reply = response.data; });
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  // ── INIT ───────────────────────────────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) { get_replay(); });
    complaint.addListener(() { if (mounted) setState(() {}); });
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _slideAnimation = Tween<Offset>(
            begin: const Offset(0, 0.15), end: Offset.zero)
        .animate(CurvedAnimation(
            parent: _animationController, curve: Curves.easeOut));
    _animationController.forward();
  }

  // ── DISPOSE ────────────────────────────────────────────────────────────────
  @override
  void dispose() {
    messengerKey.currentState?.clearSnackBars();
    _animationController.dispose();
    complaint.dispose();
    subjectController.dispose();
    super.dispose();
  }

  // ── BUILD ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return ScaffoldMessenger(
      key: messengerKey,
      child: Scaffold(
        backgroundColor: sectionBg,
        appBar: AppBar(
          backgroundColor: primaryBlue,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios,
                color: Colors.white, size: 20),
            onPressed: () {
              messengerKey.currentState?.clearSnackBars();
              Navigator.pop(context);
            },
          ),
          title: const Text(
            'File Complaint',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
          centerTitle: true,
        ),
        body: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── PAGE TITLE ──
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'File a Complaint',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: primaryBlue,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Submit your complaint and we will get back to you.',
                          style:
                              TextStyle(fontSize: 13, color: labelColor),
                        ),
                      ],
                    ),
                  ),

                  // ── SECTION HEADER ──
                  Container(
                    color: lightBlue,
                    padding:
                        const EdgeInsets.fromLTRB(16, 10, 16, 10),
                    child: const Text(
                      'Complaint Details',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: primaryBlue,
                      ),
                    ),
                  ),

                  // ── FORM CARD ──
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(16),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Label
                          _fieldLabel('Complaint Details', required: true),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: complaint,
                            maxLength: 500,
                            maxLines: 6,
                            minLines: 4,
                            style: const TextStyle(fontSize: 14),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your complaint details';
                              }
                              if (value.length < 5) {
                                return 'Minimum 5 characters required';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hintText:
                                  'Describe your issue in detail...',
                              hintStyle: TextStyle(
                                  color: Colors.grey[400], fontSize: 13),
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
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: requiredRed, width: 1.2),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: requiredRed, width: 1.8),
                              ),
                              filled: true,
                              fillColor: sectionBg,
                              contentPadding: const EdgeInsets.all(14),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Submit button
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: isSubmitting
                                  ? null
                                  : () async {
                                      if (_formKey.currentState!
                                          .validate()) {
                                        setState(
                                            () => isSubmitting = true);
                                        await post_comp();
                                        if (mounted) {
                                          setState(
                                              () => isSubmitting = false);
                                        }
                                      }
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryBlue,
                                disabledBackgroundColor:
                                    primaryBlue.withOpacity(0.5),
                                shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(8)),
                                elevation: 0,
                              ),
                              child: isSubmitting
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2),
                                    )
                                  : const Text(
                                      'Submit Complaint',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                    ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          // Cancel
                          SizedBox(
                            width: double.infinity,
                            height: 44,
                            child: OutlinedButton(
                              onPressed: () {
                                messengerKey.currentState
                                    ?.clearSnackBars();
                                complaint.clear();
                                Navigator.pop(context);
                              },
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(
                                    color: borderColor, width: 1.2),
                                shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(8)),
                              ),
                              child: const Text('Cancel',
                                  style: TextStyle(
                                      color: labelColor,
                                      fontWeight: FontWeight.w600)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // ── EXISTING COMPLAINTS ──
                  if (reply.isNotEmpty) ...[
                    const SizedBox(height: 8),

                    Container(
                      color: lightBlue,
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Your Complaints',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: primaryBlue,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: primaryBlue,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${reply.length}',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      color: Colors.white,
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: reply.length,
                        itemBuilder: (context, index) {
                          final item = reply[index];
                          final hasReply = item['Reply'] != null &&
                              item['Reply'].toString().isNotEmpty;
                          return Container(
                            margin: const EdgeInsets.only(top: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: borderColor, width: 1.2),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      Colors.black.withOpacity(0.04),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  // Complaint row
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 32,
                                        height: 32,
                                        decoration: BoxDecoration(
                                          color: lightBlue,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: const Icon(
                                            Icons.comment_outlined,
                                            color: accentBlue,
                                            size: 16),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              'Your Complaint',
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight:
                                                    FontWeight.w600,
                                                color: labelColor,
                                              ),
                                            ),
                                            const SizedBox(height: 3),
                                            Text(
                                              item['Complaints'] ?? '',
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight:
                                                    FontWeight.w500,
                                                color:
                                                    Color(0xFF1A202C),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 10),
                                  const Divider(
                                      height: 1, color: borderColor),
                                  const SizedBox(height: 10),

                                  // Reply row
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 32,
                                        height: 32,
                                        decoration: BoxDecoration(
                                          color: hasReply
                                              ? const Color(0xFFE8F5E9)
                                              : sectionBg,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Icon(
                                          hasReply
                                              ? Icons.reply
                                              : Icons.hourglass_empty,
                                          color: hasReply
                                              ? const Color(0xFF2E7D32)
                                              : Colors.grey,
                                          size: 16,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              hasReply
                                                  ? 'Admin Reply'
                                                  : 'Awaiting Reply',
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight:
                                                    FontWeight.w600,
                                                color: hasReply
                                                    ? const Color(
                                                        0xFF2E7D32)
                                                    : Colors.grey,
                                              ),
                                            ),
                                            const SizedBox(height: 3),
                                            Text(
                                              hasReply
                                                  ? item['Reply']
                                                  : 'No reply yet from admin',
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontStyle: hasReply
                                                    ? FontStyle.normal
                                                    : FontStyle.italic,
                                                color: hasReply
                                                    ? const Color(
                                                        0xFF1A202C)
                                                    : Colors.grey,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _fieldLabel(String text, {bool required = false}) {
    return Row(
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: primaryBlue,
          ),
        ),
        if (required)
          const Text(' *',
              style:
                  TextStyle(color: requiredRed, fontWeight: FontWeight.bold)),
      ],
    );
  }
}