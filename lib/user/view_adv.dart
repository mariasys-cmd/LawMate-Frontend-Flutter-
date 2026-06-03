// // import 'dart:io';
// // import 'package:advocatebooking/user/adv_fulldetails.dart';
// // import 'package:advocatebooking/user/login.dart'; // ✅ contains baseurl, loginid, advocateid
// // import 'package:advocatebooking/user/registration.dart';
// // import 'package:advocatebooking/user/sugg%20ai.dart';
// // import 'package:dio/dio.dart';
// // import 'package:file_picker/file_picker.dart';
// // import 'package:flutter/material.dart';

// // class view_adv extends StatefulWidget {
// //   const view_adv({super.key});

// //   @override
// //   State<view_adv> createState() => _view_advState();
// // }

// // Dio dio = Dio();
// // List<dynamic> advocates = [];
// // Map<String, bool> hasUploadedCaseFile = {};
// // Map<String, int> caseFileIds = {};
// // int? advocateid; // <-- keep this global as you want

// // class _view_advState extends State<view_adv> {
// //   @override
// //   void initState() {
// //     super.initState();
// //     get_adv(context);
// //   }

// //   Future<void> get_adv(context) async {
// //     try {
// //       final response = await dio.get('$baseurl/ViewAdvocates/');
// //       if (response.statusCode == 200 || response.statusCode == 201) {
// //         print(response.data);
// //         setState(() {
// //           // Removed the problematic line below:
// //           // advocateid = response.data['id'];

// //           advocates = response.data;
// //           for (var adv in advocates) {
// //             hasUploadedCaseFile[adv['id'].toString()] = false;
// //           }
// //         });
// //       } else {
// //         print('Failed to fetch advocates');
// //       }
// //     } catch (e) {
// //       print(e);
// //     }
// //   }

// //   void _showUploadDialog(String advId) {
// //     final _formKey = GlobalKey<FormState>();
// //     String caseType = '';
// //     String caseDescription = '';
// //     File? file;
// //     String? fileName;

// //     showDialog(
// //       context: context,
// //       builder: (BuildContext context) {
// //         return StatefulBuilder(
// //           builder: (context, setState) {
// //             return AlertDialog(
// //               title: Text('Upload Case File'),
// //               content: Form(
// //                 key: _formKey,
// //                 child: SingleChildScrollView(
// //                   child: Column(
// //                     mainAxisSize: MainAxisSize.min,
// //                     children: [
// //                    DropdownButtonFormField<String>(
// //   isExpanded: true, // ⭐ REQUIRED to stop right overflow
// //   value: caseType.isEmpty ? null : caseType,
// //   onChanged: (value) {
// //     setState(() {
// //       caseType = value!;
// //     });
// //   },
// //   decoration: const InputDecoration(
// //     labelText: 'Case Type',
// //     border: OutlineInputBorder(),
// //   ),
// //   items: const [
// //     DropdownMenuItem(
// //       value: 'Divorce Case',
// //       child: Text('Divorce Case', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Criminal Case',
// //       child: Text('Criminal Case', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Civil Suit',
// //       child: Text('Civil Suit', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Property Dispute',
// //       child: Text('Property Dispute', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Child Custody Case',
// //       child: Text('Child Custody Case', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Domestic Violence Case',
// //       child: Text('Domestic Violence Case', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Maintenance / Alimony Case',
// //       child: Text('Maintenance / Alimony Case', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Dowry Harassment Case',
// //       child: Text('Dowry Harassment Case', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Cheque Bounce Case (NI Act)',
// //       child: Text('Cheque Bounce Case (NI Act)', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Motor Accident Claim (MACT)',
// //       child: Text('Motor Accident Claim (MACT)', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Consumer Complaint',
// //       child: Text('Consumer Complaint', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Labour / Employment Dispute',
// //       child: Text('Labour / Employment Dispute', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Landlord Tenant Dispute',
// //       child: Text('Landlord Tenant Dispute', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Will & Succession Case',
// //       child: Text('Will & Succession Case', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Insolvency / Bankruptcy Case',
// //       child: Text('Insolvency / Bankruptcy Case', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Company / Corporate Case',
// //       child: Text('Company / Corporate Case', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Intellectual Property Case',
// //       child: Text('Intellectual Property Case', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Tax / Revenue Case',
// //       child: Text('Tax / Revenue Case', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Writ Petition',
// //       child: Text('Writ Petition', overflow: TextOverflow.ellipsis),
// //     ),
// //     DropdownMenuItem(
// //       value: 'Bail Application',
// //       child: Text('Bail Application', overflow: TextOverflow.ellipsis),
// //     ),
// //   ],
// //   validator: (value) {
// //     if (value == null || value.isEmpty) {
// //       return 'Please select a case type';
// //     }
// //     return null;
// //   },
// // ),

// //                       SizedBox(height: 10),
// //                       TextFormField(
// //                         onChanged: (value) {
// //                           setState(() {
// //                             caseDescription = value;
// //                           });
// //                         },
// //                         decoration: InputDecoration(
// //                           labelText: 'Case Description',
// //                           border: OutlineInputBorder(),
// //                         ),
// //                         maxLines: 3,
// //                         validator: (value) {
// //                           if (value == null || value.isEmpty) {
// //                             return 'Please provide a case description';
// //                           }
// //                           return null;
// //                         },
// //                       ),
// //                       SizedBox(height: 10),
// //                       ElevatedButton(
// //                         onPressed: () async {
// //                           FilePickerResult? result = await FilePicker.platform
// //                               .pickFiles(
// //                                 type: FileType.custom,
// //                                 allowedExtensions: ['pdf'],
// //                               );
// //                           if (result != null &&
// //                               result.files.single.path != null) {
// //                             setState(() {
// //                               file = File(result.files.single.path!);
// //                               fileName = result.files.single.name;
// //                             });
// //                           }
// //                         },
// //                         child: Text('Select PDF File'),
// //                       ),
// //                       if (fileName != null)
// //                         Padding(
// //                           padding: const EdgeInsets.only(top: 8.0),
// //                           child: Text(
// //                             'Selected: $fileName',
// //                             style: TextStyle(fontStyle: FontStyle.italic),
// //                           ),
// //                         ),
// //                       SizedBox(height: 10),
// //                       ElevatedButton(
// //                         onPressed: () async {
// //                           if (_formKey.currentState!.validate()) {
// //                             if (file != null) {
// //                               try {
// //                                 FormData formData = FormData.fromMap({
// //                                   'File': await MultipartFile.fromFile(
// //                                     file!.path,
// //                                   ),
// //                                   'Casetype': caseType,
// //                                   'Discription': caseDescription,
// //                                 });

// //                                 final response = await dio.post(
// //                                   '$baseurl/CaseFilepost/$loginid/',
// //                                   data: formData,
// //                                 );

// //                                 if (response.statusCode == 200 ||
// //                                     response.statusCode == 201) {
// //                                   int caseFileId = response.data['id'];

// //                                   Navigator.pop(context);
// //                                   ScaffoldMessenger.of(context).showSnackBar(
// //                                     SnackBar(
// //                                       content: Text(
// //                                         'File uploaded successfully!',
// //                                       ),
// //                                     ),
// //                                   );

// //                                   setState(() {
// //                                     hasUploadedCaseFile[advId] = true;
// //                                     caseFileIds[advId] = caseFileId;
// //                                   });
// //                                 } else {
// //                                   ScaffoldMessenger.of(context).showSnackBar(
// //                                     SnackBar(
// //                                       content: Text('Failed to upload file'),
// //                                     ),
// //                                   );
// //                                 }
// //                               } catch (e) {
// //                                 print(e);
// //                                 ScaffoldMessenger.of(context).showSnackBar(
// //                                   SnackBar(
// //                                     content: Text('Error during upload'),
// //                                   ),
// //                                 );
// //                               }
// //                             } else {
// //                               ScaffoldMessenger.of(context).showSnackBar(
// //                                 SnackBar(
// //                                   content: Text('Please select a PDF file'),
// //                                 ),
// //                               );
// //                             }
// //                           }
// //                         },
// //                         child: Text('Upload'),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //             );
// //           },
// //         );
// //       },
// //     );
// //   }

// //   Future<void> send_request(
// //     BuildContext context,
// //     int advocateId,
// //     int caseFileId,
// //   ) async {
// //     try {
// //       advocateid = advocateId; // ✅ Store globally so other pages can use it

// //       final response = await dio.post(
// //         '$baseurl/Requestpost/$caseFileId',
// //         data: {'ADVOCATEID': advocateId},
// //       );
// //       if (response.statusCode == 200 || response.statusCode == 201) {
// //         ScaffoldMessenger.of(
// //           context,
// //         ).showSnackBar(SnackBar(content: Text('Request sent')));
// //       } else {
// //         ScaffoldMessenger.of(
// //           context,
// //         ).showSnackBar(SnackBar(content: Text('Failed to send request')));
// //       }
// //     } catch (e) {
// //       print(e);
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Container(
// //         decoration: BoxDecoration(
// //           image: DecorationImage(
// //             image: NetworkImage(
// //               'https://img.freepik.com/free-photo/photorealistic-lawyer-environment_23-2151152218.jpg',
// //             ),
// //             fit: BoxFit.cover,
// //           ),
// //         ),
// //         child: ListView.builder(
// //           itemCount: advocates.length,
// //           itemBuilder: (context, index) {
// //             final adv = advocates[index];
// //             final advIdStr = adv['id'].toString();
// //             final advIdInt = adv['id'];
// //             final uploaded = hasUploadedCaseFile[advIdStr] ?? false;

// //             return Card(
// //               margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
// //               elevation: 8,
// //               shape: RoundedRectangleBorder(
// //                 borderRadius: BorderRadius.circular(16),
// //               ),
// //               child: Padding(
// //                 padding: const EdgeInsets.all(14.0),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     /// ───────── Header Section ─────────
// //                     Row(
// //                       children: [
// //                         Container(
// //                           decoration: BoxDecoration(
// //                             shape: BoxShape.circle,
// //                             border: Border.all(
// //                               color: Colors.blue.shade200,
// //                               width: 2,
// //                             ),
// //                           ),
// //                           child: ClipOval(
// //                             child: Image.network(
// //                               '$baseurl${adv['image']}',
// //                               width: 70,
// //                               height: 70,
// //                               fit: BoxFit.cover,
// //                               errorBuilder: (context, error, stackTrace) =>
// //                                   Icon(Icons.person, size: 60),
// //                             ),
// //                           ),
// //                         ),
// //                         const SizedBox(width: 14),
// //                         Expanded(
// //                           child: Column(
// //                             crossAxisAlignment: CrossAxisAlignment.start,
// //                             children: [
// //                               Text(
// //                                 adv['Name'],
// //                                 style: const TextStyle(
// //                                   fontSize: 18,
// //                                   fontWeight: FontWeight.bold,
// //                                 ),
// //                               ),
// //                               const SizedBox(height: 4),
// //                               Text(
// //                                 adv['Expertise'],
// //                                 style: TextStyle(
// //                                   color: Colors.blueGrey.shade700,
// //                                   fontWeight: FontWeight.w500,
// //                                 ),
// //                               ),
// //                             ],
// //                           ),
// //                         ),
// //                       ],
// //                     ),

// //                     const Divider(height: 24),

// //                     /// ───────── Details Section ─────────
// //                     _infoRow(Icons.email, adv['Email']),
// //                     _infoRow(Icons.phone, adv['Phone'].toString()),
// //                     _infoRow(Icons.location_on, adv['Address']),

// //                     const SizedBox(height: 14),

// //                     /// ───────── Action Buttons ─────────
// //                     Row(
// //                       children: [
// //                         Expanded(
// //                           child: ElevatedButton.icon(
// //                             onPressed: () {
// //                               Navigator.push(
// //                                 context,
// //                                 MaterialPageRoute(
// //                                   builder: (context) =>
// //                                       adv_fullview(index: index),
// //                                 ),
// //                               );
// //                             },
// //                             icon: const Icon(Icons.remove_red_eye),
// //                             label: const Text('View'),
// //                             style: ElevatedButton.styleFrom(
// //                               backgroundColor: Colors.amber.shade600,
// //                               foregroundColor: Colors.black,
// //                               shape: RoundedRectangleBorder(
// //                                 borderRadius: BorderRadius.circular(10),
// //                               ),
// //                               padding: const EdgeInsets.symmetric(vertical: 12),
// //                             ),
// //                           ),
// //                         ),
// //                         const SizedBox(width: 10),
// //                         Expanded(
// //                           child: ElevatedButton.icon(
// //                             onPressed: () {
// //                               if (!uploaded) {
// //                                 _showUploadDialog(advIdStr);
// //                               } else {
// //                                 final caseFileId = caseFileIds[advIdStr];
// //                                 if (caseFileId != null) {
// //                                   send_request(context, advIdInt, caseFileId);
// //                                 } else {
// //                                   ScaffoldMessenger.of(context).showSnackBar(
// //                                     const SnackBar(
// //                                       content: Text('No case file found'),
// //                                     ),
// //                                   );
// //                                 }
// //                               }
// //                             },
// //                             icon: Icon(
// //                               uploaded ? Icons.send : Icons.upload_file,
// //                             ),
// //                             label: Text(uploaded ? 'Request' : 'Upload'),
// //                             style: ElevatedButton.styleFrom(
// //                               backgroundColor: uploaded
// //                                   ? Colors.blue
// //                                   : Colors.green,
// //                               shape: RoundedRectangleBorder(
// //                                 borderRadius: BorderRadius.circular(10),
// //                               ),
// //                               padding: const EdgeInsets.symmetric(vertical: 12),
// //                             ),
// //                           ),
// //                         ),
// //                       ],
// //                     ),

// //                     const SizedBox(height: 10),

// //                     /// ───────── AI Suggestion Button ─────────
// //                     Align(
// //                       alignment: Alignment.centerRight,
// //                       child: TextButton.icon(
// //                         onPressed: () {
// //                           Navigator.push(
// //                             context,
// //                             MaterialPageRoute(
// //                               builder: (context) => CaseFilePage(),
// //                             ),
// //                           );
// //                         },
// //                         icon: const Icon(Icons.auto_awesome),
// //                         label: const Text('AI Suggestion'),
// //                         style: TextButton.styleFrom(
// //                           foregroundColor: Colors.white,
// //                           backgroundColor: Colors.indigo,
// //                           shape: RoundedRectangleBorder(
// //                             borderRadius: BorderRadius.circular(20),
// //                           ),
// //                           padding: const EdgeInsets.symmetric(
// //                             horizontal: 16,
// //                             vertical: 8,
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             );
// //           },
// //         ),
// //       ),
// //     );
// //   }
// // }

// // Widget _infoRow(IconData icon, String text) {
// //   return Padding(
// //     padding: const EdgeInsets.symmetric(vertical: 3),
// //     child: Row(
// //       children: [
// //         Icon(icon, size: 18, color: Colors.blueGrey),
// //         const SizedBox(width: 8),
// //         Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
// //       ],
// //     ),
// //   );
// // }
// import 'dart:io';
// import 'package:advocatebooking/user/adv_fulldetails.dart';
// import 'package:advocatebooking/user/login.dart';
// import 'package:advocatebooking/user/registration.dart';
// import 'package:advocatebooking/user/sugg%20ai.dart';
// import 'package:dio/dio.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/material.dart';

// class view_adv extends StatefulWidget {
//   const view_adv({super.key});

//   @override
//   State<view_adv> createState() => _view_advState();
// }

// Dio dio = Dio();
// List<dynamic> advocates = [];
// Map<String, bool> hasUploadedCaseFile = {};
// Map<String, int> caseFileIds = {};
// int? advocateid;

// class _view_advState extends State<view_adv> with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//   bool _isLoading = true;
//   String _searchQuery = '';
//   List<dynamic> _filteredAdvocates = [];

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );
//     get_adv(context);
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   void _filterAdvocates(String query) {
//     setState(() {
//       _searchQuery = query.toLowerCase();
//       if (_searchQuery.isEmpty) {
//         _filteredAdvocates = advocates;
//       } else {
//         _filteredAdvocates = advocates.where((adv) {
//           return adv['Name'].toLowerCase().contains(_searchQuery) ||
//               adv['Expertise'].toLowerCase().contains(_searchQuery) ||
//               adv['courtlocation'].toLowerCase().contains(_searchQuery);
//         }).toList();
//       }
//     });
//   }

//   Future<void> get_adv(context) async {
//     try {
//       final response = await dio.get('$baseurl/ViewAdvocates/');
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         print(response.data);
//         setState(() {
//           advocates = response.data;
//           _filteredAdvocates = advocates;
//           _isLoading = false;
//           for (var adv in advocates) {
//             hasUploadedCaseFile[adv['id'].toString()] = false;
//           }
//         });
//         _animationController.forward();
//       } else {
//         print('Failed to fetch advocates');
//         setState(() => _isLoading = false);
//       }
//     } catch (e) {
//       print(e);
//       setState(() => _isLoading = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Network error: Unable to load advocates'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }

//   void _showUploadDialog(String advId, String advName) {
//     final _formKey = GlobalKey<FormState>();
//     String caseType = '';
//     String caseDescription = '';
//     File? file;
//     String? fileName;

//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return StatefulBuilder(
//           builder: (context, setState) {
//             return Dialog(
//               elevation: 0,
//               backgroundColor: Colors.transparent,
//               child: Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(24),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(30),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.2),
//                       spreadRadius: 5,
//                       blurRadius: 15,
//                       offset: const Offset(0, 5),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.all(12),
//                           decoration: BoxDecoration(
//                             color: const Color(0xFF4A3B94).withOpacity(0.1),
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                           child: const Icon(
//                             Icons.upload_file,
//                             color: Color(0xFF4A3B94),
//                             size: 28,
//                           ),
//                         ),
//                         const SizedBox(width: 15),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 'Upload Case File',
//                                 style: TextStyle(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.bold,
//                                   color: Color(0xFF1A1A3D),
//                                 ),
//                               ),
//                               Text(
//                                 'For: $advName',
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                   color: Colors.grey,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 25),
//                     Form(
//                       key: _formKey,
//                       child: Column(
//                         children: [
//                           // Case Type Dropdown
//                           Container(
//                             decoration: BoxDecoration(
//                               color: Colors.grey.withOpacity(0.05),
//                               borderRadius: BorderRadius.circular(15),
//                             ),
//                             child: DropdownButtonFormField<String>(
//                               isExpanded: true,
//                               value: caseType.isEmpty ? null : caseType,
//                               onChanged: (value) {
//                                 setState(() {
//                                   caseType = value!;
//                                 });
//                               },
//                               decoration: InputDecoration(
//                                 labelText: 'Case Type',
//                                 labelStyle: const TextStyle(color: Colors.grey),
//                                 prefixIcon: const Icon(
//                                   Icons.category,
//                                   color: Color(0xFF4A3B94),
//                                 ),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(15),
//                                   borderSide: BorderSide.none,
//                                 ),
//                                 filled: true,
//                                 fillColor: Colors.transparent,
//                               ),
//                               items: const [
//                                 DropdownMenuItem(value: 'Divorce Case', child: Text('Divorce Case')),
//                                 DropdownMenuItem(value: 'Criminal Case', child: Text('Criminal Case')),
//                                 DropdownMenuItem(value: 'Civil Suit', child: Text('Civil Suit')),
//                                 DropdownMenuItem(value: 'Property Dispute', child: Text('Property Dispute')),
//                                 DropdownMenuItem(value: 'Child Custody Case', child: Text('Child Custody Case')),
//                                 DropdownMenuItem(value: 'Domestic Violence Case', child: Text('Domestic Violence Case')),
//                                 DropdownMenuItem(value: 'Maintenance / Alimony Case', child: Text('Maintenance / Alimony Case')),
//                                 DropdownMenuItem(value: 'Dowry Harassment Case', child: Text('Dowry Harassment Case')),
//                                 DropdownMenuItem(value: 'Cheque Bounce Case', child: Text('Cheque Bounce Case')),
//                                 DropdownMenuItem(value: 'Motor Accident Claim', child: Text('Motor Accident Claim')),
//                                 DropdownMenuItem(value: 'Consumer Complaint', child: Text('Consumer Complaint')),
//                                 DropdownMenuItem(value: 'Labour Dispute', child: Text('Labour Dispute')),
//                                 DropdownMenuItem(value: 'Landlord Tenant Dispute', child: Text('Landlord Tenant Dispute')),
//                                 DropdownMenuItem(value: 'Will & Succession', child: Text('Will & Succession')),
//                                 DropdownMenuItem(value: 'Bail Application', child: Text('Bail Application')),
//                               ],
//                               validator: (value) {
//                                 if (value == null || value.isEmpty) {
//                                   return 'Please select a case type';
//                                 }
//                                 return null;
//                               },
//                             ),
//                           ),
//                           const SizedBox(height: 16),
                          
//                           // Case Description
//                           Container(
//                             decoration: BoxDecoration(
//                               color: Colors.grey.withOpacity(0.05),
//                               borderRadius: BorderRadius.circular(15),
//                             ),
//                             child: TextFormField(
//                               onChanged: (value) {
//                                 setState(() {
//                                   caseDescription = value;
//                                 });
//                               },
//                               decoration: InputDecoration(
//                                 labelText: 'Case Description',
//                                 labelStyle: const TextStyle(color: Colors.grey),
//                                 prefixIcon: const Icon(
//                                   Icons.description,
//                                   color: Color(0xFF4A3B94),
//                                 ),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(15),
//                                   borderSide: BorderSide.none,
//                                 ),
//                                 filled: true,
//                                 fillColor: Colors.transparent,
//                               ),
//                               maxLines: 3,
//                               validator: (value) {
//                                 if (value == null || value.isEmpty) {
//                                   return 'Please provide a case description';
//                                 }
//                                 return null;
//                               },
//                             ),
//                           ),
//                           const SizedBox(height: 16),
                          
//                           // File Selection Button
//                           InkWell(
//                             onTap: () async {
//                               FilePickerResult? result = await FilePicker.platform
//                                   .pickFiles(
//                                     type: FileType.custom,
//                                     allowedExtensions: ['pdf'],
//                                   );
//                               if (result != null && result.files.single.path != null) {
//                                 setState(() {
//                                   file = File(result.files.single.path!);
//                                   fileName = result.files.single.name;
//                                 });
//                               }
//                             },
//                             child: Container(
//                               width: double.infinity,
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 16,
//                                 vertical: 14,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: const Color(0xFF4A3B94).withOpacity(0.1),
//                                 borderRadius: BorderRadius.circular(15),
//                                 border: Border.all(
//                                   color: const Color(0xFF4A3B94).withOpacity(0.3),
//                                 ),
//                               ),
//                               child: Row(
//                                 children: [
//                                   Icon(
//                                     Icons.picture_as_pdf,
//                                     color: Colors.red[700],
//                                     size: 24,
//                                   ),
//                                   const SizedBox(width: 12),
//                                   Expanded(
//                                     child: Text(
//                                       fileName ?? 'Select PDF file',
//                                       style: TextStyle(
//                                         color: fileName != null
//                                             ? const Color(0xFF1A1A3D)
//                                             : Colors.grey,
//                                         fontWeight: fileName != null
//                                             ? FontWeight.w500
//                                             : FontWeight.normal,
//                                       ),
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ),
//                                   const Icon(
//                                     Icons.upload,
//                                     color: Color(0xFF4A3B94),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 24),
                          
//                           // Action Buttons
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: TextButton(
//                                   onPressed: () {
//                                     Navigator.pop(context);
//                                   },
//                                   style: TextButton.styleFrom(
//                                     padding: const EdgeInsets.symmetric(
//                                       vertical: 15,
//                                     ),
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(15),
//                                       side: const BorderSide(color: Colors.grey),
//                                     ),
//                                   ),
//                                   child: const Text(
//                                     'Cancel',
//                                     style: TextStyle(
//                                       color: Colors.grey,
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 16),
//                               Expanded(
//                                 child: ElevatedButton(
//                                   onPressed: () async {
//                                     if (_formKey.currentState!.validate()) {
//                                       if (file != null) {
//                                         try {
//                                           FormData formData = FormData.fromMap({
//                                             'File': await MultipartFile.fromFile(
//                                               file!.path,
//                                             ),
//                                             'Casetype': caseType,
//                                             'Discription': caseDescription,
//                                           });

//                                           final response = await dio.post(
//                                             '$baseurl/CaseFilepost/$loginid/',
//                                             data: formData,
//                                           );

//                                           if (response.statusCode == 200 ||
//                                               response.statusCode == 201) {
//                                             int caseFileId = response.data['id'];

//                                             Navigator.pop(context);
//                                             ScaffoldMessenger.of(context).showSnackBar(
//                                               const SnackBar(
//                                                 content: Text('File uploaded successfully!'),
//                                                 backgroundColor: Colors.green,
//                                               ),
//                                             );

//                                             setState(() {
//                                               hasUploadedCaseFile[advId] = true;
//                                               caseFileIds[advId] = caseFileId;
//                                             });
//                                           } else {
//                                             ScaffoldMessenger.of(context).showSnackBar(
//                                               const SnackBar(
//                                                 content: Text('Failed to upload file'),
//                                                 backgroundColor: Colors.red,
//                                               ),
//                                             );
//                                           }
//                                         } catch (e) {
//                                           print(e);
//                                           ScaffoldMessenger.of(context).showSnackBar(
//                                             const SnackBar(
//                                               content: Text('Error during upload'),
//                                               backgroundColor: Colors.red,
//                                             ),
//                                           );
//                                         }
//                                       } else {
//                                         ScaffoldMessenger.of(context).showSnackBar(
//                                           const SnackBar(
//                                             content: Text('Please select a PDF file'),
//                                             backgroundColor: Colors.orange,
//                                           ),
//                                         );
//                                       }
//                                     }
//                                   },
//                                   style: ElevatedButton.styleFrom(
//                                     backgroundColor: const Color(0xFF4A3B94),
//                                     padding: const EdgeInsets.symmetric(
//                                       vertical: 15,
//                                     ),
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(15),
//                                     ),
//                                     elevation: 0,
//                                   ),
//                                   child: const Text(
//                                     'Upload',
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   Future<void> send_request(
//     BuildContext context,
//     int advocateId,
//     int caseFileId,
//     String advocateName,
//   ) async {
//     try {
//       advocateid = advocateId;

//       final response = await dio.post(
//         '$baseurl/Requestpost/$caseFileId',
//         data: {'ADVOCATEID': advocateId},
//       );
//       print(response.data);
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(
//           SnackBar(
//             content: Text('Request sent to $advocateName'),
//             backgroundColor: Colors.green,
//           ),
//         );
//       } else {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(
//           const SnackBar(
//             content: Text('Failed to send request'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     } catch (e) {
//       print(e);
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(
//         const SnackBar(
//           content: Text('Network error'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F7FA),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF1A1A3D),
//         elevation: 0,
//         title: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: const Icon(
//                 Icons.gavel,
//                 color: Colors.white,
//                 size: 24,
//               ),
//             ),
//             const SizedBox(width: 12),
//             const Text(
//               'Find Advocates',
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
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => CaseFilePage(),
//                   ),
//                 );
//               },
//               icon: const Icon(Icons.auto_awesome, color: Colors.white),
//               tooltip: 'AI Suggestion',
//             ),
//           ),
//         ],
//       ),
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               Color(0xFF1A1A3D),
//               Color(0xFF2A2A5A),
//             ],
//           ),
//         ),
//         child: Column(
//           children: [
//             // Search Bar
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(15),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 10,
//                       offset: const Offset(0, 5),
//                     ),
//                   ],
//                 ),
//                 child: TextField(
//                   onChanged: _filterAdvocates,
//                   decoration: InputDecoration(
//                     hintText: 'Search by name, expertise, or location...',
//                     hintStyle: TextStyle(color: Colors.grey[400]),
//                     prefixIcon: const Icon(
//                       Icons.search,
//                       color: Color(0xFF4A3B94),
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(15),
//                       borderSide: BorderSide.none,
//                     ),
//                     filled: true,
//                     fillColor: Colors.white,
//                     contentPadding: const EdgeInsets.symmetric(
//                       horizontal: 20,
//                       vertical: 16,
//                     ),
//                   ),
//                 ),
//               ),
//             ),

//             // Stats Bar
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: Row(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 12,
//                       vertical: 6,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.2),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Text(
//                       '${_filteredAdvocates.length} Advocates Found',
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 13,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 8),

//             // Advocate List
//             Expanded(
//               child: _isLoading
//                   ? const Center(
//                       child: CircularProgressIndicator(
//                         color: Colors.white,
//                       ),
//                     )
//                   : _filteredAdvocates.isEmpty
//                       ? Center(
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Icon(
//                                 Icons.search_off,
//                                 size: 80,
//                                 color: Colors.white.withOpacity(0.5),
//                               ),
//                               const SizedBox(height: 16),
//                               const Text(
//                                 'No advocates found',
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                               const SizedBox(height: 8),
//                               Text(
//                                 'Try adjusting your search',
//                                 style: TextStyle(
//                                   color: Colors.white.withOpacity(0.7),
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         )
//                       : ListView.builder(
//                           padding: const EdgeInsets.all(16),
//                           itemCount: _filteredAdvocates.length,
//                           itemBuilder: (context, index) {
//                             final adv = _filteredAdvocates[index];
//                             final advIdStr = adv['id'].toString();
//                             final advIdInt = adv['id'];
//                             final uploaded = hasUploadedCaseFile[advIdStr] ?? false;

//                             return FadeTransition(
//                               opacity: _animationController,
//                               child: SlideTransition(
//                                 position: Tween<Offset>(
//                                   begin: const Offset(0, 0.2),
//                                   end: Offset.zero,
//                                 ).animate(
//                                   CurvedAnimation(
//                                     parent: _animationController,
//                                     curve: Interval(
//                                       (index * 0.05).clamp(0.0, 0.8),
//                                       1.0,
//                                     ),
//                                   ),
//                                 ),
//                                 child: _buildAdvocateCard(
//                                   context,
//                                   adv,
//                                   advIdStr,
//                                   advIdInt,
//                                   uploaded,
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildAdvocateCard(
//     BuildContext context,
//     dynamic adv,
//     String advIdStr,
//     int advIdInt,
//     bool uploaded,
//   ) {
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
//           // Header Section with Background
//           Container(
//             decoration: BoxDecoration(
//               gradient: const LinearGradient(
//                 colors: [Color(0xFF4A3B94), Color(0xFF6B4E9E)],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: const BorderRadius.vertical(
//                 top: Radius.circular(20),
//               ),
//             ),
//             padding: const EdgeInsets.all(16),
//             child: Row(
//               children: [
//                 // Profile Image
//                 Container(
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: Colors.white,
//                       width: 3,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.2),
//                         blurRadius: 8,
//                         offset: const Offset(0, 3),
//                       ),
//                     ],
//                   ),
//                   child: CircleAvatar(
//                     radius: 35,
//                     backgroundColor: Colors.white,
//                     backgroundImage: adv['image'] != null
//                         ? NetworkImage('$baseurl${adv['image']}')
//                         : null,
//                     child: adv['image'] == null
//                         ? const Icon(
//                             Icons.person,
//                             size: 40,
//                             color: Color(0xFF4A3B94),
//                           )
//                         : null,
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 // Name and Expertise
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         adv['Name'],
//                         style: const TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 10,
//                           vertical: 4,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.2),
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         child: Text(
//                           adv['Expertise'],
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 12,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // Details Section
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 // _infoRow(Icons.email_outlined, adv['Email']),
//                 const SizedBox(height: 12),
//                 // _infoRow(Icons.phone_outlined, adv['Phone'].toString()),
//                 const SizedBox(height: 12),
//                 _infoRow(Icons.location_on_outlined, adv['courtlocation']),
//                 const SizedBox(height: 12),
//                 _infoRow(Icons.school_outlined, adv['Qualification'] ?? 'NO data available'),
//                 const SizedBox(height: 12),
//                 // _infoRow(Icons.work_history_outlined, adv['Experience'] ?? 'NO data available'),
//                 Row(mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     Text('Experience: ${adv['Experience']}'),
//                   ],
//                 ),
//                  const SizedBox(height: 12),
//                  Row(mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     Text('Specialization : ${adv['Expertise']}'),
//                   ],
//                 )
//               ],
//             ),
//           ),

//           // Action Buttons
//           Container(
//             padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//             decoration: const BoxDecoration(
//               border: Border(
//                 top: BorderSide(
//                   color: Color(0xFFE0E0E0),
//                   width: 1,
//                 ),
//               ),
//             ),
//             child: Row(
//               children: [
//                 // View Profile Button
//                 Expanded(
//                   child: OutlinedButton.icon(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => adv_fullview(index: advocates.indexOf(adv),adid: adv['id'],),
//                         ),
//                       );
//                     },
//                     icon: const Icon(Icons.visibility, size: 18),
//                     label: const Text('View Profile'),
//                     style: OutlinedButton.styleFrom(
//                       foregroundColor: const Color(0xFF4A3B94),
//                       side: const BorderSide(color: Color(0xFF4A3B94)),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
                
//                 // Upload/Request Button
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     onPressed: () {
//                       if (!uploaded) {
//                         _showUploadDialog(advIdStr, adv['Name']);
//                       } else {
//                         final caseFileId = caseFileIds[advIdStr];
//                         if (caseFileId != null) {
//                           send_request(context, advIdInt, caseFileId, adv['Name']);
//                         } else {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(
//                               content: Text('No case file found'),
//                               backgroundColor: Colors.orange,
//                             ),
//                           );
//                         }
//                       }
//                     },
//                     icon: Icon(
//                       uploaded ? Icons.send : Icons.upload_file,
//                       size: 18,
//                     ),
//                     label: Text(uploaded ? 'Send Request' : 'Upload Case'),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: uploaded
//                           ? const Color(0xFF4A3B94)
//                           : const Color(0xFF2E7D32),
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

//           // AI Suggestion Button
//           if (uploaded)
//             Container(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   TextButton.icon(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => CaseFilePage(),
//                         ),
//                       );
//                     },
//                     icon: const Icon(
//                       Icons.auto_awesome,
//                       size: 16,
//                       color: Color(0xFF4A3B94),
//                     ),
//                     label: const Text(
//                       'Get AI Suggestions',
//                       style: TextStyle(
//                         color: Color(0xFF4A3B94),
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     style: TextButton.styleFrom(
//                       backgroundColor: const Color(0xFF4A3B94).withOpacity(0.1),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 8,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _infoRow(IconData icon, String text) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(
//           icon,
//           size: 18,
//           color: const Color(0xFF4A3B94).withOpacity(0.7),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Text(
//             text,
//             style: const TextStyle(
//               fontSize: 14,
//               color: Color(0xFF1A1A3D),
//               height: 1.4,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }


import 'dart:io';
import 'package:advocatebooking/user/adv_fulldetails.dart';
import 'package:advocatebooking/user/login.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:advocatebooking/user/sugg%20ai.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class view_adv extends StatefulWidget {
  const view_adv({super.key});

  @override
  State<view_adv> createState() => _view_advState();
}

Dio dio = Dio();
List<dynamic> advocates = [];
Map<String, bool> hasUploadedCaseFile = {};
Map<String, int> caseFileIds = {};
int? advocateid;

class _view_advState extends State<view_adv>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  bool _isLoading = true;
  String _searchQuery = '';
  List<dynamic> _filteredAdvocates = [];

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
    get_adv(context);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _filterAdvocates(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
      if (_searchQuery.isEmpty) {
        _filteredAdvocates = advocates;
      } else {
        _filteredAdvocates = advocates.where((adv) {
          return adv['Name'].toLowerCase().contains(_searchQuery) ||
              adv['Expertise'].toLowerCase().contains(_searchQuery) ||
              adv['courtlocation'].toLowerCase().contains(_searchQuery);
        }).toList();
      }
    });
  }

  Future<void> get_adv(context) async {
    try {
      final response = await dio.get('$baseurl/ViewAdvocates/');
      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.data);
        setState(() {
          advocates = response.data;
          _filteredAdvocates = advocates;
          _isLoading = false;
          for (var adv in advocates) {
            hasUploadedCaseFile[adv['id'].toString()] = false;
          }
        });
        _animationController.forward();
      } else {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      print(e);
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Network error: Unable to load advocates'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // ── UPLOAD DIALOG ─────────────────────────────────────────────────────────
  void _showUploadDialog(String advId, String advName) {
    final _formKey = GlobalKey<FormState>();
    String caseType = '';
    String caseDescription = '';
    File? file;
    String? fileName;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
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
                            child: const Icon(Icons.upload_file,
                                color: accentBlue, size: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Upload Case File',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                    color: primaryBlue,
                                  ),
                                ),
                                Text(
                                  'For: $advName',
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

                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          // Case Type Dropdown
                          _dialogFieldLabel('Case Type'),
                          const SizedBox(height: 6),
                          DropdownButtonFormField<String>(
                            isExpanded: true,
                            value: caseType.isEmpty ? null : caseType,
                            onChanged: (value) =>
                                setDialogState(() => caseType = value!),
                            decoration: InputDecoration(
                              prefixIcon: const Icon(Icons.category_outlined,
                                  color: accentBlue, size: 18),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(
                                    color: borderColor, width: 1.2),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(
                                    color: accentBlue, width: 1.8),
                              ),
                              filled: true,
                              fillColor: sectionBg,
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 12),
                            ),
                            items: const [
                              DropdownMenuItem(value: 'Divorce Case', child: Text('Divorce Case')),
                              DropdownMenuItem(value: 'Criminal Case', child: Text('Criminal Case')),
                              DropdownMenuItem(value: 'Civil Suit', child: Text('Civil Suit')),
                              DropdownMenuItem(value: 'Property Dispute', child: Text('Property Dispute')),
                              DropdownMenuItem(value: 'Child Custody Case', child: Text('Child Custody Case')),
                              DropdownMenuItem(value: 'Domestic Violence Case', child: Text('Domestic Violence Case')),
                              DropdownMenuItem(value: 'Maintenance / Alimony Case', child: Text('Maintenance / Alimony Case')),
                              DropdownMenuItem(value: 'Dowry Harassment Case', child: Text('Dowry Harassment Case')),
                              DropdownMenuItem(value: 'Cheque Bounce Case', child: Text('Cheque Bounce Case')),
                              DropdownMenuItem(value: 'Motor Accident Claim', child: Text('Motor Accident Claim')),
                              DropdownMenuItem(value: 'Consumer Complaint', child: Text('Consumer Complaint')),
                              DropdownMenuItem(value: 'Labour Dispute', child: Text('Labour Dispute')),
                              DropdownMenuItem(value: 'Landlord Tenant Dispute', child: Text('Landlord Tenant Dispute')),
                              DropdownMenuItem(value: 'Will & Succession', child: Text('Will & Succession')),
                              DropdownMenuItem(value: 'Bail Application', child: Text('Bail Application')),
                            ],
                            validator: (value) => value == null || value.isEmpty
                                ? 'Please select a case type'
                                : null,
                          ),
                          const SizedBox(height: 14),

                          // Case Description
                          _dialogFieldLabel('Case Description'),
                          const SizedBox(height: 6),
                          TextFormField(
                            onChanged: (value) =>
                                setDialogState(() => caseDescription = value),
                            maxLines: 3,
                            style: const TextStyle(fontSize: 13),
                            decoration: InputDecoration(
                              hintText:
                                  'Briefly describe your case...',
                              hintStyle: TextStyle(
                                  color: Colors.grey[400], fontSize: 13),
                              prefixIcon: const Icon(
                                  Icons.description_outlined,
                                  color: accentBlue,
                                  size: 18),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(
                                    color: borderColor, width: 1.2),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(
                                    color: accentBlue, width: 1.8),
                              ),
                              filled: true,
                              fillColor: sectionBg,
                              contentPadding: const EdgeInsets.all(12),
                            ),
                            validator: (value) => value == null || value.isEmpty
                                ? 'Please provide a case description'
                                : null,
                          ),
                          const SizedBox(height: 14),

                          // File picker
                          _dialogFieldLabel('Case File (PDF)'),
                          const SizedBox(height: 6),
                          GestureDetector(
                            onTap: () async {
                              FilePickerResult? result =
                                  await FilePicker.platform.pickFiles(
                                type: FileType.custom,
                                allowedExtensions: ['pdf'],
                              );
                              if (result != null &&
                                  result.files.single.path != null) {
                                setDialogState(() {
                                  file = File(result.files.single.path!);
                                  fileName = result.files.single.name;
                                });
                              }
                            },
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 12),
                              decoration: BoxDecoration(
                                color: sectionBg,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: fileName != null
                                      ? accentBlue
                                      : borderColor,
                                  width: fileName != null ? 1.8 : 1.2,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.picture_as_pdf,
                                      color: fileName != null
                                          ? Colors.red
                                          : Colors.grey,
                                      size: 20),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      fileName ?? 'Tap to select PDF file',
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: fileName != null
                                            ? const Color(0xFF1A202C)
                                            : Colors.grey,
                                        fontWeight: fileName != null
                                            ? FontWeight.w500
                                            : FontWeight.normal,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const Icon(Icons.upload_outlined,
                                      color: accentBlue, size: 18),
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
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    side: const BorderSide(color: borderColor),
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
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () async {
                                    if (_formKey.currentState!.validate()) {
                                      if (file != null) {
                                        try {
                                          FormData formData =
                                              FormData.fromMap({
                                            'File': await MultipartFile
                                                .fromFile(file!.path),
                                            'Casetype': caseType,
                                            'Discription': caseDescription,
                                          });
                                          final response = await dio.post(
                                            '$baseurl/CaseFilepost/$loginid/',
                                            data: formData,
                                          );
                                          if (response.statusCode == 200 ||
                                              response.statusCode == 201) {
                                            int caseFileId =
                                                response.data['id'];
                                            Navigator.pop(context);
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(const SnackBar(
                                              content: Text(
                                                  'File uploaded successfully!'),
                                              backgroundColor:
                                                  Color(0xFF2E7D32),
                                            ));
                                            setState(() {
                                              hasUploadedCaseFile[advId] =
                                                  true;
                                              caseFileIds[advId] = caseFileId;
                                            });
                                          } else {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(const SnackBar(
                                              content: Text(
                                                  'Failed to upload file'),
                                              backgroundColor: Colors.red,
                                            ));
                                          }
                                        } catch (e) {
                                          print(e);
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(const SnackBar(
                                            content:
                                                Text('Error during upload'),
                                            backgroundColor: Colors.red,
                                          ));
                                        }
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(const SnackBar(
                                          content: Text(
                                              'Please select a PDF file'),
                                          backgroundColor: Colors.orange,
                                        ));
                                      }
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: primaryBlue,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(8)),
                                    elevation: 0,
                                  ),
                                  child: const Text('Upload',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> send_request(
    BuildContext context,
    int advocateId,
    int caseFileId,
    String advocateName,
  ) async {
    try {
      advocateid = advocateId;
      final response = await dio.post(
        '$baseurl/Requestpost/$caseFileId',
        data: {'ADVOCATEID': advocateId},
      );
      print(response.data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Request sent to $advocateName'),
            backgroundColor: const Color(0xFF2E7D32),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to send request'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      print(e);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Network error'),
          backgroundColor: Colors.red,
        ),
      );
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
          'Find Advocates',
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
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CaseFilePage()),
              );
            },
            icon: const Icon(Icons.auto_awesome, color: Colors.white, size: 22),
            tooltip: 'AI Suggestion',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: primaryBlue))
          : Column(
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
                            'Find Advocates',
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
                              '${_filteredAdvocates.length} Found',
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
                        onChanged: _filterAdvocates,
                        style: const TextStyle(fontSize: 14),
                        decoration: InputDecoration(
                          hintText:
                              'Search by name, expertise, or location...',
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
                    '${_filteredAdvocates.length} Advocate${_filteredAdvocates.length == 1 ? '' : 's'} available',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: primaryBlue,
                    ),
                  ),
                ),

                // ── LIST ──
                Expanded(
                  child: _filteredAdvocates.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.search_off,
                                  size: 64, color: borderColor),
                              const SizedBox(height: 16),
                              const Text(
                                'No advocates found',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: labelColor,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text('Try adjusting your search',
                                  style: TextStyle(
                                      fontSize: 13, color: Colors.grey)),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding:
                              const EdgeInsets.fromLTRB(16, 12, 16, 24),
                          itemCount: _filteredAdvocates.length,
                          itemBuilder: (context, index) {
                            final adv = _filteredAdvocates[index];
                            final advIdStr = adv['id'].toString();
                            final advIdInt = adv['id'];
                            final uploaded =
                                hasUploadedCaseFile[advIdStr] ?? false;

                            return SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 0.15),
                                end: Offset.zero,
                              ).animate(CurvedAnimation(
                                parent: _animationController,
                                curve: Interval(
                                    (index * 0.05).clamp(0.0, 0.8), 1.0),
                              )),
                              child: _buildAdvocateCard(
                                  context, adv, advIdStr, advIdInt, uploaded),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }

  // ── ADVOCATE CARD ─────────────────────────────────────────────────────────
  Widget _buildAdvocateCard(
    BuildContext context,
    dynamic adv,
    String advIdStr,
    int advIdInt,
    bool uploaded,
  ) {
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
          // ── HEADER: navy band ──
          Container(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
            decoration: const BoxDecoration(
              color: primaryBlue,
              borderRadius:
                  BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Row(
              children: [
                // Avatar
                CircleAvatar(
                  radius: 30,
                  backgroundColor: lightBlue,
                  backgroundImage: adv['image'] != null
                      ? NetworkImage('$baseurl${adv['image']}')
                      : null,
                  child: adv['image'] == null
                      ? const Icon(Icons.person,
                          size: 30, color: accentBlue)
                      : null,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        adv['Name'],
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          adv['Expertise'] ?? '',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                // Uploaded badge
                if (uploaded)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle,
                            color: Colors.white, size: 12),
                        SizedBox(width: 4),
                        Text('Filed',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
              ],
            ),
          ),

          // ── DETAILS ──
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
            child: Column(
              children: [
                _infoRow(Icons.location_on_outlined,
                    'Court Location', adv['courtlocation'] ?? 'N/A'),
                const SizedBox(height: 8),
                _infoRow(Icons.school_outlined, 'Qualification',
                    adv['Qualification'] ?? 'N/A'),
                const SizedBox(height: 8),
                _infoRow(Icons.work_history_outlined, 'Experience',
                    adv['Experience'] ?? 'N/A'),
                const SizedBox(height: 8),
                _infoRow(Icons.balance_outlined, 'Specialization',
                    adv['Expertise'] ?? 'N/A'),
              ],
            ),
          ),

          const Divider(height: 20, color: borderColor),

          // ── ACTION BUTTONS ──
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
            child: Column(
              children: [
                Row(
                  children: [
                    // View Profile
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => adv_fullview(
                                index: advocates.indexOf(adv),
                                adid: adv['id'],
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.visibility_outlined,
                            size: 16),
                        label: const Text('View Profile'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: accentBlue,
                          side: const BorderSide(
                              color: accentBlue, width: 1.2),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                          padding:
                              const EdgeInsets.symmetric(vertical: 10),
                          textStyle: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Upload / Send Request
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          if (!uploaded) {
                            _showUploadDialog(advIdStr, adv['Name']);
                          } else {
                            final caseFileId = caseFileIds[advIdStr];
                            if (caseFileId != null) {
                              send_request(context, advIdInt, caseFileId,
                                  adv['Name']);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('No case file found'),
                                  backgroundColor: Colors.orange,
                                ),
                              );
                            }
                          }
                        },
                        icon: Icon(
                          uploaded ? Icons.send : Icons.upload_file,
                          size: 16,
                        ),
                        label:
                            Text(uploaded ? 'Send Request' : 'Upload Case'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: uploaded
                              ? primaryBlue
                              : const Color(0xFF2E7D32),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                          padding:
                              const EdgeInsets.symmetric(vertical: 10),
                          elevation: 0,
                          textStyle: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
                // AI Suggestion (shown after upload)
                if (uploaded) ...[
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => CaseFilePage()),
                        );
                      },
                      icon: const Icon(Icons.auto_awesome,
                          size: 16, color: accentBlue),
                      label: const Text('Get AI Suggestions'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: accentBlue,
                        side: const BorderSide(
                            color: accentBlue, width: 1.2),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                        padding:
                            const EdgeInsets.symmetric(vertical: 10),
                        textStyle: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: lightBlue,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, size: 15, color: accentBlue),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '$label:  ',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: labelColor,
                  ),
                ),
                TextSpan(
                  text: value,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF1A202C),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _dialogFieldLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: primaryBlue,
        ),
      ),
    );
  }
}