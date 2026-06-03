import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CaseFilePage extends StatefulWidget {
  const CaseFilePage({super.key});

  @override
  State<CaseFilePage> createState() => _CaseFilePageState();
}

class _CaseFilePageState extends State<CaseFilePage> {
  String? selectedCaseType;
  bool loading = false;

  List<Map<String, dynamic>> requiredFiles = [];

  // Expanded list of case types
  final List<String> caseTypes = [
    'Divorce Case',
    'Criminal Case',
    'Civil Suit',
    'Property Dispute',
    'Child Custody Case',
    'Domestic Violence Case',
    'Maintenance / Alimony Case',
    'Dowry Harassment Case',
    'Cheque Bounce Case (NI Act)',
    'Motor Accident Claim (MACT)',
    'Consumer Complaint',
    'Labour / Employment Dispute',
    'Landlord Tenant Dispute',
    'Will & Succession Case',
    'Insolvency / Bankruptcy Case',
    'Company / Corporate Case',
    'Intellectual Property Case',
    'Tax / Revenue Case',
    'Writ Petition',
    'Bail Application',
  ];

  // ⚠️ Move API key to backend in production
  static const String openRouterApiKey =
      "YOUR_API_KEY";

  Future<void> fetchRequiredFiles(String caseType) async {
    setState(() {
      loading = true;
      requiredFiles = [];
    });

    try {
      final response = await http.post(
        Uri.parse('https://openrouter.ai/api/v1/chat/completions'),
        headers: {
          'Authorization': 'Bearer $openRouterApiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "model": "openai/gpt-4o-mini",
          "messages": [
            {
              "role": "system",
              "content":
                  "You are a legal assistant. Respond ONLY in JSON array format. "
                  "Each item must contain: name (string), required (boolean). "
                  "Example: [{\"name\":\"ID Proof\",\"required\":true}]",
            },
            {
              "role": "user",
              "content":
                  "List required and optional documents for a $caseType in court.",
            },
          ],
        }),
      );

      if (response.statusCode != 200) {
        throw Exception(response.body);
      }

      final Map<String, dynamic> data = jsonDecode(response.body);
      final String content = data['choices'][0]['message']['content'].toString();

      final List<dynamic> decoded = jsonDecode(content);

      setState(() {
        requiredFiles = decoded.map((e) => Map<String, dynamic>.from(e)).toList();
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
          print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Court Case Files'),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Case Type',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: DropdownButtonFormField<String>(
                  value: selectedCaseType,
                  isExpanded: true,
                  icon: const Icon(Icons.gavel),
                  items: caseTypes
                      .map(
                        (type) => DropdownMenuItem(
                          value: type,
                          child: Text(type),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() => selectedCaseType = value);
                    if (value != null) fetchRequiredFiles(value);
                  },
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Choose a case type',
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            if (loading)
              const Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 8),
                    Text('Fetching required documents...'),
                  ],
                ),
              ),

            if (!loading && requiredFiles.isEmpty && selectedCaseType != null)
              const Center(
                child: Text(
                  'No documents found.',
                  style: TextStyle(color: Colors.grey),
                ),
              ),

            if (!loading && requiredFiles.isNotEmpty) ...[
              const Text(
                'Required Documents',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
            ],

            Expanded(
              child: ListView.builder(
                itemCount: requiredFiles.length,
                itemBuilder: (context, index) {
                  final doc = requiredFiles[index];
                  final bool isRequired = doc['required'] == true;

                  return Card(
                    elevation: 1,
                    margin: const EdgeInsets.only(bottom: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      leading: Icon(
                        isRequired
                            ? Icons.assignment_turned_in
                            : Icons.insert_drive_file,
                        color: isRequired ? Colors.red : Colors.green,
                      ),
                      title: Text(
                        doc['name'],
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isRequired ? Colors.red : Colors.green,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          isRequired ? 'REQUIRED' : 'OPTIONAL',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
 