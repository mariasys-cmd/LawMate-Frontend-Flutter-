// import 'package:advocatebooking/advocate/adv_home.dart';
// import 'package:advocatebooking/advocate/adv_register.dart';
// import 'package:advocatebooking/public%20user/viewadv.dart';
// import 'package:advocatebooking/user/home.dart';
// import 'package:advocatebooking/user/registration.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';

// class login extends StatefulWidget {
//   const login({super.key});

//   @override
//   State<login> createState() => _loginState();
// }

// int? loginid;

// class _loginState extends State<login> with SingleTickerProviderStateMixin {
//   final TextEditingController usrname = TextEditingController();
//   final TextEditingController password = TextEditingController();
//   final formkey = GlobalKey<FormState>();
//   final Dio dio = Dio();

//   bool visible = true;
//   bool isLoading = false;
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1000),
//     );

//     _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
//     );

//     _slideAnimation = Tween<Offset>(
//       begin: const Offset(0, 0.2),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOut));

//     _animationController.forward();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     usrname.dispose();
//     password.dispose();
//     super.dispose();
//   }

//   void dialog_reg() {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return Dialog(
//           elevation: 0,
//           backgroundColor: Colors.transparent,
//           child: Container(
//             padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(30),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.2),
//                   spreadRadius: 5,
//                   blurRadius: 15,
//                   offset: const Offset(0, 5),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const Text(
//                   'Register as',
//                   style: TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.w600,
//                     color: Color(0xFF1A1A3D),
//                   ),
//                 ),
//                 const SizedBox(height: 30),
//                 _buildRoleButton(
//                   title: 'Advocate',
//                   icon: Icons.gavel,
//                   color: const Color(0xFF4A3B94),
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => advocate_registration()),
//                     );
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 _buildRoleButton(
//                   title: 'User',
//                   icon: Icons.person,
//                   color: const Color(0xFF6B4E9E),
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => usr_registration()),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildRoleButton({
//     required String title,
//     required IconData icon,
//     required Color color,
//     required VoidCallback onPressed,
//   }) {
//     return Container(
//       width: double.infinity,
//       height: 55,
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [color, color.withOpacity(0.8)],
//         ),
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: color.withOpacity(0.3),
//             spreadRadius: 1,
//             blurRadius: 5,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.transparent,
//           shadowColor: Colors.transparent,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(15),
//           ),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, color: Colors.white),
//             const SizedBox(width: 10),
//             Text(
//               title,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> login_api(BuildContext context) async {
//     setState(() {
//       isLoading = true;
//     });

//     try {
//       final response = await dio.post(
//         '$baseurl/loginapi/',
//         data: {'Username': usrname.text, 'Password': password.text},
//       );

//       print(response.data);
//       final usr_type = response.data['usertype'];

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         loginid = response.data['login_id'];
//         if (usr_type == 'USER') {
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => Home_page()),
//           );
//           ScaffoldMessenger.of(
//             context,
//           ).showSnackBar(SnackBar(content: Text("Login Successful")));
//         } else if (usr_type == 'pending') {
//           ScaffoldMessenger.of(
//             context,
//           ).showSnackBar(SnackBar(content: Text("Login Pending")));
//         } else if (usr_type == 'Advocate') {
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => AdvocateHomePage()),
//           );
//           ScaffoldMessenger.of(
//             context,
//           ).showSnackBar(SnackBar(content: Text("Login Successful")));
//         } else {
//           ScaffoldMessenger.of(
//             context,
//           ).showSnackBar(SnackBar(content: Text("Invalid user")));
//         }
//       } else {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(SnackBar(content: Text('Login failed')));
//       }
//     } catch (e) {
//       print(e);
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Network error occurred')));
//     } finally {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         height: double.infinity,
//         width: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               Color(0xFF1A1A3D), // Dark navy
//               Color(0xFF2A2A5A), // Royal blue
//               Color(0xFF3A3A7A), // Medium blue-purple
//             ],
//           ),
//         ),
//         child: SafeArea(
//           child: Center(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.all(24.0),
//                 child: FadeTransition(
//                   opacity: _fadeAnimation,
//                   child: SlideTransition(
//                     position: _slideAnimation,
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         // Logo and Title Section
//                         Container(
//                           width: 120,
//                           height: 120,
//                           decoration: BoxDecoration(
//                             color: Colors.white.withOpacity(0.1),
//                             shape: BoxShape.circle,
//                           ),
//                           child: const Icon(
//                             Icons.gavel,
//                             size: 60,
//                             color: Colors.white,
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                         const Text(
//                           'Law Mate',
//                           style: TextStyle(
//                             fontSize: 32,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                             letterSpacing: 2,
//                           ),
//                         ),
//                         const Text(
//                           'Justice at your fingertips',
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.white70,
//                             letterSpacing: 1,
//                           ),
//                         ),
//                         const SizedBox(height: 50),

//                         // Login Card
//                         Container(
//                           width: double.infinity,
//                           padding: const EdgeInsets.all(24),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(30),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.2),
//                                 spreadRadius: 2,
//                                 blurRadius: 20,
//                                 offset: const Offset(0, 10),
//                               ),
//                             ],
//                           ),
//                           child: Form(
//                             key: formkey,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Text(
//                                   'Welcome Back',
//                                   style: TextStyle(
//                                     fontSize: 24,
//                                     fontWeight: FontWeight.bold,
//                                     color: Color(0xFF1A1A3D),
//                                   ),
//                                 ),
//                                 const Text(
//                                   'Please sign in to continue',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.grey,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 30),

//                                 // Username field
//                                 TextFormField(
//                                   controller: usrname,
//                                   validator: (value) =>
//                                       value!.isEmpty ? "Enter username" : null,
//                                   style: const TextStyle(color: Color(0xFF1A1A3D)),
//                                   decoration: InputDecoration(
//                                     labelText: 'Username',
//                                     labelStyle: const TextStyle(color: Colors.grey),
//                                     prefixIcon: const Icon(
//                                       Icons.person_outline,
//                                       color: Color(0xFF4A3B94),
//                                     ),
//                                     enabledBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(15),
//                                       borderSide: const BorderSide(color: Colors.grey),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(15),
//                                       borderSide: const BorderSide(color: Color(0xFF4A3B94), width: 2),
//                                     ),
//                                     filled: true,
//                                     fillColor: Colors.grey.withOpacity(0.05),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 20),

//                                 // Password field
//                                 TextFormField(
//                                   controller: password,
//                                   obscureText: visible,
//                                   validator: (value) =>
//                                       value!.isEmpty ? "Enter password" : null,
//                                   style: const TextStyle(color: Color(0xFF1A1A3D)),
//                                   decoration: InputDecoration(
//                                     labelText: 'Password',
//                                     labelStyle: const TextStyle(color: Colors.grey),
//                                     prefixIcon: const Icon(
//                                       Icons.lock_outline,
//                                       color: Color(0xFF4A3B94),
//                                     ),
//                                     suffixIcon: IconButton(
//                                       onPressed: () {
//                                         setState(() {
//                                           visible = !visible;
//                                         });
//                                       },
//                                       icon: Icon(
//                                         visible ? Icons.visibility_off : Icons.visibility,
//                                         color: const Color(0xFF4A3B94),
//                                       ),
//                                     ),
//                                     enabledBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(15),
//                                       borderSide: const BorderSide(color: Colors.grey),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(15),
//                                       borderSide: const BorderSide(color: Color(0xFF4A3B94), width: 2),
//                                     ),
//                                     filled: true,
//                                     fillColor: Colors.grey.withOpacity(0.05),
//                                   ),
//                                 ),

//                                 // Forgot Password (commented as in original)
//                                 // Align(
//                                 //   alignment: Alignment.centerRight,
//                                 //   child: TextButton(
//                                 //     onPressed: () {},
//                                 //     child: const Text(
//                                 //       'Forgot Password?',
//                                 //       style: TextStyle(
//                                 //         color: Color(0xFF4A3B94),
//                                 //         fontSize: 12,
//                                 //       ),
//                                 //     ),
//                                 //   ),
//                                 // ),
//                                 const SizedBox(height: 30),

//                                 // Login button
//                                 Container(
//                                   width: double.infinity,
//                                   height: 55,
//                                   decoration: BoxDecoration(
//                                     gradient: const LinearGradient(
//                                       colors: [Color(0xFF4A3B94), Color(0xFF6B4E9E)],
//                                     ),
//                                     borderRadius: BorderRadius.circular(15),
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: const Color(0xFF4A3B94).withOpacity(0.3),
//                                         spreadRadius: 1,
//                                         blurRadius: 10,
//                                         offset: const Offset(0, 5),
//                                       ),
//                                     ],
//                                   ),
//                                   child: ElevatedButton(
//                                     onPressed: isLoading
//                                         ? null
//                                         : () {
//                                             if (formkey.currentState!.validate()) {
//                                               login_api(context);
//                                             }
//                                           },
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: Colors.transparent,
//                                       shadowColor: Colors.transparent,
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(15),
//                                       ),
//                                     ),
//                                     child: isLoading
//                                         ? const CircularProgressIndicator(color: Colors.white)
//                                         : const Text(
//                                             'Sign In',
//                                             style: TextStyle(
//                                               fontSize: 18,
//                                               fontWeight: FontWeight.bold,
//                                               color: Colors.white,
//                                             ),
//                                           ),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 20),

//                                 // Register link
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     const Text(
//                                       'Don\'t have an account?',
//                                       style: TextStyle(color: Colors.grey),
//                                     ),
//                                     TextButton(
//                                       onPressed: dialog_reg,
//                                       child: const Text(
//                                         'Register',
//                                         style: TextStyle(
//                                           color: Color(0xFF4A3B94),
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 16,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 20),

//                         // Guest login
//                         Container(
//                           padding: const EdgeInsets.symmetric(vertical: 15),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               const Text(
//                                 'Continue as ',
//                                 style: TextStyle(color: Colors.white70),
//                               ),
//                               TextButton(
//                                 onPressed: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) => PublicUsrView(),
//                                     ),
//                                   );
//                                 },
//                                 child: const Text(
//                                   'Guest',
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 16,
//                                     decoration: TextDecoration.underline,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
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

import 'package:advocatebooking/advocate/adv_home.dart';
import 'package:advocatebooking/advocate/adv_register.dart';
import 'package:advocatebooking/forgottpass.dart';
import 'package:advocatebooking/public%20user/viewadv.dart';
import 'package:advocatebooking/user/home.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

int? loginid;

class _loginState extends State<login> with SingleTickerProviderStateMixin {
  final TextEditingController usrname = TextEditingController();
  final TextEditingController password = TextEditingController();
  final formkey = GlobalKey<FormState>();
  final Dio dio = Dio();

  bool visible = true;
  bool isLoading = false;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // Color palette
  static const Color primaryBlue = Color(0xFF1B3A6B);
  static const Color accentBlue = Color(0xFF2557A7);
  static const Color lightBlue = Color(0xFFE8EEF7);
  static const Color sectionBg = Color(0xFFF4F6FA);
  static const Color borderColor = Color(0xFFD0D9E8);
  static const Color labelColor = Color(0xFF4A5568);
  static const Color inputTextColor = Color(0xFF1A202C);
  static const Color requiredRed = Color(0xFFE53E3E);

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
          CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
        );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    usrname.dispose();
    password.dispose();
    super.dispose();
  }

  void dialog_reg() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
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
                // Dialog header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(bottom: 16),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: borderColor, width: 1),
                    ),
                  ),
                  child: const Text(
                    'Register as',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: primaryBlue,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _buildRoleButton(
                  title: 'Advocate',
                  icon: Icons.gavel,
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => advocate_registration(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _buildRoleButton(
                  title: 'User',
                  icon: Icons.person_outline,
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => usr_registration(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRoleButton({
    required String title,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          elevation: 1,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> login_api(BuildContext context) async {
    setState(() => isLoading = true);

    try {
      final response = await dio.post(
        '$baseurl/loginapi/',
        data: {'Username': usrname.text, 'Password': password.text},
      );

      print(response.data);
      final usr_type = response.data['usertype'];

      if (response.statusCode == 200 || response.statusCode == 201) {
        loginid = response.data['login_id'];
        if (usr_type == 'USER') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Home_page()),
          );
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Login Successful")));
        } else if (usr_type == 'pending') {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Login Pending")));
        } else if (usr_type == 'Advocate') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => AdvocateHomePage()),
          );
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Login Successful")));
        } else {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Invalid user")));
        }
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Login failed')));
      }
    } catch (e) {
      print(e);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Network error occurred')));
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: sectionBg,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Column(
            children: [
              // ── TOP HEADER BANNER ──
              Container(
                width: double.infinity,
                color: primaryBlue,
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 32,
                  bottom: 36,
                  left: 24,
                  right: 24,
                ),
                child: Column(
                  children: [
                    // Logo circle
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.gavel,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'LawMate',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Justice at your fingertips',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white70,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ],
                ),
              ),

              // ── FORM AREA ──
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Section header
                      // _buildSectionHeader('Sign In'),
                      SizedBox(height: 20),
                      // Form card
                      Container(
                        color: Colors.white,
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                        child: Form(
                          key: formkey,
                          child: Column(
                            children: [
                              // Username field
                              Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: TextFormField(
                                  controller: usrname,
                                  validator: (value) =>
                                      value!.isEmpty ? "Enter username" : null,
                                  style: const TextStyle(
                                    color: inputTextColor,
                                    fontSize: 14,
                                  ),
                                  decoration: InputDecoration(
                                    label: RichText(
                                      text: const TextSpan(
                                        text: 'Username',
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 14,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: ' *',
                                            style: TextStyle(
                                              color: requiredRed,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    prefixIcon: const Icon(
                                      Icons.person_outline,
                                      color: accentBlue,
                                      size: 20,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        color: borderColor,
                                        width: 1.2,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        color: accentBlue,
                                        width: 1.8,
                                      ),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        color: requiredRed,
                                        width: 1.2,
                                      ),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        color: requiredRed,
                                        width: 1.8,
                                      ),
                                    ),
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 14,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              // Password field
                              Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: TextFormField(
                                  controller: password,
                                  obscureText: visible,
                                  validator: (value) =>
                                      value!.isEmpty ? "Enter password" : null,
                                  style: const TextStyle(
                                    color: inputTextColor,
                                    fontSize: 14,
                                  ),
                                  decoration: InputDecoration(
                                    label: RichText(
                                      text: const TextSpan(
                                        text: 'Password',
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 14,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: ' *',
                                            style: TextStyle(
                                              color: requiredRed,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    prefixIcon: const Icon(
                                      Icons.lock_outline,
                                      color: accentBlue,
                                      size: 20,
                                    ),
                                    suffixIcon: IconButton(
                                      onPressed: () =>
                                          setState(() => visible = !visible),
                                      icon: Icon(
                                        visible
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                        color: accentBlue,
                                        size: 20,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        color: borderColor,
                                        width: 1.2,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        color: accentBlue,
                                        width: 1.8,
                                      ),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        color: requiredRed,
                                        width: 1.2,
                                      ),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        color: requiredRed,
                                        width: 1.8,
                                      ),
                                    ),
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 14,
                                    ),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => EmailPage(),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    "Forgot Password?",
                                    style: TextStyle(
                                      color: accentBlue,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // ── NOTE BOX ──
                      Container(
                        color: Colors.white,
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: lightBlue,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: borderColor),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: accentBlue,
                                size: 16,
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Use your registered username and password to sign in.',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: labelColor,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // ── SIGN IN BUTTON ──
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                        child: SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: isLoading
                                ? null
                                : () {
                                    if (formkey.currentState!.validate()) {
                                      login_api(context);
                                    }
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryBlue,
                              disabledBackgroundColor: primaryBlue.withOpacity(
                                0.6,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              elevation: 2,
                            ),
                            child: isLoading
                                ? const SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2.5,
                                    ),
                                  )
                                : const Text(
                                    'LOGIN ',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                          ),
                        ),
                      ),

                      // ── REGISTER LINK ──
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Don't have an account? ",
                              style: TextStyle(color: labelColor, fontSize: 13),
                            ),
                            GestureDetector(
                              onTap: dialog_reg,
                              child: const Text(
                                'Register >',
                                style: TextStyle(
                                  color: accentBlue,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ── GUEST LINK ──
                      Padding(
                        padding: const EdgeInsets.only(bottom: 24),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Continue as ',
                              style: TextStyle(color: labelColor, fontSize: 13),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PublicUsrView(),
                                  ),
                                );
                              },
                              child: const Text(
                                'Guest >',
                                style: TextStyle(
                                  color: accentBlue,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Section Header ───────────────────────────────────────────────────────
  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      color: lightBlue,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: primaryBlue,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
