// import 'package:advocatebooking/user/login.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';

// class usr_registration extends StatefulWidget {
//   const usr_registration({super.key});

//   @override
//   State<usr_registration> createState() => _usr_registrationState();
// }

// TextEditingController name = TextEditingController();
// TextEditingController email = TextEditingController();
// TextEditingController phone = TextEditingController();
// TextEditingController password = TextEditingController();
// TextEditingController usrname = TextEditingController();
// final formkey = GlobalKey<FormState>();
// Dio dio = Dio();
// final baseurl = 'http://10.243.20.40:5000';

// Future<void> post_reg(context) async {
//   try {
//     final response = await dio.post(
//       '$baseurl/user_api/',
//       data: {
//         'Name': name.text,
//         'Email': email.text,
//         'Phone': phone.text,
//         'Password': password.text,
//         'Username': usrname.text
//       },
//     );
//     if (response.statusCode == 200 || response.statusCode == 201) {
//       Navigator.push(context, MaterialPageRoute(builder: (context) => login()));
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Registration Successfull')));
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Registration failed')),
//       );
//     }
//   } catch (e) {
//     print(e);
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Network error occurred')),
//     );
//   }
// }

// class _usr_registrationState extends State<usr_registration>
//     with SingleTickerProviderStateMixin {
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
//     ).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
//     );

//     _animationController.forward();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     name.dispose();
//     email.dispose();
//     phone.dispose();
//     password.dispose();
//     usrname.dispose();
//     super.dispose();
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
//                 padding: const EdgeInsets.all(20.0),
//                 child: FadeTransition(
//                   opacity: _fadeAnimation,
//                   child: SlideTransition(
//                     position: _slideAnimation,
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         // Header with icon
//                         Container(
//                           width: 100,
//                           height: 100,
//                           decoration: BoxDecoration(
//                             color: Colors.white.withOpacity(0.1),
//                             shape: BoxShape.circle,
//                           ),
//                           child: const Icon(
//                             Icons.person_add_alt_1,
//                             size: 50,
//                             color: Colors.white,
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                         const Text(
//                           'Create Account',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 28,
//                             color: Colors.white,
//                             letterSpacing: 1.5,
//                           ),
//                         ),
//                         const Text(
//                           'Join Law Mate community',
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.white70,
//                             letterSpacing: 1,
//                           ),
//                         ),
//                         const SizedBox(height: 40),

//                         // Registration Form Card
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
//                                   'Registration',
//                                   style: TextStyle(
//                                     fontSize: 22,
//                                     fontWeight: FontWeight.bold,
//                                     color: Color(0xFF1A1A3D),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 5),
//                                 const Text(
//                                   'Please fill in your details',
//                                   style: TextStyle(
//                                     fontSize: 13,
//                                     color: Colors.grey,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 25),

//                                 // Full Name Field
//                                 _buildTextField(
//                                   controller: name,
//                                   label: 'Full Name',
//                                   icon: Icons.person_outline,
//                                   validator: (value) =>
//                                       value!.isEmpty ? "Enter your name" : null,
//                                 ),
//                                 const SizedBox(height: 16),

//                                 // Username Field
//                                 _buildTextField(
//                                   controller: usrname,
//                                   label: 'Username',
//                                   icon: Icons.badge_outlined,
//                                   validator: (value) => value!.isEmpty
//                                       ? "Enter your username"
//                                       : null,
//                                 ),
//                                 const SizedBox(height: 16),

//                                 // Email Field
//                                 _buildTextField(
//                                   controller: email,
//                                   label: 'Email Address',
//                                   icon: Icons.email_outlined,
//                                   keyboardType: TextInputType.emailAddress,
//                                   validator: (value) {
//                                     if (value!.isEmpty) {
//                                       return "Enter your email";
//                                     }
//                                     if (!value.contains('@') ||
//                                         !value.contains('.')) {
//                                       return "Enter a valid email";
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),

//                                 // Phone Field
//                                 _buildTextField(
//                                   controller: phone,
//                                   label: 'Phone Number',
//                                   icon: Icons.phone_outlined,
//                                   keyboardType: TextInputType.phone,
//                                   validator: (value) {
//                                     if (value!.isEmpty) {
//                                       return "Enter your phone number";
//                                     }
//                                     if (value.length < 10) {
//                                       return "Enter a valid phone number";
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),

//                                 // Password Field
//                                 _buildTextField(
//                                   controller: password,
//                                   label: 'Password',
//                                   icon: Icons.lock_outline,
//                                   isPassword: true,
//                                   validator: (value) {
//                                     if (value!.isEmpty) {
//                                       return "Enter your password";
//                                     }
//                                     if (value.length < 6) {
//                                       return "Password must be at least 6 characters";
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 30),

//                                 // Register Button
//                                 Container(
//                                   width: double.infinity,
//                                   height: 55,
//                                   decoration: BoxDecoration(
//                                     gradient: const LinearGradient(
//                                       colors: [
//                                         Color(0xFF4A3B94),
//                                         Color(0xFF6B4E9E)
//                                       ],
//                                     ),
//                                     borderRadius: BorderRadius.circular(15),
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: const Color(0xFF4A3B94)
//                                             .withOpacity(0.3),
//                                         spreadRadius: 1,
//                                         blurRadius: 10,
//                                         offset: const Offset(0, 5),
//                                       ),
//                                     ],
//                                   ),
//                                   child: ElevatedButton(
//                                     onPressed: isLoading
//                                         ? null
//                                         : () async {
//                                             if (formkey.currentState!
//                                                 .validate()) {
//                                               setState(() {
//                                                 isLoading = true;
//                                               });
//                                               await post_reg(context);
//                                               setState(() {
//                                                 isLoading = false;
//                                               });
//                                             }
//                                           },
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: Colors.transparent,
//                                       shadowColor: Colors.transparent,
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius:
//                                             BorderRadius.circular(15),
//                                       ),
//                                     ),
//                                     child: isLoading
//                                         ? const CircularProgressIndicator(
//                                             color: Colors.white)
//                                         : const Text(
//                                             'Create Account',
//                                             style: TextStyle(
//                                               fontSize: 18,
//                                               fontWeight: FontWeight.bold,
//                                               color: Colors.white,
//                                             ),
//                                           ),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 20),

//                                 // Login Link
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     const Text(
//                                       'Already have an account?',
//                                       style: TextStyle(color: Colors.grey),
//                                     ),
//                                     TextButton(
//                                       onPressed: () {
//                                         Navigator.pushReplacement(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (context) => login(),
//                                           ),
//                                         );
//                                       },
//                                       child: const Text(
//                                         'Sign In',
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

//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     TextInputType? keyboardType,
//     String? Function(String?)? validator,
//     bool isPassword = false,
//   }) {
//     return TextFormField(
//       controller: controller,
//       obscureText: isPassword ? visible : false,
//       keyboardType: keyboardType,
//       validator: validator,
//       style: const TextStyle(color: Color(0xFF1A1A3D)),
//       decoration: InputDecoration(
//         labelText: label,
//         labelStyle: const TextStyle(color: Colors.grey),
//         prefixIcon: Icon(
//           icon,
//           color: const Color(0xFF4A3B94),
//           size: 22,
//         ),
//         suffixIcon: isPassword
//             ? IconButton(
//                 onPressed: () {
//                   setState(() {
//                     visible = !visible;
//                   });
//                 },
//                 icon: Icon(
//                   visible ? Icons.visibility_off : Icons.visibility,
//                   color: const Color(0xFF4A3B94),
//                 ),
//               )
//             : null,
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(15),
//           borderSide: const BorderSide(color: Colors.grey),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(15),
//           borderSide: const BorderSide(color: Color(0xFF4A3B94), width: 2),
//         ),
//         filled: true,
//         fillColor: Colors.grey.withOpacity(0.05),
//         contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//       ),
//     );
//   }
// }

import 'package:advocatebooking/user/login.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class usr_registration extends StatefulWidget {
  const usr_registration({super.key});

  @override
  State<usr_registration> createState() => _usr_registrationState();
}

TextEditingController name = TextEditingController();
TextEditingController email = TextEditingController();
TextEditingController phone = TextEditingController();
TextEditingController password = TextEditingController();
TextEditingController usrname = TextEditingController();
final formkey = GlobalKey<FormState>();
Dio dio = Dio();
String baseurl = '';

Future<void> post_reg(context) async {
  try {
    final response = await dio.post(
      '$baseurl/user_api/',
      data: {
        'Name': name.text,
        'Email': email.text,
        'Phone': phone.text,
        'Password': password.text,
        'Username': usrname.text,
      },
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => login()));
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Registration Successfull')));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Registration failed')));
    }
  } catch (e) {
    print(e);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Network error occurred')));
    print(e);
  }
}

class _usr_registrationState extends State<usr_registration>
    with SingleTickerProviderStateMixin {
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
    name.dispose();
    email.dispose();
    phone.dispose();
    password.dispose();
    usrname.dispose();
    super.dispose();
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
          'Create Account',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
        centerTitle: true,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Form(
            key: formkey,
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                // ── PERSONAL DETAILS SECTION ──
                _buildSectionHeader('Personal Details'),
                _buildSectionCard([
                  _buildStyledField(
                    controller: name,
                    label: 'Full Name',
                    icon: Icons.person_outline,
                    isRequired: true,
                    validator: (value) =>
                        value!.isEmpty ? "Enter your name" : null,
                  ),
                  _buildStyledField(
                    controller: usrname,
                    label: 'Username',
                    icon: Icons.badge_outlined,
                    isRequired: true,
                    validator: (value) =>
                        value!.isEmpty ? "Enter your username" : null,
                  ),
                  _buildStyledField(
                    controller: email,
                    label: 'Email Address',
                    icon: Icons.email_outlined,
                    isRequired: true,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value!.isEmpty) return "Enter your email";
                      if (!value.contains('@') || !value.contains('.')) {
                        return "Enter a valid email";
                      }
                      return null;
                    },
                  ),
                  _buildStyledField(
                    controller: phone,
                    label: 'Phone Number',
                    icon: Icons.phone_outlined,
                    isRequired: true,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value!.isEmpty) return "Enter your phone number";
                      if (value.length < 10)
                        return "Enter a valid phone number";
                      return null;
                    },
                  ),
                  _buildStyledField(
                    controller: password,
                    label: 'Password',
                    icon: Icons.lock_outline,
                    isRequired: true,
                    isPassword: true,
                    validator: (value) {
                      if (value!.isEmpty) return "Enter your password";
                      if (value.length < 6) {
                        return "Password must be at least 6 characters";
                      }
                      return null;
                    },
                  ),
                ]),

                // ── INFO NOTE ──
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
                    child: const Text(
                      'Your account will be created instantly.\nYou can login once registration is complete.',
                      style: TextStyle(
                        fontSize: 12,
                        color: labelColor,
                        height: 1.6,
                      ),
                    ),
                  ),
                ),

                // ── REGISTER BUTTON ──
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () async {
                              if (formkey.currentState!.validate()) {
                                setState(() => isLoading = true);
                                await post_reg(context);
                                setState(() => isLoading = false);
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryBlue,
                        disabledBackgroundColor: primaryBlue.withOpacity(0.6),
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
                              'Create Account',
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

                // ── LOGIN LINK ──
                Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Already have an account? ',
                        style: TextStyle(color: labelColor, fontSize: 13),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => login()),
                          );
                        },
                        child: const Text(
                          'Login >',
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

  // ─── Section Card ─────────────────────────────────────────────────────────
  Widget _buildSectionCard(List<Widget> children) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Column(children: children),
    );
  }

  // ─── Styled Text Field ────────────────────────────────────────────────────
  Widget _buildStyledField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isRequired = false,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword ? visible : false,
        keyboardType: keyboardType,
        validator: validator,
        style: const TextStyle(
          color: inputTextColor,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        decoration: InputDecoration(
          label: isRequired
              ? RichText(
                  text: TextSpan(
                    text: label,
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                    children: const [
                      TextSpan(
                        text: ' *',
                        style: TextStyle(
                          color: requiredRed,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                )
              : Text(label),
          prefixIcon: Icon(icon, color: accentBlue, size: 20),
          suffixIcon: isPassword
              ? IconButton(
                  onPressed: () => setState(() => visible = !visible),
                  icon: Icon(
                    visible ? Icons.visibility_off : Icons.visibility,
                    color: accentBlue,
                    size: 20,
                  ),
                )
              : null,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: borderColor, width: 1.2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: accentBlue, width: 1.8),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: requiredRed, width: 1.2),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: requiredRed, width: 1.8),
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
          labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        ),
      ),
    );
  }
}
