// import 'package:advocatebooking/user/registration.dart';
// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:advocatebooking/user/login.dart'; // contains baseurl & loginid

// class ProfilePageadv extends StatefulWidget {
//   const ProfilePageadv({Key? key}) : super(key: key);

//   @override
//   State<ProfilePageadv> createState() => _ProfilePageadvState();
// }

// class _ProfilePageadvState extends State<ProfilePageadv> {
//   final Dio dio = Dio();

//   bool isEditing = false;
//   bool isLoading = true;

//   // Controllers for all fields
//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final phoneController = TextEditingController();
//   final addressController = TextEditingController();
//   final expertiseController = TextEditingController();
//   final qualificationController = TextEditingController();
//   final experienceController = TextEditingController();
//   final courtLocationController = TextEditingController();
//   final barCouncilIdController = TextEditingController();
//   final consultationFeeController = TextEditingController();

//   int? userId;
//   String? imageUrl;

//   // ================= FETCH PROFILE =================
//   Future<void> fetchProfile() async {
//     try {
//       setState(() => isLoading = true);

//       final response = await dio.get("$baseurl/advprofile/$loginid");

//       print("PROFILE RESPONSE: ${response.data}");

//       if (response.data is List && response.data.isNotEmpty) {
//         final user = response.data[0];

//         userId = user["id"];
//         imageUrl = '$baseurl${user["image"]?.toString()}';

//         nameController.text = user["Name"]?.toString() ?? "";
//         emailController.text = user["Email"]?.toString() ?? "";
//         phoneController.text = user["Phone"]?.toString() ?? "";
//         addressController.text = user["Address"]?.toString() ?? "";
//         expertiseController.text = user["Expertise"]?.toString() ?? "";
//         qualificationController.text = user["Qualification"]?.toString() ?? "";
//         experienceController.text = user["Experience"]?.toString() ?? "";
//         courtLocationController.text = user["courtlocation"]?.toString() ?? "";
//         barCouncilIdController.text = user["Barcouncilid"]?.toString() ?? "";
//         consultationFeeController.text = user["consultationfee"]?.toString() ?? "";
//       }
//     } catch (e) {
//       print("FETCH ERROR: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to load profile")),
//       );
//     } finally {
//       setState(() => isLoading = false);
//     }
//   }

//   // ================= UPDATE PROFILE =================
//   Future<void> updateProfile() async {
//     try {
//       setState(() => isLoading = true);

//       final response = await dio.put(
//         "$baseurl/editadvocateprofileapi/$loginid",
//         data: {
//           "Name": nameController.text,
//           "Email": emailController.text,
//           "Phone": phoneController.text,
//           "Address": addressController.text,
//           "Expertise": expertiseController.text,
//           "Qualification": qualificationController.text,
//           "Experience": experienceController.text,
//           "courtlocation": courtLocationController.text,
//           "Barcouncilid": barCouncilIdController.text,
//           "consultationfee": consultationFeeController.text,
//           "LOGINID": loginid,
//         },
//       );

//       print("UPDATE RESPONSE: ${response.data}");

//       setState(() {
//         isEditing = false;
//       });

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Profile updated successfully")),
//       );
//     } catch (e) {
//       print("UPDATE ERROR: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to update profile")),
//       );
//     } finally {
//       setState(() => isLoading = false);
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     fetchProfile();
//   }

//   @override
//   void dispose() {
//     nameController.dispose();
//     emailController.dispose();
//     phoneController.dispose();
//     addressController.dispose();
//     expertiseController.dispose();
//     qualificationController.dispose();
//     experienceController.dispose();
//     courtLocationController.dispose();
//     barCouncilIdController.dispose();
//     consultationFeeController.dispose();
//     super.dispose();
//   }

//   Widget buildTextField(TextEditingController controller, String label) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget buildViewTile(String label, String value) {
//     return ListTile(
//       title: Text(
//         label,
//         style: const TextStyle(fontWeight: FontWeight.bold),
//       ),
//       subtitle: Text(value),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Profile"),
//         actions: [
//           if (!isLoading)
//             IconButton(
//               icon: Icon(isEditing ? Icons.close : Icons.edit),
//               onPressed: () {
//                 setState(() => isEditing = !isEditing);
//               },
//             ),
//         ],
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   // Profile Image
//                   CircleAvatar(
//                     radius: 50,
//                     backgroundImage:
//                         imageUrl != null && imageUrl!.isNotEmpty
//                             ? NetworkImage(imageUrl!)
//                             : null,
//                     child: (imageUrl == null || imageUrl!.isEmpty)
//                         ? const Icon(Icons.person, size: 50)
//                         : null,
//                   ),
//                   const SizedBox(height: 20),

//                   // VIEW MODE
//                   if (!isEditing) ...[
//                     buildViewTile("Name", nameController.text),
//                     buildViewTile("Email", emailController.text),
//                     buildViewTile("Phone", phoneController.text),
//                     buildViewTile("Address", addressController.text),
//                     buildViewTile("Expertise", expertiseController.text),
//                     buildViewTile("Qualification", qualificationController.text),
//                     buildViewTile("Experience", experienceController.text),
//                     buildViewTile("Court Location", courtLocationController.text),
//                     buildViewTile("Bar Council ID", barCouncilIdController.text),
//                     buildViewTile("Consultation Fee", consultationFeeController.text),
//                   ]

//                   // EDIT MODE
//                   else ...[
//                     buildTextField(nameController, "Name"),
//                     buildTextField(emailController, "Email"),
//                     buildTextField(phoneController, "Phone"),
//                     buildTextField(addressController, "Address"),
//                     buildTextField(expertiseController, "Expertise"),
//                     buildTextField(qualificationController, "Qualification"),
//                     buildTextField(experienceController, "Experience"),
//                     buildTextField(courtLocationController, "Court Location"),
//                     buildTextField(barCouncilIdController, "Bar Council ID"),
//                     buildTextField(consultationFeeController, "Consultation Fee"),
//                     const SizedBox(height: 20),
//                     ElevatedButton(
//                       onPressed: updateProfile,
//                       style: ElevatedButton.styleFrom(
//                         minimumSize: const Size(double.infinity, 50),
//                       ),
//                       child: const Text("Save Changes"),
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//     );
//   }
// }


import 'package:advocatebooking/user/registration.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:advocatebooking/user/login.dart';

class ProfilePageadv extends StatefulWidget {
  const ProfilePageadv({Key? key}) : super(key: key);

  @override
  State<ProfilePageadv> createState() => _ProfilePageadvState();
}

class _ProfilePageadvState extends State<ProfilePageadv> {
  final Dio dio = Dio();

  bool isEditing = false;
  bool isLoading = true;

  // Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final expertiseController = TextEditingController();
  final qualificationController = TextEditingController();
  final experienceController = TextEditingController();
  final courtLocationController = TextEditingController();
  final barCouncilIdController = TextEditingController();
  final consultationFeeController = TextEditingController();

  int? userId;
  String? imageUrl;

  // Color palette
  static const Color primaryBlue = Color(0xFF1B3A6B);
  static const Color accentBlue = Color(0xFF2557A7);
  static const Color lightBlue = Color(0xFFE8EEF7);
  static const Color sectionBg = Color(0xFFF4F6FA);
  static const Color borderColor = Color(0xFFD0D9E8);
  static const Color labelColor = Color(0xFF4A5568);
  static const Color inputTextColor = Color(0xFF1A202C);

  // ── FETCH ────────────────────────────────────────────────────────────────
  Future<void> fetchProfile() async {
    try {
      setState(() => isLoading = true);
      final response = await dio.get("$baseurl/advprofile/$loginid");
      print("PROFILE RESPONSE: ${response.data}");
      if (response.data is List && response.data.isNotEmpty) {
        final user = response.data[0];
        userId = user["id"];
        imageUrl = '$baseurl${user["image"]?.toString()}';
        nameController.text = user["Name"]?.toString() ?? "";
        emailController.text = user["Email"]?.toString() ?? "";
        phoneController.text = user["Phone"]?.toString() ?? "";
        addressController.text = user["Address"]?.toString() ?? "";
        expertiseController.text = user["Expertise"]?.toString() ?? "";
        qualificationController.text = user["Qualification"]?.toString() ?? "";
        experienceController.text = user["Experience"]?.toString() ?? "";
        courtLocationController.text = user["courtlocation"]?.toString() ?? "";
        barCouncilIdController.text = user["Barcouncilid"]?.toString() ?? "";
        consultationFeeController.text =
            user["consultationfee"]?.toString() ?? "";
      }
    } catch (e) {
      print("FETCH ERROR: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to load profile")),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  // ── UPDATE ────────────────────────────────────────────────────────────────
  Future<void> updateProfile() async {
    try {
      setState(() => isLoading = true);
      final response = await dio.put(
        "$baseurl/editadvocateprofileapi/$loginid",
        data: {
          "Name": nameController.text,
          "Email": emailController.text,
          "Phone": phoneController.text,
          "Address": addressController.text,
          "Expertise": expertiseController.text,
          "Qualification": qualificationController.text,
          "Experience": experienceController.text,
          "courtlocation": courtLocationController.text,
          "Barcouncilid": barCouncilIdController.text,
          "consultationfee": consultationFeeController.text,
          "LOGINID": loginid,
        },
      );
      print("UPDATE RESPONSE: ${response.data}");
      setState(() => isEditing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Profile updated successfully"),
          backgroundColor: Color(0xFF2E7D32),
        ),
      );
    } catch (e) {
      print("UPDATE ERROR: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to update profile")),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    fetchProfile();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    expertiseController.dispose();
    qualificationController.dispose();
    experienceController.dispose();
    courtLocationController.dispose();
    barCouncilIdController.dispose();
    consultationFeeController.dispose();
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
          'My Profile',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: primaryBlue))
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── PAGE TITLE ──
                  Container(
                    color: Colors.white,
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                    child: const Text(
                      'My Profile',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: primaryBlue,
                      ),
                    ),
                  ),

                  // ── PROFILE CARD ──
                  Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: borderColor, width: 1.2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Avatar
                        CircleAvatar(
                          radius: 48,
                          backgroundColor: lightBlue,
                          backgroundImage: (imageUrl != null &&
                                  imageUrl!.isNotEmpty &&
                                  imageUrl != '$baseurl/null')
                              ? NetworkImage(imageUrl!)
                              : null,
                          child: (imageUrl == null ||
                                  imageUrl!.isEmpty ||
                                  imageUrl == '$baseurl/null')
                              ? const Icon(Icons.person,
                                  size: 48, color: accentBlue)
                              : null,
                        ),
                        const SizedBox(height: 12),

                        // Name
                        Text(
                          nameController.text.isNotEmpty
                              ? nameController.text
                              : 'Advocate',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: primaryBlue,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Edit toggle button
                        GestureDetector(
                          onTap: () {
                            setState(() => isEditing = !isEditing);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 8),
                            decoration: BoxDecoration(
                              color: sectionBg,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: borderColor, width: 1.2),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isEditing ? Icons.close : Icons.edit,
                                  size: 16,
                                  color: isEditing ? Colors.red : accentBlue,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  isEditing ? 'Cancel' : 'Edit',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color:
                                        isEditing ? Colors.red : accentBlue,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),
                        const Divider(color: borderColor),
                        const SizedBox(height: 8),

                        // ── PERSONAL INFO SECTION ──
                        _buildSectionLabel('Personal Information'),
                        const SizedBox(height: 12),
                        _buildField(
                          label: 'Full Name',
                          controller: nameController,
                          icon: Icons.person_outline,
                        ),
                        _buildField(
                          label: 'Email',
                          controller: emailController,
                          icon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        _buildField(
                          label: 'Phone Number',
                          controller: phoneController,
                          icon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone,
                        ),
                        _buildField(
                          label: 'Address / Place',
                          controller: addressController,
                          icon: Icons.location_on_outlined,
                        ),

                        const SizedBox(height: 8),
                        const Divider(color: borderColor),
                        const SizedBox(height: 8),

                        // ── PROFESSIONAL SECTION ──
                        _buildSectionLabel('Professional Details'),
                        const SizedBox(height: 12),
                        _buildField(
                          label: 'Expertise',
                          controller: expertiseController,
                          icon: Icons.work_outline,
                        ),
                        _buildField(
                          label: 'Qualification',
                          controller: qualificationController,
                          icon: Icons.school_outlined,
                        ),
                        _buildField(
                          label: 'Experience',
                          controller: experienceController,
                          icon: Icons.work_history_rounded,
                        ),
                        _buildField(
                          label: 'Court Location',
                          controller: courtLocationController,
                          icon: Icons.account_balance_outlined,
                        ),
                        _buildField(
                          label: 'Bar Council ID',
                          controller: barCouncilIdController,
                          icon: Icons.badge_outlined,
                        ),
                        _buildField(
                          label: 'Consultation Fee',
                          controller: consultationFeeController,
                          icon: Icons.currency_rupee,
                          keyboardType: TextInputType.number,
                        ),

                        // ── SAVE BUTTON ──
                        if (isEditing) ...[
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: updateProfile,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: accentBlue,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                elevation: 0,
                              ),
                              child: const Text(
                                'Save Changes',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: 0.4,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
    );
  }

  // ── Section Label ─────────────────────────────────────────────────────────
  Widget _buildSectionLabel(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: accentBlue,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  // ── Field ─────────────────────────────────────────────────────────────────
  Widget _buildField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: labelColor,
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            enabled: isEditing,
            keyboardType: keyboardType,
            style: const TextStyle(
              color: inputTextColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              prefixIcon: Icon(
                icon,
                color: isEditing ? accentBlue : Colors.grey,
                size: 18,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: borderColor, width: 1.2),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: accentBlue, width: 1.8),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: borderColor, width: 1),
              ),
              filled: true,
              fillColor: isEditing ? Colors.white : sectionBg,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}