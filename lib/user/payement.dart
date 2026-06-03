// import 'package:advocatebooking/user/login.dart';
// import 'package:advocatebooking/user/registration.dart';
// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';

// class PaymentPage extends StatefulWidget {
//   final int adid; // Advocate ID
//   int caseid;

//    PaymentPage({
//     Key? key,
//     required this.adid,
//     required this.caseid,
//   }) : super(key: key);

//   @override
//   State<PaymentPage> createState() => _PaymentPageState();
// }

// class _PaymentPageState extends State<PaymentPage> with SingleTickerProviderStateMixin {
//   final TextEditingController _amountController = TextEditingController();
//   final TextEditingController _cardNumberController = TextEditingController();
//   final TextEditingController _cardHolderController = TextEditingController();
//   final TextEditingController _expiryController = TextEditingController();
//   final TextEditingController _cvvController = TextEditingController();
//   final TextEditingController _upiIdController = TextEditingController();

//   String _selectedPaymentMethod = 'Credit/Debit Card';
//   bool _isLoading = false;
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;

//   final List<String> _paymentMethods = [
//     'Credit/Debit Card',
//     'UPI',
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );
//     _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
//     );
//     _animationController.forward();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     _amountController.dispose();
//     _cardNumberController.dispose();
//     _cardHolderController.dispose();
//     _expiryController.dispose();
//     _cvvController.dispose();
//     _upiIdController.dispose();
//     super.dispose();
//   }

//   Future<void> _processPayment() async {
//     // Validate amount
//     if (_amountController.text.isEmpty) {
//       _showErrorSnackBar('Please enter an amount!');
//       return;
//     }

//     double amount = double.tryParse(_amountController.text) ?? 0;
//     if (amount <= 0) {
//       _showErrorSnackBar('Please enter a valid amount!');
//       return;
//     }

//     // Validate payment method details
//     if (_selectedPaymentMethod == 'Credit/Debit Card') {
//       if (_cardNumberController.text.isEmpty) {
//         _showErrorSnackBar('Please enter card number');
//         return;
//       }
//       if (_cardNumberController.text.replaceAll(' ', '').length < 16) {
//         _showErrorSnackBar('Please enter valid 16-digit card number');
//         return;
//       }
//       if (_cardHolderController.text.isEmpty) {
//         _showErrorSnackBar('Please enter card holder name');
//         return;
//       }
//       if (_expiryController.text.isEmpty) {
//         _showErrorSnackBar('Please enter expiry date (MM/YY)');
//         return;
//       }
//       if (_cvvController.text.isEmpty) {
//         _showErrorSnackBar('Please enter CVV');
//         return;
//       }
//       if (_cvvController.text.length < 3) {
//         _showErrorSnackBar('Please enter valid CVV');
//         return;
//       }
//     } else if (_selectedPaymentMethod == 'UPI') {
//       if (_upiIdController.text.isEmpty) {
//         _showErrorSnackBar('Please enter UPI ID');
//         return;
//       }
//       if (!_upiIdController.text.contains('@')) {
//         _showErrorSnackBar('Please enter a valid UPI ID (e.g., name@okhdfcbank)');
//         return;
//       }
//     }

//     setState(() {
//       _isLoading = true;
//     });

//     try {
//       Response response = await dio.post(
//         "$baseurl/PaymentApi/$loginid",
//         data: {
//           "ad_id": widget.adid,
//           "amount": amount,
//           'CASEID':widget.caseid,
//           "payment_method": _selectedPaymentMethod,
//           if (_selectedPaymentMethod == 'Credit/Debit Card') ...{
//             "card_number": _cardNumberController.text.replaceAll(' ', '').substring(
//               _cardNumberController.text.replaceAll(' ', '').length - 4
//             ),
//             "card_holder": _cardHolderController.text,
//           },
//           if (_selectedPaymentMethod == 'UPI') ...{
//             "upi_id": _upiIdController.text,
//           },
//         },
//       );

//       setState(() {
//         _isLoading = false;
//       });

//       // Safely extract payment ID
//       String paymentId = '';
//       if (response.data != null) {
//         if (response.data is Map) {
//           paymentId = response.data['id']?.toString() ?? '';
//         }
//       }

//       _showSuccessDialog(amount, paymentId);
      
//     } on DioException catch (e) {
//       setState(() {
//         _isLoading = false;
//       });

//       String errorMessage = "Payment failed";
//       if (e.response != null) {
//         errorMessage = e.response?.data?["error"]?.toString() ?? errorMessage;
//       }
//       _showErrorSnackBar(errorMessage);
      
//     } catch (e) {
//       setState(() {
//         _isLoading = false;
//       });
      
//       print('Unexpected error: $e');
//       _showErrorSnackBar("Payment processed but couldn't retrieve details");
      
//       // Still show success since payment succeeded in backend
//       _showSuccessDialog(amount, '');
//     }
//   }

//   void _showErrorSnackBar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: Colors.red,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//       ),
//     );
//   }

//   void _showSuccessDialog(double amount, String paymentId) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => Dialog(
//         elevation: 0,
//         backgroundColor: Colors.transparent,
//         child: Container(
//           padding: const EdgeInsets.all(24),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(30),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.2),
//                 spreadRadius: 5,
//                 blurRadius: 15,
//                 offset: const Offset(0, 5),
//               ),
//             ],
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: const BoxDecoration(
//                   color: Color(0xFF2E7D32),
//                   shape: BoxShape.circle,
//                 ),
//                 child: const Icon(
//                   Icons.check,
//                   color: Colors.white,
//                   size: 40,
//                 ),
//               ),
//               const SizedBox(height: 20),
//               const Text(
//                 'Payment Successful!',
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xFF1A1A3D),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF4A3B94).withOpacity(0.05),
//                   borderRadius: BorderRadius.circular(15),
//                   border: Border.all(
//                     color: const Color(0xFF4A3B94).withOpacity(0.2),
//                   ),
//                 ),
//                 child: Column(
//                   children: [
//                     Text(
//                       '₹${amount.toStringAsFixed(2)}',
//                       style: const TextStyle(
//                         fontSize: 32,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFF4A3B94),
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       'via $_selectedPaymentMethod',
//                       style: TextStyle(
//                         fontSize: 14,
//                         color: Colors.grey[600],
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       paymentId.isNotEmpty && paymentId != 'null'
//                           ? 'Payment ID: ${paymentId.length > 8 ? '${paymentId.substring(0, 8)}...' : paymentId}'
//                           : 'Payment ID: N/A',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.grey[500],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 24),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     Navigator.pop(context); // Close dialog
//                     Navigator.pop(context); // Go back
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF4A3B94),
//                     padding: const EdgeInsets.symmetric(vertical: 15),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     elevation: 0,
//                   ),
//                   child: const Text(
//                     'Done',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   void _formatExpiryDate(String value) {
//     if (value.length == 2 && !value.contains('/')) {
//       _expiryController.text = '$value/';
//       _expiryController.selection = TextSelection.fromPosition(
//         TextPosition(offset: _expiryController.text.length),
//       );
//     }
//   }

//   void _formatCardNumber(String value) {
//     String digits = value.replaceAll(RegExp(r'\D'), '');
//     String formatted = '';
//     for (int i = 0; i < digits.length; i++) {
//       if (i > 0 && i % 4 == 0) {
//         formatted += '  ';
//       }
//       formatted += digits[i];
//     }
//     if (_cardNumberController.text != formatted) {
//       _cardNumberController.value = TextEditingValue(
//         text: formatted,
//         selection: TextSelection.collapsed(offset: formatted.length),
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
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: const Icon(Icons.payment, color: Colors.white, size: 24),
//             ),
//             const SizedBox(width: 12),
//             const Text(
//               'Payment',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 letterSpacing: 1.2,
//               ),
//             ),
//           ],
//         ),
//       ),
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [Color(0xFF1A1A3D), Color(0xFF2A2A5A)],
//           ),
//         ),
//         child: SafeArea(
//           child: FadeTransition(
//             opacity: _fadeAnimation,
//             child: SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 children: [
//                   // Header Illustration
//                   Container(
//                     padding: const EdgeInsets.all(25),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.1),
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.payment,
//                       size: 60,
//                       color: Colors.white,
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   // Payment Card
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(24),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(30),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.2),
//                           spreadRadius: 2,
//                           blurRadius: 20,
//                           offset: const Offset(0, 10),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Title
//                         const Text(
//                           'Complete Payment',
//                           style: TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                             color: Color(0xFF1A1A3D),
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         const Text(
//                           'Secure and encrypted transaction',
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.grey,
//                           ),
//                         ),
//                         const SizedBox(height: 24),

//                         // Amount Field
//                         const Text(
//                           'Amount',
//                           style: TextStyle(
//                             fontSize: 15,
//                             fontWeight: FontWeight.w600,
//                             color: Color(0xFF1A1A3D),
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         Container(
//                           decoration: BoxDecoration(
//                             color: Colors.grey.withOpacity(0.05),
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                           child: TextFormField(
//                             controller: _amountController,
//                             keyboardType: TextInputType.number,
//                             style: const TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: Color(0xFF4A3B94),
//                             ),
//                             decoration: InputDecoration(
//                               prefixText: '₹ ',
//                               prefixStyle: const TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                                 color: Color(0xFF4A3B94),
//                               ),
//                               hintText: '0.00',
//                               hintStyle: TextStyle(
//                                 fontSize: 18,
//                                 color: Colors.grey[400],
//                               ),
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(15),
//                                 borderSide: BorderSide.none,
//                               ),
//                               filled: true,
//                               fillColor: Colors.transparent,
//                               contentPadding: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                                 vertical: 16,
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 20),

//                         // Payment Method Selection
//                         const Text(
//                           'Payment Method',
//                           style: TextStyle(
//                             fontSize: 15,
//                             fontWeight: FontWeight.w600,
//                             color: Color(0xFF1A1A3D),
//                           ),
//                         ),
//                         const SizedBox(height: 12),
//                         Container(
//                           padding: const EdgeInsets.all(8),
//                           decoration: BoxDecoration(
//                             color: Colors.grey.withOpacity(0.05),
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                           child: Row(
//                             children: _paymentMethods.map((method) {
//                               final isSelected = _selectedPaymentMethod == method;
//                               return Expanded(
//                                 child: GestureDetector(
//                                   onTap: () {
//                                     setState(() {
//                                       _selectedPaymentMethod = method;
//                                     });
//                                   },
//                                   child: Container(
//                                     padding: const EdgeInsets.symmetric(vertical: 12),
//                                     decoration: BoxDecoration(
//                                       color: isSelected
//                                           ? const Color(0xFF4A3B94)
//                                           : Colors.transparent,
//                                       borderRadius: BorderRadius.circular(12),
//                                     ),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       children: [
//                                         Icon(
//                                           method == 'Credit/Debit Card'
//                                               ? Icons.credit_card
//                                               : Icons.qr_code_scanner,
//                                           size: 18,
//                                           color: isSelected
//                                               ? Colors.white
//                                               : Colors.grey,
//                                         ),
//                                         const SizedBox(width: 8),
//                                         Text(
//                                           method == 'Credit/Debit Card'
//                                               ? 'Card'
//                                               : 'UPI',
//                                           style: TextStyle(
//                                             color: isSelected
//                                                 ? Colors.white
//                                                 : Colors.grey,
//                                             fontWeight: isSelected
//                                                 ? FontWeight.bold
//                                                 : FontWeight.normal,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             }).toList(),
//                           ),
//                         ),
//                         const SizedBox(height: 20),

//                         // Dynamic Payment Form
//                         if (_selectedPaymentMethod == 'Credit/Debit Card')
//                           _buildCardForm()
//                         else if (_selectedPaymentMethod == 'UPI')
//                           _buildUpiForm(),
                        
//                         const SizedBox(height: 30),

//                         // Pay Button
//                         Container(
//                           width: double.infinity,
//                           height: 55,
//                           decoration: BoxDecoration(
//                             gradient: const LinearGradient(
//                               colors: [Color(0xFF4A3B94), Color(0xFF6B4E9E)],
//                               begin: Alignment.centerLeft,
//                               end: Alignment.centerRight,
//                             ),
//                             borderRadius: BorderRadius.circular(15),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: const Color(0xFF4A3B94).withOpacity(0.3),
//                                 spreadRadius: 1,
//                                 blurRadius: 10,
//                                 offset: const Offset(0, 5),
//                               ),
//                             ],
//                           ),
//                           child: ElevatedButton(
//                             onPressed: _isLoading ? null : _processPayment,
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.transparent,
//                               shadowColor: Colors.transparent,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(15),
//                               ),
//                             ),
//                             child: _isLoading
//                                 ? const Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       SizedBox(
//                                         width: 20,
//                                         height: 20,
//                                         child: CircularProgressIndicator(
//                                           color: Colors.white,
//                                           strokeWidth: 2,
//                                         ),
//                                       ),
//                                       SizedBox(width: 12),
//                                       Text(
//                                         'Processing...',
//                                         style: TextStyle(
//                                           fontSize: 18,
//                                           fontWeight: FontWeight.bold,
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                     ],
//                                   )
//                                 : Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       const Icon(
//                                         Icons.lock,
//                                         color: Colors.white,
//                                         size: 20,
//                                       ),
//                                       const SizedBox(width: 8),
//                                       Text(
//                                         'Pay ₹${_amountController.text.isEmpty ? '0.00' : _amountController.text}',
//                                         style: const TextStyle(
//                                           fontSize: 18,
//                                           fontWeight: FontWeight.bold,
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                           ),
//                         ),

//                         const SizedBox(height: 16),

//                         // Security Note
//                         Center(
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               const Icon(
//                                 Icons.verified_user,
//                                 size: 14,
//                                 color: Colors.grey,
//                               ),
//                               const SizedBox(width: 6),
//                               Text(
//                                 'Secure payment powered by Law Mate',
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: Colors.grey[600],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildCardForm() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Card Number',
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w500,
//             color: Color(0xFF1A1A3D),
//           ),
//         ),
//         const SizedBox(height: 8),
//         Container(
//           decoration: BoxDecoration(
//             color: Colors.grey.withOpacity(0.05),
//             borderRadius: BorderRadius.circular(15),
//           ),
//           child: TextFormField(
//             controller: _cardNumberController,
//             keyboardType: TextInputType.number,
//             maxLength: 19,
//             onChanged: _formatCardNumber,
//             decoration: InputDecoration(
//               hintText: '1234 5678 9012 3456',
//               hintStyle: TextStyle(color: Colors.grey[400]),
//               prefixIcon: const Icon(
//                 Icons.credit_card,
//                 color: Color(0xFF4A3B94),
//                 size: 20,
//               ),
//               counterText: '',
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(15),
//                 borderSide: BorderSide.none,
//               ),
//               filled: true,
//               fillColor: Colors.transparent,
//               contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 20,
//                 vertical: 16,
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 16),

//         const Text(
//           'Card Holder Name',
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w500,
//             color: Color(0xFF1A1A3D),
//           ),
//         ),
//         const SizedBox(height: 8),
//         Container(
//           decoration: BoxDecoration(
//             color: Colors.grey.withOpacity(0.05),
//             borderRadius: BorderRadius.circular(15),
//           ),
//           child: TextFormField(
//             controller: _cardHolderController,
//             textCapitalization: TextCapitalization.characters,
//             decoration: InputDecoration(
//               hintText: 'JOHN DOE',
//               hintStyle: TextStyle(color: Colors.grey[400]),
//               prefixIcon: const Icon(
//                 Icons.person,
//                 color: Color(0xFF4A3B94),
//                 size: 20,
//               ),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(15),
//                 borderSide: BorderSide.none,
//               ),
//               filled: true,
//               fillColor: Colors.transparent,
//               contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 20,
//                 vertical: 16,
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 16),

//         Row(
//           children: [
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Expiry Date',
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w500,
//                       color: Color(0xFF1A1A3D),
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Container(
//                     decoration: BoxDecoration(
//                       color: Colors.grey.withOpacity(0.05),
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: TextFormField(
//                       controller: _expiryController,
//                       keyboardType: TextInputType.number,
//                       maxLength: 5,
//                       onChanged: _formatExpiryDate,
//                       decoration: InputDecoration(
//                         hintText: 'MM/YY',
//                         hintStyle: TextStyle(color: Colors.grey[400]),
//                         counterText: '',
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15),
//                           borderSide: BorderSide.none,
//                         ),
//                         filled: true,
//                         fillColor: Colors.transparent,
//                         contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 20,
//                           vertical: 16,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'CVV',
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w500,
//                       color: Color(0xFF1A1A3D),
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Container(
//                     decoration: BoxDecoration(
//                       color: Colors.grey.withOpacity(0.05),
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: TextFormField(
//                       controller: _cvvController,
//                       keyboardType: TextInputType.number,
//                       maxLength: 4,
//                       obscureText: true,
//                       decoration: InputDecoration(
//                         hintText: '123',
//                         hintStyle: TextStyle(color: Colors.grey[400]),
//                         prefixIcon: const Icon(
//                           Icons.security,
//                           color: Color(0xFF4A3B94),
//                           size: 20,
//                         ),
//                         counterText: '',
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15),
//                           borderSide: BorderSide.none,
//                         ),
//                         filled: true,
//                         fillColor: Colors.transparent,
//                         contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 20,
//                           vertical: 16,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 8),
        
//         // Card Security Note
//         Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: const Color(0xFF4A3B94).withOpacity(0.05),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Row(
//             children: [
//               const Icon(
//                 Icons.verified,
//                 size: 16,
//                 color: Color(0xFF4A3B94),
//               ),
//               const SizedBox(width: 8),
//               Expanded(
//                 child: Text(
//                   'Your card information is encrypted and secure',
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: Colors.grey[600],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildUpiForm() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'UPI ID',
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w500,
//             color: Color(0xFF1A1A3D),
//           ),
//         ),
//         const SizedBox(height: 8),
//         Container(
//           decoration: BoxDecoration(
//             color: Colors.grey.withOpacity(0.05),
//             borderRadius: BorderRadius.circular(15),
//           ),
//           child: TextFormField(
//             controller: _upiIdController,
//             keyboardType: TextInputType.emailAddress,
//             decoration: InputDecoration(
//               hintText: 'username@okhdfcbank',
//               hintStyle: TextStyle(color: Colors.grey[400]),
//               prefixIcon: const Icon(
//                 Icons.qr_code_scanner,
//                 color: Color(0xFF4A3B94),
//                 size: 20,
//               ),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(15),
//                 borderSide: BorderSide.none,
//               ),
//               filled: true,
//               fillColor: Colors.transparent,
//               contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 20,
//                 vertical: 16,
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 16),
        
//         // UPI Apps
       
//       ],
//     );
//   }

//   Widget _buildUpiAppIcon(String name, IconData icon) {
//     return Column(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(10),
//           decoration: BoxDecoration(
//             color: Colors.grey.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Icon(
//             icon,
//             size: 24,
//             color: const Color(0xFF4A3B94),
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           name,
//           style: const TextStyle(
//             fontSize: 10,
//             color: Colors.grey,
//           ),
//         ),
//       ],
//     );
//   }
// }


import 'package:advocatebooking/user/login.dart';
import 'package:advocatebooking/user/registration.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class PaymentPage extends StatefulWidget {
  final int adid;
  int caseid;

  PaymentPage({Key? key, required this.adid, required this.caseid})
      : super(key: key);

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _cardHolderController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  final TextEditingController _upiIdController = TextEditingController();

  String _selectedPaymentMethod = 'Credit/Debit Card';
  bool _isLoading = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final List<String> _paymentMethods = ['Credit/Debit Card', 'UPI'];

  // ── Color palette ──────────────────────────────────────────────────────────
  static const Color primaryBlue = Color(0xFF1B3A6B);
  static const Color accentBlue  = Color(0xFF2557A7);
  static const Color lightBlue   = Color(0xFFE8EEF7);
  static const Color sectionBg   = Color(0xFFF4F6FA);
  static const Color borderColor = Color(0xFFD0D9E8);
  static const Color labelColor  = Color(0xFF4A5568);
  static const Color requiredRed = Color(0xFFE53E3E);

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
    _amountController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _animationController.dispose();
    _amountController.dispose();
    _cardNumberController.dispose();
    _cardHolderController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    _upiIdController.dispose();
    super.dispose();
  }

  // ── PROCESS PAYMENT ────────────────────────────────────────────────────────
  Future<void> _processPayment() async {
    if (_amountController.text.isEmpty) {
      _showError('Please enter an amount!'); return;
    }
    double amount = double.tryParse(_amountController.text) ?? 0;
    if (amount <= 0) { _showError('Please enter a valid amount!'); return; }

    if (_selectedPaymentMethod == 'Credit/Debit Card') {
      if (_cardNumberController.text.isEmpty) { _showError('Please enter card number'); return; }
      if (_cardNumberController.text.replaceAll(' ', '').length < 16) { _showError('Please enter valid 16-digit card number'); return; }
      if (_cardHolderController.text.isEmpty) { _showError('Please enter card holder name'); return; }
      if (_expiryController.text.isEmpty) { _showError('Please enter expiry date (MM/YY)'); return; }
      if (_cvvController.text.isEmpty) { _showError('Please enter CVV'); return; }
      if (_cvvController.text.length < 3) { _showError('Please enter valid CVV'); return; }
    } else if (_selectedPaymentMethod == 'UPI') {
      if (_upiIdController.text.isEmpty) { _showError('Please enter UPI ID'); return; }
      if (!_upiIdController.text.contains('@')) { _showError('Please enter a valid UPI ID (e.g., name@okhdfcbank)'); return; }
    }

    setState(() => _isLoading = true);

    try {
      Response response = await dio.post(
        "$baseurl/PaymentApi/$loginid",
        data: {
          "ad_id": widget.adid,
          "amount": amount,
          'CASEID': widget.caseid,
          "payment_method": _selectedPaymentMethod,
          if (_selectedPaymentMethod == 'Credit/Debit Card') ...{
            "card_number": _cardNumberController.text.replaceAll(' ', '').substring(
              _cardNumberController.text.replaceAll(' ', '').length - 4),
            "card_holder": _cardHolderController.text,
          },
          if (_selectedPaymentMethod == 'UPI') ...{
            "upi_id": _upiIdController.text,
          },
        },
      );

      setState(() => _isLoading = false);

      String paymentId = '';
      if (response.data != null && response.data is Map) {
        paymentId = response.data['id']?.toString() ?? '';
      }
      _showSuccessDialog(amount, paymentId);

    } on DioException catch (e) {
      setState(() => _isLoading = false);
      String msg = "Payment failed";
      if (e.response != null) msg = e.response?.data?["error"]?.toString() ?? msg;
      _showError(msg);
    } catch (e) {
      setState(() => _isLoading = false);
      print('Unexpected error: $e');
      _showSuccessDialog(amount, '');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: Colors.red,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  // ── SUCCESS DIALOG ─────────────────────────────────────────────────────────
  void _showSuccessDialog(double amount, String paymentId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        elevation: 0,
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle,
                    color: Color(0xFF2E7D32), size: 48),
              ),
              const SizedBox(height: 16),
              const Text(
                'Payment Successful!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: primaryBlue,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: lightBlue,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: borderColor),
                ),
                child: Column(
                  children: [
                    Text(
                      '₹${amount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: primaryBlue,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'via $_selectedPaymentMethod',
                      style: const TextStyle(
                          fontSize: 13, color: labelColor),
                    ),
                    if (paymentId.isNotEmpty && paymentId != 'null') ...[
                      const SizedBox(height: 4),
                      Text(
                        'Payment ID: ${paymentId.length > 8 ? '${paymentId.substring(0, 8)}...' : paymentId}',
                        style: const TextStyle(
                            fontSize: 11, color: Colors.grey),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    elevation: 0,
                  ),
                  child: const Text('Done',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _formatExpiryDate(String value) {
    if (value.length == 2 && !value.contains('/')) {
      _expiryController.text = '$value/';
      _expiryController.selection = TextSelection.fromPosition(
        TextPosition(offset: _expiryController.text.length),
      );
    }
  }

  void _formatCardNumber(String value) {
    String digits = value.replaceAll(RegExp(r'\D'), '');
    String formatted = '';
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && i % 4 == 0) formatted += '  ';
      formatted += digits[i];
    }
    if (_cardNumberController.text != formatted) {
      _cardNumberController.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }

  // ── BUILD ──────────────────────────────────────────────────────────────────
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
          'Payment',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
        centerTitle: true,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── PAGE TITLE ──
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: lightBlue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.payment,
                          color: accentBlue, size: 22),
                    ),
                    const SizedBox(width: 12),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Complete Payment',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: primaryBlue,
                          ),
                        ),
                        Text(
                          'Secure and encrypted transaction',
                          style: TextStyle(
                              fontSize: 12, color: labelColor),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // ── AMOUNT SECTION ──
              _sectionHeader('Payment Amount'),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _fieldLabel('Amount', required: true),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: primaryBlue,
                      ),
                      decoration: InputDecoration(
                        prefixText: '₹  ',
                        prefixStyle: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: primaryBlue,
                        ),
                        hintText: '0.00',
                        hintStyle: TextStyle(
                            fontSize: 20, color: Colors.grey[400]),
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
                            horizontal: 14, vertical: 14),
                      ),
                    ),
                  ],
                ),
              ),

              // ── PAYMENT METHOD ──
              _sectionHeader('Payment Method'),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: sectionBg,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: borderColor, width: 1.2),
                  ),
                  child: Row(
                    children: _paymentMethods.map((method) {
                      final isSelected = _selectedPaymentMethod == method;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () =>
                              setState(() => _selectedPaymentMethod = method),
                          child: Container(
                            padding:
                                const EdgeInsets.symmetric(vertical: 11),
                            decoration: BoxDecoration(
                              color: isSelected ? primaryBlue : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  method == 'Credit/Debit Card'
                                      ? Icons.credit_card
                                      : Icons.qr_code_scanner,
                                  size: 16,
                                  color: isSelected
                                      ? Colors.white
                                      : labelColor,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  method == 'Credit/Debit Card'
                                      ? 'Card'
                                      : 'UPI',
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : labelColor,
                                    fontSize: 13,
                                    fontWeight: isSelected
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              // ── CARD / UPI FORM ──
              _sectionHeader(_selectedPaymentMethod == 'Credit/Debit Card'
                  ? 'Card Details'
                  : 'UPI Details'),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: _selectedPaymentMethod == 'Credit/Debit Card'
                    ? _buildCardForm()
                    : _buildUpiForm(),
              ),

              // ── PAY BUTTON ──
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: Column(
                  children: [
                    const Divider(color: borderColor, height: 1),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _processPayment,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryBlue,
                          disabledBackgroundColor:
                              primaryBlue.withOpacity(0.5),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          elevation: 0,
                        ),
                        child: _isLoading
                            ? const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                        color: Colors.white, strokeWidth: 2),
                                  ),
                                  SizedBox(width: 10),
                                  Text('Processing...',
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white)),
                                ],
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.lock_outline,
                                      color: Colors.white, size: 18),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Pay  ₹${_amountController.text.isEmpty ? '0.00' : _amountController.text}',
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.verified_user_outlined,
                            size: 13, color: Colors.grey),
                        const SizedBox(width: 6),
                        Text(
                          'Secure payment powered by Law Mate',
                          style: TextStyle(
                              fontSize: 11, color: Colors.grey[500]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // ── SECTION HEADER ─────────────────────────────────────────────────────────
  Widget _sectionHeader(String title) {
    return Container(
      color: lightBlue,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: primaryBlue,
        ),
      ),
    );
  }

  Widget _fieldLabel(String text, {bool required = false}) {
    return Row(
      children: [
        Text(text,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: primaryBlue,
            )),
        if (required)
          const Text(' *',
              style: TextStyle(
                  color: requiredRed, fontWeight: FontWeight.bold)),
      ],
    );
  }

  // ── INPUT FIELD DECORATION ─────────────────────────────────────────────────
  InputDecoration _inputDeco(String hint, IconData icon,
      {String? counterText}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
      prefixIcon: Icon(icon, color: accentBlue, size: 18),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: borderColor, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: accentBlue, width: 1.8),
      ),
      filled: true,
      fillColor: sectionBg,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      counterText: counterText ?? '',
    );
  }

  // ── CARD FORM ──────────────────────────────────────────────────────────────
  Widget _buildCardForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel('Card Number', required: true),
        const SizedBox(height: 6),
        TextFormField(
          controller: _cardNumberController,
          keyboardType: TextInputType.number,
          maxLength: 19,
          onChanged: _formatCardNumber,
          style: const TextStyle(fontSize: 14),
          decoration: _inputDeco('1234  5678  9012  3456', Icons.credit_card),
        ),
        const SizedBox(height: 14),

        _fieldLabel('Card Holder Name', required: true),
        const SizedBox(height: 6),
        TextFormField(
          controller: _cardHolderController,
          textCapitalization: TextCapitalization.characters,
          style: const TextStyle(fontSize: 14),
          decoration: _inputDeco('JOHN DOE', Icons.person_outline),
        ),
        const SizedBox(height: 14),

        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _fieldLabel('Expiry', required: true),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _expiryController,
                    keyboardType: TextInputType.number,
                    maxLength: 5,
                    onChanged: _formatExpiryDate,
                    style: const TextStyle(fontSize: 14),
                    decoration: _inputDeco('MM/YY', Icons.date_range_outlined),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _fieldLabel('CVV', required: true),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _cvvController,
                    keyboardType: TextInputType.number,
                    maxLength: 4,
                    obscureText: true,
                    style: const TextStyle(fontSize: 14),
                    decoration: _inputDeco('•••', Icons.security_outlined),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Encryption note
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: lightBlue,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: borderColor),
          ),
          child: const Row(
            children: [
              Icon(Icons.verified_outlined, size: 14, color: accentBlue),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Your card information is encrypted and secure',
                  style: TextStyle(fontSize: 11, color: labelColor),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── UPI FORM ───────────────────────────────────────────────────────────────
  Widget _buildUpiForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel('UPI ID', required: true),
        const SizedBox(height: 6),
        TextFormField(
          controller: _upiIdController,
          keyboardType: TextInputType.emailAddress,
          style: const TextStyle(fontSize: 14),
          decoration: _inputDeco(
              'username@okhdfcbank', Icons.qr_code_scanner_outlined),
        ),
        const SizedBox(height: 10),

        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: lightBlue,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: borderColor),
          ),
          child: const Row(
            children: [
              Icon(Icons.info_outline, size: 14, color: accentBlue),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Enter your UPI ID in the format: username@bankname',
                  style: TextStyle(fontSize: 11, color: labelColor),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}