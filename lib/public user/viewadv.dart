// import 'package:advocatebooking/user/login.dart'; // contains baseurl
// import 'package:advocatebooking/user/registration.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';

// class PublicUsrView extends StatefulWidget {
//   const PublicUsrView({super.key});

//   @override
//   State<PublicUsrView> createState() => _PublicUsrViewState();
// }

// class _PublicUsrViewState extends State<PublicUsrView> {
//   Dio dio = Dio();
//   List<dynamic> advocates = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     getAdvocates();
//   }

//   Future<void> getAdvocates() async {
//     try {
//       final response = await dio.get('$baseurl/ViewAdvocates/');
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         setState(() {
//           advocates = response.data;
//           isLoading = false;
//         });
//       } else {
//         print('Failed to fetch advocates');
//         setState(() {
//           isLoading = false;
//         });
//       }
//     } catch (e) {
//       print('Error fetching advocates: $e');
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(
//           image: DecorationImage(
//             image: NetworkImage(
//                 'https://img.freepik.com/free-photo/photorealistic-lawyer-environment_23-2151152218.jpg'),
//             fit: BoxFit.cover,
//           ),
//         ),
//         child: isLoading
//             ? const Center(child: CircularProgressIndicator())
//             : advocates.isEmpty
//                 ? const Center(child: Text('No advocates found.'))
//                 : ListView.builder(
//                     itemCount: advocates.length,
//                     itemBuilder: (context, index) {
//                       final adv = advocates[index];
//                       return Card(
//                         margin: const EdgeInsets.all(10),
//                         elevation: 5,
//                         child: Padding(
//                           padding: const EdgeInsets.all(12.0),
//                           child: ListTile(
//                             leading: ClipRRect(
//                               borderRadius: BorderRadius.circular(8),
//                               child: Image.network(
//                                 '$baseurl${adv['image']}',
//                                 width: 60,
//                                 height: 60,
//                                 fit: BoxFit.cover,
//                                 errorBuilder: (context, error, stackTrace) =>
//                                     const Icon(Icons.person),
//                               ),
//                             ),
//                             title: Text(
//                               adv['Name'],
//                               style:
//                                   const TextStyle(fontWeight: FontWeight.bold),
//                             ),
//                             subtitle: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const SizedBox(height: 6),
//                                 Text('Email: ${adv['Email']}'),
//                                 Text('Phone: ${adv['Phone'].toString()}'),
//                                 Text('Address: ${adv['Address']}'),
//                                 Text('Expertise: ${adv['Expertise']}'),
//                               ],
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//       ),
//     );
//   }
// }

import 'package:advocatebooking/user/chat.dart';
import 'package:advocatebooking/user/login.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

// ── Palette ───────────────────────────────────────────────────────────────────
const Color _primaryBlue = Color(0xFF1B3A6B);
const Color _accentBlue = Color(0xFF2557A7);
const Color _lightBlue = Color(0xFFE8EEF7);
const Color _sectionBg = Color(0xFFF4F6FA);
const Color _borderColor = Color(0xFFD0D9E8);
const Color _labelColor = Color(0xFF4A5568);

class PublicUsrView extends StatefulWidget {
  const PublicUsrView({super.key});

  @override
  State<PublicUsrView> createState() => _PublicUsrViewState();
}

class _PublicUsrViewState extends State<PublicUsrView>
    with SingleTickerProviderStateMixin {
  final Dio _dio = Dio();
  List<dynamic> advocates = [];
  List<dynamic> _filtered = [];
  bool isLoading = true;
  bool _hasError = false;
  final TextEditingController _searchCtrl = TextEditingController();

  late AnimationController _animCtrl;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeIn);
    _searchCtrl.addListener(_onSearch);
    getAdvocates();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  // ── API ──────────────────────────────────────────────────────────────────
  Future<void> getAdvocates() async {
    setState(() {
      isLoading = true;
      _hasError = false;
    });
    try {
      final response = await _dio.get('$baseurl/ViewAdvocates/');
      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(() {
          advocates = response.data;
          _filtered = response.data;
          isLoading = false;
        });
        _animCtrl.forward(from: 0);
      } else {
        setState(() {
          isLoading = false;
          _hasError = true;
        });
      }
    } catch (e) {
      print('Error fetching advocates: $e');
      setState(() {
        isLoading = false;
        _hasError = true;
      });
    }
  }

  void _onSearch() {
    final q = _searchCtrl.text.toLowerCase();
    setState(() {
      _filtered = advocates.where((a) {
        return (a['Name'] ?? '').toString().toLowerCase().contains(q) ||
            (a['Expertise'] ?? '').toString().toLowerCase().contains(q) ||
            (a['Address'] ?? '').toString().toLowerCase().contains(q) ||
            (a['Email'] ?? '').toString().toLowerCase().contains(q);
      }).toList();
    });
  }

  // ── BUILD ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _sectionBg,
      appBar: AppBar(
        backgroundColor: _primaryBlue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Advocates',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: getAdvocates,
            icon: const Icon(Icons.refresh, color: Colors.white, size: 22),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChatPage()),
              );
            },
            icon: const Icon(Icons.auto_awesome, color: Colors.white, size: 22),
          ),
        ],
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: _primaryBlue))
          : _hasError
          ? _errorView()
          : advocates.isEmpty
          ? _emptyView()
          : FadeTransition(
              opacity: _fadeAnim,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── WHITE HEADER + SEARCH ─────────────────────
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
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
                                color: _primaryBlue,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: _primaryBlue,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${_filtered.length} Found',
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
                          controller: _searchCtrl,
                          style: const TextStyle(fontSize: 14),
                          decoration: InputDecoration(
                            hintText: 'Search by name, expertise, location...',
                            hintStyle: TextStyle(
                              color: Colors.grey[400],
                              fontSize: 13,
                            ),
                            prefixIcon: const Icon(
                              Icons.search,
                              color: _accentBlue,
                              size: 20,
                            ),
                            suffixIcon: _searchCtrl.text.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(
                                      Icons.clear,
                                      size: 18,
                                      color: _labelColor,
                                    ),
                                    onPressed: () {
                                      _searchCtrl.clear();
                                    },
                                  )
                                : null,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: _borderColor,
                                width: 1.2,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: _accentBlue,
                                width: 1.8,
                              ),
                            ),
                            filled: true,
                            fillColor: _sectionBg,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ── STATS BAR ─────────────────────────────────
                  Container(
                    color: _lightBlue,
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.people_outline,
                          size: 14,
                          color: _primaryBlue,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${advocates.length} Advocates available',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: _primaryBlue,
                          ),
                        ),
                        if (_searchCtrl.text.isNotEmpty) ...[
                          const SizedBox(width: 10),
                          const Icon(
                            Icons.filter_list,
                            size: 14,
                            color: _accentBlue,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${_filtered.length} matching',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: _accentBlue,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  // ── LIST ──────────────────────────────────────
                  Expanded(
                    child: _filtered.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.search_off,
                                  size: 64,
                                  color: _borderColor,
                                ),
                                const SizedBox(height: 14),
                                const Text(
                                  'No advocates found',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: _labelColor,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                const Text(
                                  'Try a different search',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : RefreshIndicator(
                            onRefresh: getAdvocates,
                            color: _primaryBlue,
                            child: ListView.builder(
                              padding: const EdgeInsets.fromLTRB(
                                16,
                                12,
                                16,
                                24,
                              ),
                              itemCount: _filtered.length,
                              itemBuilder: (context, index) {
                                final adv = _filtered[index];
                                return SlideTransition(
                                  position:
                                      Tween<Offset>(
                                        begin: const Offset(0, 0.12),
                                        end: Offset.zero,
                                      ).animate(
                                        CurvedAnimation(
                                          parent: _animCtrl,
                                          curve: Interval(
                                            (index * 0.05).clamp(0.0, 0.8),
                                            1.0,
                                          ),
                                        ),
                                      ),
                                  child: _buildAdvocateCard(adv),
                                );
                              },
                            ),
                          ),
                  ),
                ],
              ),
            ),
    );
  }

  // ── ADVOCATE CARD ─────────────────────────────────────────────────────────
  Widget _buildAdvocateCard(dynamic adv) {
    final String name = adv['Name'] ?? 'Unknown';
    final String email = adv['Email'] ?? '';
    final String phone = adv['Phone']?.toString() ?? '';
    final String address = adv['Address'] ?? '';
    final String expertise = adv['Expertise'] ?? '';
    final String imageUrl = '$baseurl${adv['image'] ?? ''}';
    final String initial = name.isNotEmpty ? name[0].toUpperCase() : 'A';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── HEADER ──────────────────────────────────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar / image
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    imageUrl,
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: _lightBlue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          initial,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: _primaryBlue,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Name + expertise badge
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A202C),
                        ),
                      ),
                      const SizedBox(height: 5),
                      if (expertise.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: _lightBlue,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: _borderColor),
                          ),
                          child: Text(
                            expertise,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: _accentBlue,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
            const Divider(height: 1, color: _borderColor),
            const SizedBox(height: 10),

            // ── DETAIL ROWS ──────────────────────────────────────────────
            if (email.isNotEmpty)
              _detailRow(Icons.email_outlined, 'Email', email),
            if (email.isNotEmpty) const SizedBox(height: 7),

            if (phone.isNotEmpty)
              _detailRow(Icons.phone_outlined, 'Phone', phone),
            if (phone.isNotEmpty) const SizedBox(height: 7),

            if (address.isNotEmpty)
              _detailRow(Icons.location_on_outlined, 'Address', address),
          ],
        ),
      ),
    );
  }

  // ── DETAIL ROW ─────────────────────────────────────────────────────────────
  Widget _detailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: _lightBlue,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, size: 15, color: _accentBlue),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 58,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _labelColor,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF1A202C),
              fontWeight: FontWeight.w500,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ),
      ],
    );
  }

  // ── ERROR ─────────────────────────────────────────────────────────────────
  Widget _errorView() => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.error_outline, size: 64, color: _borderColor),
        const SizedBox(height: 16),
        const Text(
          'Failed to load advocates',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: _labelColor,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Tap retry to try again',
          style: TextStyle(fontSize: 13, color: Colors.grey),
        ),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: getAdvocates,
          icon: const Icon(Icons.refresh, size: 16),
          label: const Text('Retry'),
          style: ElevatedButton.styleFrom(
            backgroundColor: _primaryBlue,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            elevation: 0,
          ),
        ),
      ],
    ),
  );

  // ── EMPTY ─────────────────────────────────────────────────────────────────
  Widget _emptyView() => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.people_outline, size: 64, color: _borderColor),
        const SizedBox(height: 16),
        const Text(
          'No advocates found',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: _labelColor,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Check back later',
          style: TextStyle(fontSize: 13, color: Colors.grey),
        ),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: getAdvocates,
          icon: const Icon(Icons.refresh, size: 16),
          label: const Text('Refresh'),
          style: ElevatedButton.styleFrom(
            backgroundColor: _primaryBlue,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            elevation: 0,
          ),
        ),
      ],
    ),
  );
}
