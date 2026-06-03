// import 'dart:io';
// import 'package:advocatebooking/user/login.dart';
// import 'package:advocatebooking/user/registration.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:file_picker/file_picker.dart';

// class advocate_registration extends StatefulWidget {
//   const advocate_registration({super.key});

//   @override
//   State<advocate_registration> createState() => _advocate_registrationState();
// }

// class _advocate_registrationState extends State<advocate_registration>
//     with SingleTickerProviderStateMixin {
//   bool visible = true;
//   bool isLoading = false;
//   File? _image;

//   final ImagePicker _picker = ImagePicker();
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _addressController = TextEditingController();
//   final TextEditingController _expertiseController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _usrnameController = TextEditingController();
//   final TextEditingController filecontroller = TextEditingController();
//   final TextEditingController Qualification = TextEditingController();
//   final TextEditingController Experience = TextEditingController();
//   final TextEditingController _courtLocationController =
//       TextEditingController();
//   final TextEditingController _barCouncilIdController = TextEditingController();
//   final TextEditingController _consultationFeeController =
//       TextEditingController();

//   final _formKey = GlobalKey<FormState>();

//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;

//   Dio dio = Dio();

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

//     _slideAnimation =
//         Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
//           CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
//         );

//     _animationController.forward();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _addressController.dispose();
//     _expertiseController.dispose();
//     _passwordController.dispose();
//     _usrnameController.dispose();
//     _courtLocationController.dispose();
//     _barCouncilIdController.dispose();
//     _consultationFeeController.dispose();
//     super.dispose();
//   }

//   Future<void> _pickImage() async {
//     final XFile? pickedFile = await _picker.pickImage(
//       source: ImageSource.gallery,
//       imageQuality: 80,
//     );
//     if (pickedFile != null) {
//       setState(() {
//         _image = File(pickedFile.path);
//       });
//     }
//   }

//   File? selectedFile;
//   String selectedFileName = "No file selected";

//   Future<void> pickPDF() async {
//     try {
//       FilePickerResult? result = await FilePicker.platform.pickFiles(
//         type: FileType.custom,
//         allowedExtensions: ['pdf'],
//       );

//       if (result != null && result.files.single.path != null) {
//         setState(() {
//           selectedFile = File(result.files.single.path!);
//           selectedFileName = result.files.single.name; // 👈 store file name
//         });
//       }
//     } catch (e) {
//       print("Error picking PDF: $e");
//     }
//   }

//   File? barFile;
//   String barFileName = "No bar council file selected";

//   Future<void> pickBarFile() async {
//     try {
//       FilePickerResult? result = await FilePicker.platform.pickFiles(
//         type: FileType.custom,
//         allowedExtensions: ['pdf'],
//       );

//       if (result != null && result.files.single.path != null) {
//         setState(() {
//           barFile = File(result.files.single.path!);
//           barFileName = result.files.single.name;
//         });
//       }
//     } catch (e) {
//       print("Error picking Bar file: $e");
//     }
//   }

//   Future<void> post_advreg(BuildContext context) async {
//     if (_image == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please select a profile image'),
//           backgroundColor: Colors.orange,
//         ),
//       );
//       return;
//     }

//     setState(() {
//       isLoading = true;
//     });

//     try {
//       String fileName = _image!.path.split('/').last;

//       FormData formData = FormData.fromMap({
//         'Name': _nameController.text,
//         'Email': _emailController.text,
//         'Phone': _phoneController.text,
//         'Address': _addressController.text,
//         'Qualification': Qualification.text,
//         'Experience': Experience.text,
//         'Expertise': _expertiseController.text,
//         'courtlocation': _courtLocationController.text,
//         'Barcouncilid': _barCouncilIdController.text,
//         'consultationfee': _consultationFeeController.text,
//         'Username':_usrnameController.text,
//         'Password':_passwordController.text,

//         'image': await MultipartFile.fromFile(
//           _image!.path,
//           filename: _image!.path.split('/').last,
//         ),

//         if (selectedFile != null)
//           'File': await MultipartFile.fromFile(
//             selectedFile!.path,
//             filename: selectedFile!.path.split('/').last,
//           ),

//         if (barFile != null)
//           'BarFile': await MultipartFile.fromFile(
//             barFile!.path,
//             filename: barFile!.path.split('/').last,
//           ),
//       });

//       final response = await dio.post(
//         '$baseurl/AdvocateAPI/',
//         data: formData,
//         options: Options(headers: {'Content-Type': 'multipart/form-data'}),
//       );

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const login()),
//         );
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Registration successful'),
//             backgroundColor: Colors.green,
//           ),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Registration failed'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     } catch (e) {
//       print('Error: $e');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Network error: ${e.toString()}'),
//           backgroundColor: Colors.red,
//         ),
//       );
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
//                             Icons.gavel,
//                             size: 50,
//                             color: Colors.white,
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                         const Text(
//                           'Advocate Registration',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 26,
//                             color: Colors.white,
//                             letterSpacing: 1.5,
//                           ),
//                         ),
//                         const Text(
//                           'Join as a legal professional',
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.white70,
//                             letterSpacing: 1,
//                           ),
//                         ),
//                         const SizedBox(height: 30),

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
//                             key: _formKey,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Text(
//                                   'Professional Details',
//                                   style: TextStyle(
//                                     fontSize: 20,
//                                     fontWeight: FontWeight.bold,
//                                     color: Color(0xFF1A1A3D),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 5),
//                                 const Text(
//                                   'Please fill in your information',
//                                   style: TextStyle(
//                                     fontSize: 13,
//                                     color: Colors.grey,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 25),

//                                 // Profile Image Upload Section
//                                 Center(
//                                   child: Column(
//                                     children: [
//                                       GestureDetector(
//                                         onTap: _pickImage,
//                                         child: Stack(
//                                           children: [
//                                             Container(
//                                               width: 120,
//                                               height: 120,
//                                               decoration: BoxDecoration(
//                                                 shape: BoxShape.circle,
//                                                 border: Border.all(
//                                                   color: const Color(
//                                                     0xFF4A3B94,
//                                                   ),
//                                                   width: 3,
//                                                 ),
//                                                 boxShadow: [
//                                                   BoxShadow(
//                                                     color: const Color(
//                                                       0xFF4A3B94,
//                                                     ).withOpacity(0.3),
//                                                     spreadRadius: 2,
//                                                     blurRadius: 10,
//                                                     offset: const Offset(0, 5),
//                                                   ),
//                                                 ],
//                                               ),
//                                               child: CircleAvatar(
//                                                 radius: 60,
//                                                 backgroundColor: Colors.grey
//                                                     .withOpacity(0.1),
//                                                 backgroundImage: _image != null
//                                                     ? FileImage(_image!)
//                                                     : null,
//                                                 child: _image == null
//                                                     ? Column(
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .center,
//                                                         children: const [
//                                                           Icon(
//                                                             Icons.camera_alt,
//                                                             size: 40,
//                                                             color: Color(
//                                                               0xFF4A3B94,
//                                                             ),
//                                                           ),
//                                                           SizedBox(height: 5),
//                                                           Text(
//                                                             'Upload Photo',
//                                                             style: TextStyle(
//                                                               fontSize: 12,
//                                                               color: Color(
//                                                                 0xFF4A3B94,
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       )
//                                                     : null,
//                                               ),
//                                             ),
//                                             if (_image != null)
//                                               const Positioned(
//                                                 bottom: 0,
//                                                 right: 0,
//                                                 child: CircleAvatar(
//                                                   radius: 18,
//                                                   backgroundColor: Color(
//                                                     0xFF4A3B94,
//                                                   ),
//                                                   child: Icon(
//                                                     Icons.edit,
//                                                     size: 18,
//                                                     color: Colors.white,
//                                                   ),
//                                                 ),
//                                               ),
//                                           ],
//                                         ),
//                                       ),
//                                       const SizedBox(height: 10),
//                                       Text(
//                                         _image == null
//                                             ? 'Tap to upload profile photo'
//                                             : 'Tap to change photo',
//                                         style: TextStyle(
//                                           color: Colors.grey[600],
//                                           fontSize: 12,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 const SizedBox(height: 30),

//                                 // Full Name
//                                 _buildTextField(
//                                   controller: _nameController,
//                                   label: 'Full Name',
//                                   icon: Icons.person_outline,
//                                   validator: (value) {
//                                     if (value == null || value.isEmpty) {
//                                       return 'Enter your full name';
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),

//                                 // Username
//                                 _buildTextField(
//                                   controller: _usrnameController,
//                                   label: 'Username',
//                                   icon: Icons.badge_outlined,
//                                   validator: (value) {
//                                     if (value == null || value.isEmpty) {
//                                       return 'Enter your username';
//                                     }
//                                     if (value.length < 4) {
//                                       return 'Username must be at least 4 characters';
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),

//                                 // Email
//                                 _buildTextField(
//                                   controller: _emailController,
//                                   label: 'Email Address',
//                                   icon: Icons.email_outlined,
//                                   keyboardType: TextInputType.emailAddress,
//                                   validator: (value) {
//                                     if (value == null || value.isEmpty) {
//                                       return 'Enter your email';
//                                     }
//                                     if (!value.contains('@') ||
//                                         !value.contains('.')) {
//                                       return 'Enter a valid email';
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),

//                                 // Phone Number
//                                 _buildTextField(
//                                   controller: _phoneController,
//                                   label: 'Phone Number',
//                                   icon: Icons.phone_outlined,
//                                   keyboardType: TextInputType.phone,
//                                   validator: (value) {
//                                     if (value == null || value.isEmpty) {
//                                       return 'Enter your phone number';
//                                     }
//                                     if (value.length < 10) {
//                                       return 'Enter a valid 10-digit number';
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),

//                                 // Address
//                                 _buildTextField(
//                                   controller: _addressController,
//                                   label: 'Place',
//                                   icon: Icons.location_on_outlined,
//                                   maxLines: 1,
//                                   validator: (value) {
//                                     if (value == null || value.isEmpty) {
//                                       return 'Enter your Place';
//                                     }
//                                     return null;
//                                   },
//                                 ),

//                                 const SizedBox(height: 16),
//                                 _buildTextField(
//                                   controller: Qualification,
//                                   label: 'Qualification',
//                                   icon: Icons.school_outlined,
//                                   maxLines: 1,
//                                   validator: (value) {
//                                     if (value == null || value.isEmpty) {
//                                       return 'Enter your Qualification';
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),
//                                 _buildTextField(
//                                   controller: Experience,
//                                   label: 'Experiance',
//                                   icon: Icons.work_history_rounded,
//                                   maxLines: 1,
//                                   validator: (value) {
//                                     if (value == null || value.isEmpty) {
//                                       return 'Enter your Experience';
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),

//                                 // Expertise
//                                 _buildTextField(
//                                   controller: _expertiseController,
//                                   label: 'Area of Expertise',
//                                   icon: Icons.work_outline,
//                                   validator: (value) {
//                                     if (value == null || value.isEmpty) {
//                                       return 'Enter your expertise area';
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),

//                                 _buildTextField(
//                                   controller: _courtLocationController,
//                                   label: 'Court Location',
//                                   icon: Icons.account_balance_outlined,
//                                   validator: (value) {
//                                     if (value == null || value.isEmpty) {
//                                       return 'Enter court location';
//                                     }
//                                     return null;
//                                   },
//                                 ),

//                                 const SizedBox(height: 16),

//                                 _buildTextField(
//                                   controller: _barCouncilIdController,
//                                   label: 'Bar Council ID',
//                                   icon: Icons.badge,
//                                   validator: (value) {
//                                     if (value == null || value.isEmpty) {
//                                       return 'Enter Bar Council ID';
//                                     }
//                                     return null;
//                                   },
//                                 ),

//                                 const SizedBox(height: 16),

//                                 _buildTextField(
//                                   controller: _consultationFeeController,
//                                   label: 'Consultation Fee',
//                                   icon: Icons.currency_rupee,
//                                   keyboardType: TextInputType.number,
//                                   validator: (value) {
//                                     if (value == null || value.isEmpty) {
//                                       return 'Enter consultation fee';
//                                     }
//                                     return null;
//                                   },
//                                 ),

//                                 const SizedBox(height: 16),
//                                 // Password
//                                 _buildTextField(
//                                   controller: _passwordController,
//                                   label: 'Password',
//                                   icon: Icons.lock_outline,
//                                   isPassword: true,
//                                   validator: (value) {
//                                     if (value == null || value.isEmpty) {
//                                       return 'Enter your password';
//                                     }
//                                     if (value.length < 6) {
//                                       return 'Password must be at least 6 characters';
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),
//                                 Row(
//                                   children: [
//                                     TextButton(
//                                       onPressed: () {
//                                         pickPDF();
//                                       },
//                                       style: TextButton.styleFrom(
//                                         backgroundColor: Color(0xFF6B4E9E),
//                                         foregroundColor: Colors.white,
//                                       ),
//                                       child: Text('Pick File'),
//                                     ),
//                                     SizedBox(width: 10),
//                                     Expanded(
//                                       child: Text(
//                                         selectedFileName,
//                                         overflow: TextOverflow
//                                             .ellipsis, // 👈 prevents overflow
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 10),

//                                 Row(
//                                   children: [
//                                     TextButton(
//                                       onPressed: () {
//                                         pickBarFile();
//                                       },
//                                       style: TextButton.styleFrom(
//                                         backgroundColor: Color(0xFF6B4E9E),
//                                         foregroundColor: Colors.white,
//                                       ),
//                                       child: Text('Pick Bar Council File'),
//                                     ),
//                                     SizedBox(width: 10),
//                                     Expanded(
//                                       child: Text(
//                                         barFileName,
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ),
//                                   ],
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
//                                         Color(0xFF6B4E9E),
//                                       ],
//                                     ),
//                                     borderRadius: BorderRadius.circular(15),
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: const Color(
//                                           0xFF4A3B94,
//                                         ).withOpacity(0.3),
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
//                                             if (_formKey.currentState!
//                                                 .validate()) {
//                                               post_advreg(context);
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
//                                         ? const CircularProgressIndicator(
//                                             color: Colors.white,
//                                           )
//                                         : const Text(
//                                             'Register as Advocate',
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
//                                             builder: (context) => const login(),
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
//     int maxLines = 1,
//   }) {
//     return TextFormField(
//       controller: controller,
//       obscureText: isPassword ? visible : false,
//       keyboardType: keyboardType,
//       validator: validator,
//       maxLines: maxLines,
//       style: const TextStyle(color: Color(0xFF1A1A3D)),
//       decoration: InputDecoration(
//         labelText: label,
//         labelStyle: const TextStyle(color: Colors.grey),
//         prefixIcon: Icon(icon, color: const Color(0xFF4A3B94), size: 22),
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
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 20,
//           vertical: 16,
//         ),
//       ),
//     );
//   }
// }


import 'dart:io';
import 'package:advocatebooking/user/login.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';

class advocate_registration extends StatefulWidget {
  const advocate_registration({super.key});

  @override
  State<advocate_registration> createState() => _advocate_registrationState();
}

class _advocate_registrationState extends State<advocate_registration>
    with SingleTickerProviderStateMixin {
  bool visible = true;
  bool isLoading = false;
  File? _image;

  final ImagePicker _picker = ImagePicker();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _expertiseController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _usrnameController = TextEditingController();
  final TextEditingController filecontroller = TextEditingController();
  final TextEditingController Qualification = TextEditingController();
  final TextEditingController Experience = TextEditingController();
  final TextEditingController _courtLocationController =
      TextEditingController();
  final TextEditingController _barCouncilIdController = TextEditingController();
  final TextEditingController _consultationFeeController =
      TextEditingController();

  final _formKey = GlobalKey<FormState>();

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  Dio dio = Dio();

  // Color palette matching the image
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
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _expertiseController.dispose();
    _passwordController.dispose();
    _usrnameController.dispose();
    _courtLocationController.dispose();
    _barCouncilIdController.dispose();
    _consultationFeeController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  File? selectedFile;
  String selectedFileName = "No file chosen";

  Future<void> pickPDF() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result != null && result.files.single.path != null) {
        setState(() {
          selectedFile = File(result.files.single.path!);
          selectedFileName = result.files.single.name;
        });
      }
    } catch (e) {
      print("Error picking PDF: $e");
    }
  }

  File? barFile;
  String barFileName = "No file chosen";

  Future<void> pickBarFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result != null && result.files.single.path != null) {
        setState(() {
          barFile = File(result.files.single.path!);
          barFileName = result.files.single.name;
        });
      }
    } catch (e) {
      print("Error picking Bar file: $e");
    }
  }

  Future<void> post_advreg(BuildContext context) async {
    if (_image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a profile image'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      String fileName = _image!.path.split('/').last;

      FormData formData = FormData.fromMap({
        'Name': _nameController.text,
        'Email': _emailController.text,
        'Phone': _phoneController.text,
        'Address': _addressController.text,
        'Qualification': Qualification.text,
        'Experience': Experience.text,
        'Expertise': _expertiseController.text,
        'courtlocation': _courtLocationController.text,
        'Barcouncilid': _barCouncilIdController.text,
        'consultationfee': _consultationFeeController.text,
        'Username': _usrnameController.text,
        'Password': _passwordController.text,

        'image': await MultipartFile.fromFile(
          _image!.path,
          filename: _image!.path.split('/').last,
        ),

        if (selectedFile != null)
          'File': await MultipartFile.fromFile(
            selectedFile!.path,
            filename: selectedFile!.path.split('/').last,
          ),

        if (barFile != null)
          'BarFile': await MultipartFile.fromFile(
            barFile!.path,
            filename: barFile!.path.split('/').last,
          ),
      });

      final response = await dio.post(
        '$baseurl/AdvocateAPI/',
        data: formData,
        options: Options(headers: {'Content-Type': 'multipart/form-data'}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const login()),
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Registration successful'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Registration failed'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      print('Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Network error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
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
          'Advocate Registration',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white.withOpacity(0.2),
                backgroundImage: _image != null ? FileImage(_image!) : null,
                child: _image == null
                    ? const Icon(Icons.person, color: Colors.white, size: 22)
                    : null,
              ),
            ),
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Form(
            key: _formKey,
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                // ── PERSONAL DETAILS SECTION ──
                _buildSectionHeader('Personal Details'),
                _buildSectionCard([
                  _buildStyledField(
                    controller: _nameController,
                    label: 'Full Name',
                    icon: Icons.person_outline,
                    isRequired: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter your full name';
                      return null;
                    },
                  ),
                  _buildStyledField(
                    controller: _emailController,
                    label: 'Email ID',
                    icon: Icons.email_outlined,
                    isRequired: true,
                    keyboardType: TextInputType.emailAddress,
                   
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter your email';
                      if (!value.contains('@') || !value.contains('.')) return 'Enter a valid email';
                      return null;
                    },
                  ),
                  _buildStyledField(
                    controller: _phoneController,
                    label: 'Mobile Number',
                    icon: Icons.phone_android_outlined,
                    isRequired: true,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter your phone number';
                      if (value.length < 10) return 'Enter a valid 10-digit number';
                      return null;
                    },
                  ),
                  _buildStyledField(
                    controller: _usrnameController,
                    label: 'Username',
                    icon: Icons.badge_outlined,
                    isRequired: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter your username';
                      if (value.length < 4) return 'Username must be at least 4 characters';
                      return null;
                    },
                  ),
                  _buildStyledField(
                    controller: _passwordController,
                    label: 'Password',
                    icon: Icons.lock_outline,
                    isRequired: true,
                    isPassword: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter your password';
                      if (value.length < 6) return 'Password must be at least 6 characters';
                      return null;
                    },
                  ),
                ]),

                // ── PROFESSIONAL DETAILS SECTION ──
                _buildSectionHeader('Professional Details'),
                _buildSectionCard([
                  _buildStyledField(
                    controller: _barCouncilIdController,
                    label: 'Bar Council ID',
                    icon: Icons.badge,
                    isRequired: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter Bar Council ID';
                      return null;
                    },
                  ),
                  _buildStyledField(
                    controller: _expertiseController,
                    label: 'Specialization',
                    icon: Icons.work_outline,
                    isRequired: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter your expertise area';
                      return null;
                    },
                  ),
                  _buildStyledField(
                    controller: Experience,
                    label: 'Experience',
                    icon: Icons.work_history_rounded,
                    isRequired: true,
                    hintText: 'Years',
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter your Experience';
                      return null;
                    },
                  ),
                  _buildStyledField(
                    controller: Qualification,
                    label: 'Qualification',
                    icon: Icons.school_outlined,
                    isRequired: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter your Qualification';
                      return null;
                    },
                  ),
                  _buildStyledField(
                    controller: _consultationFeeController,
                    label: 'Consultation Fee',
                    icon: Icons.currency_rupee,
                    isRequired: true,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter consultation fee';
                      return null;
                    },
                  ),
                ]),

                // ── LOCATION DETAILS SECTION ──
                _buildSectionHeader('Location Details'),
                _buildSectionCard([
                  _buildStyledField(
                    controller: _courtLocationController,
                    label: 'Court Location',
                    icon: Icons.account_balance_outlined,
                    isRequired: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter court location';
                      return null;
                    },
                  ),
                  _buildStyledField(
                    controller: _addressController,
                    label: 'City',
                    icon: Icons.location_city_outlined,
                    isRequired: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter your city';
                      return null;
                    },
                  ),
                ]),

                // ── UPLOAD DOCUMENTS SECTION ──
                _buildSectionHeader('Upload Verification Documents (Optional):'),
                _buildSectionCard([
                  _buildFilePickerRow(
                    label: 'Bar Council Certificate',
                    icon: Icons.picture_as_pdf_outlined,
                    fileName: barFileName,
                    onTap: pickBarFile,
                  ),
                  const SizedBox(height: 12),
                  _buildFilePickerRow(
                    label: 'ID Proof',
                    icon: Icons.description_outlined,
                    fileName: selectedFileName,
                    onTap: pickPDF,
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: lightBlue,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: borderColor),
                    ),
                    child: const Text(
                      'Your registration will be submitted for admin approval.\nYou can login once your account is verified.',
                      style: TextStyle(
                        fontSize: 12,
                        color: labelColor,
                        height: 1.6,
                      ),
                    ),
                  ),
                ]),

                // ── REGISTER BUTTON ──
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                post_advreg(context);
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
                              'Register',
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
                        'Already registered? ',
                        style: TextStyle(
                          color: labelColor,
                          fontSize: 13,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const login(),
                            ),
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
      child: Column(
        children: children,
      ),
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
    int maxLines = 1,
    String? hintText,
    Widget? trailingWidget,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword ? visible : false,
        keyboardType: keyboardType,
        validator: validator,
        maxLines: maxLines,
        style: const TextStyle(
          color: inputTextColor,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        decoration: InputDecoration(
          labelText: isRequired ? null : label,
          hintText: isRequired ? hintText ?? label : hintText,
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
              : null,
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
              : trailingWidget,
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
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        ),
      ),
    );
  }


  // ─── File Picker Row ──────────────────────────────────────────────────────
  Widget _buildFilePickerRow({
    required String label,
    required IconData icon,
    required String fileName,
    required VoidCallback onTap,
  }) {
    return Row(
      children: [
        Icon(icon, color: accentBlue, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: inputTextColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 8),
        OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            side: const BorderSide(color: Color(0xFF9E9E9E), width: 1),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text(
            'Choose File',
            style: TextStyle(
              color: inputTextColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            fileName,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }
}
