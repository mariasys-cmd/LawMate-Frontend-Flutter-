// 



import 'package:advocatebooking/user/registration.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:advocatebooking/user/login.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final Dio dio = Dio();

  bool isEditing = false;
  bool isLoading = true;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  int? userId;

  // Color palette
  static const Color primaryBlue = Color(0xFF1B3A6B);
  static const Color accentBlue = Color(0xFF2557A7);
  static const Color lightBlue = Color(0xFFE8EEF7);
  static const Color sectionBg = Color(0xFFF4F6FA);
  static const Color borderColor = Color(0xFFD0D9E8);
  static const Color labelColor = Color(0xFF4A5568);
  static const Color inputTextColor = Color(0xFF1A202C);

  // ── FETCH ─────────────────────────────────────────────────────────────────
  Future<void> fetchProfile() async {
    try {
      setState(() => isLoading = true);
      final response = await dio.get("$baseurl/userprofilapi/$loginid");
      print("PROFILE RESPONSE: ${response.data}");
      if (response.data is List && response.data.isNotEmpty) {
        final user = response.data[0];
        userId = user["id"];
        nameController.text = user["Name"]?.toString() ?? "";
        emailController.text = user["Email"]?.toString() ?? "";
        phoneController.text = user["Phone"]?.toString() ?? "";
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
        "$baseurl/editprofileapi/$loginid",
        data: {
          "Name": nameController.text,
          "Email": emailController.text,
          "Phone": phoneController.text,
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
                        // ── AVATAR ──
                        CircleAvatar(
                          radius: 48,
                          backgroundColor: lightBlue,
                          child: const Icon(
                            Icons.person,
                            size: 48,
                            color: accentBlue,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // ── NAME ──
                        Text(
                          nameController.text.isNotEmpty
                              ? nameController.text
                              : 'User',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: primaryBlue,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // ── EDIT TOGGLE BUTTON ──
                        GestureDetector(
                          onTap: () =>
                              setState(() => isEditing = !isEditing),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 8),
                            decoration: BoxDecoration(
                              color: sectionBg,
                              borderRadius: BorderRadius.circular(8),
                              border:
                                  Border.all(color: borderColor, width: 1.2),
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
                                    color: isEditing
                                        ? Colors.red
                                        : accentBlue,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),
                        const Divider(color: borderColor),
                        const SizedBox(height: 8),

                        // ── PERSONAL INFO LABEL ──
                        Align(
                          alignment: Alignment.centerLeft,
                          child: const Text(
                            'Personal Information',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: accentBlue,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // ── FIELDS ──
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

  // ── Field Widget ──────────────────────────────────────────────────────────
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
                borderSide:
                    const BorderSide(color: borderColor, width: 1.2),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide:
                    const BorderSide(color: accentBlue, width: 1.8),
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