import 'package:advocatebooking/user/login.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:flutter/material.dart';

class IpConfigPage extends StatefulWidget {
  const IpConfigPage({super.key});

  @override
  State<IpConfigPage> createState() => _IpConfigPageState();
}

class _IpConfigPageState extends State<IpConfigPage> {
  final TextEditingController ipController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  static const Color primaryBlue = Color(0xFF1B3A6B);
  static const Color accentBlue = Color(0xFF2557A7);

  void setBaseUrl() {
    if (formKey.currentState!.validate()) {
      setState(() {
        baseurl = "http://${ipController.text}";
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Base URL set to $baseurl")));

      Navigator.push(context, MaterialPageRoute(builder: (context) => login()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Server Configuration"),
        backgroundColor: primaryBlue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.settings, size: 60, color: accentBlue),
              SizedBox(height: 20),

              Text(
                "Enter Server IP Address",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: primaryBlue,
                ),
              ),

              SizedBox(height: 20),

              TextFormField(
                controller: ipController,

                decoration: InputDecoration(
                  labelText: "IP Address",
                  hintText: "192.168.1.1:5000",
                  prefixIcon: Icon(Icons.language, color: accentBlue),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter IP address";
                  }

                  // Basic IP validation
                 
                  return null;
                },
              ),

              SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: setBaseUrl,
                  style: ElevatedButton.styleFrom(backgroundColor: primaryBlue),
                  child: Text("Save & Apply"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
