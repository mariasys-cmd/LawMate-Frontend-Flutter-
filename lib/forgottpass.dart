import 'package:advocatebooking/user/registration.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class EmailPage extends StatefulWidget {
  const EmailPage({super.key});

  @override
  State<EmailPage> createState() => _EmailPageState();
}

class _EmailPageState extends State<EmailPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController emailController = TextEditingController();
  final formkey = GlobalKey<FormState>();
  final Dio dio = Dio();

  bool isLoading = false;

  // Colors (same as your design)
  static const Color primaryBlue = Color(0xFF1B3A6B);
  static const Color accentBlue = Color(0xFF2557A7);
  static const Color lightBlue = Color(0xFFE8EEF7);
  static const Color sectionBg = Color(0xFFF4F6FA);
  static const Color borderColor = Color(0xFFD0D9E8);
  static const Color labelColor = Color(0xFF4A5568);
  static const Color inputTextColor = Color(0xFF1A202C);
  static const Color requiredRed = Color(0xFFE53E3E);

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController =
        AnimationController(vsync: this, duration: Duration(milliseconds: 800));

    _fadeAnimation =
        Tween<double>(begin: 0, end: 1).animate(_animationController);

    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.2),
      end: Offset.zero,
    ).animate(_animationController);

    _animationController.forward();
  }

  @override
  void dispose() {
    emailController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  // ✅ DIO API (NO separate class)
  Future<void> sendEmailAPI() async {
    setState(() => isLoading = true);

    try {
      final response = await dio.post(
        "$baseurl/ForgetPassword/",
        data: {
          "email": emailController.text,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Email submitted successfully")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Network error")),
      );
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
              // 🔷 HEADER
              Container(
                width: double.infinity,
                color: primaryBlue,
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 32,
                  bottom: 36,
                ),
                child: Column(
                  children: const [
                    Icon(Icons.email, color: Colors.white, size: 50),
                    SizedBox(height: 10),
                    Text(
                      "Enter Email",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Section title
                      Container(
                        width: double.infinity,
                        color: lightBlue,
                        padding: EdgeInsets.all(16),
                        child: Text(
                          "Email Verification",
                          style: TextStyle(
                            color: primaryBlue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      // FORM
                      Container(
                        color: Colors.white,
                        padding: EdgeInsets.all(16),
                        child: Form(
                          key: formkey,
                          child: Column(
                            children: [
                              TextFormField(
                                controller: emailController,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return "Enter email";
                                  }
                                  if (!RegExp(
                                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                      .hasMatch(value)) {
                                    return "Enter valid email";
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  labelText: "Email *",
                                  prefixIcon: Icon(Icons.email,
                                      color: accentBlue),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // BUTTON
                      Padding(
                        padding: EdgeInsets.all(16),
                        child: SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: isLoading
                                ? null
                                : () {
                                    if (formkey.currentState!.validate()) {
                                      sendEmailAPI();
                                    }
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryBlue,
                            ),
                            child: isLoading
                                ? CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                : Text("Submit",style: TextStyle(color: Colors.white),),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}