// import 'dart:core';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/foundation.dart';
// import 'dart:typed_data';
// import '../login.dart';
//
// void main() {
//   runApp(SignupApp());
// }
//
// class SignupApp extends StatelessWidget {
//   const SignupApp({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         body: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [
//                 Colors.blue.shade700,
//                 Colors.purple.shade700,
//               ],
//             ),
//           ),
//           child: SignupPage(),
//         ),
//       ),
//     );
//   }
// }
//
// class SignupPage extends StatefulWidget {
//   const SignupPage({Key? key}) : super(key: key);
//
//   @override
//   State<SignupPage> createState() => _SignupPageState();
// }
//
// class _SignupPageState extends State<SignupPage> {
//   // Text Editing Controllers
//   TextEditingController name = TextEditingController();
//   TextEditingController email = TextEditingController();
//   TextEditingController phone = TextEditingController();
//   TextEditingController qualification = TextEditingController();
//   TextEditingController experience = TextEditingController();
//   TextEditingController password = TextEditingController();
//   TextEditingController confirm_password = TextEditingController();
//
//   // Form Key for validation
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//
//   // State variables
//   bool _isLoading = false;
//   bool _obscurePassword = true;
//   bool _obscureConfirmPassword = true;
//   String? _selectedGender;
//   String? _laywerCategory = "Property";
//
//   // Lawyer categories
//   List<String> lawyertype = [
//     'Property', 'Family/Matrimonial', 'Civil', 'Criminal',
//     'Consumer', 'Labour/Employment', 'Corporate/Business',
//     'Banking and Finance', 'Documentation and Legal Drafting'
//   ];
//
//   // File upload variables
//   PlatformFile? _selectedImage;
//   PlatformFile? _selectedProof;
//   Uint8List? _webImageBytes;
//   Uint8List? _webProofBytes;
//
//   // Validation patterns (same as original)
//   final RegExp emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
//   final RegExp phoneRegex = RegExp(r'^[0-9]{10}$');
//   final RegExp nameRegex = RegExp(r'^[a-zA-Z\s]{2,}$');
//   final RegExp qualificationRegex = RegExp(r'^[a-zA-Z\s.,]{2,}$');
//   final RegExp experienceRegex = RegExp(r'^[0-9]{1,2}$');
//   final RegExp passwordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$');
//
//   // Validation methods (same as original)
//   String? _validateName(String? value) {
//     if (value == null || value.isEmpty) return 'Name is required';
//     if (!nameRegex.hasMatch(value)) return 'Name should contain only letters and spaces (min 2 characters)';
//     return null;
//   }
//
//   String? _validateEmail(String? value) {
//     if (value == null || value.isEmpty) return 'Email is required';
//     if (!emailRegex.hasMatch(value)) return 'Please enter a valid email address';
//     return null;
//   }
//
//   String? _validatePhone(String? value) {
//     if (value == null || value.isEmpty) return 'Phone number is required';
//     if (!phoneRegex.hasMatch(value)) return 'Please enter a valid 10-digit phone number';
//     return null;
//   }
//
//   String? _validateQualification(String? value) {
//     if (value == null || value.isEmpty) return 'Qualification is required';
//     if (!qualificationRegex.hasMatch(value)) return 'Please enter a valid qualification';
//     if (value.length < 2) return 'Qualification should be at least 2 characters';
//     return null;
//   }
//
//   String? _validateExperience(String? value) {
//     if (value == null || value.isEmpty) return 'Experience is required';
//     if (!experienceRegex.hasMatch(value)) return 'Please enter valid years of experience (1-99)';
//     final exp = int.tryParse(value);
//     if (exp == null || exp < 0 || exp > 99) return 'Experience should be between 0-99 years';
//     return null;
//   }
//
//   String? _validatePassword(String? value) {
//     if (value == null || value.isEmpty) return 'Password is required';
//     if (!passwordRegex.hasMatch(value)) {
//       return 'Password must contain:\n• 8+ characters\n• Uppercase letter\n• Lowercase letter\n• Number\n• Special character';
//     }
//     return null;
//   }
//
//   String? _validateConfirmPassword(String? value) {
//     if (value == null || value.isEmpty) return 'Please confirm your password';
//     if (value != password.text) return 'Passwords do not match';
//     return null;
//   }
//
//   String? _validateGender(String? value) {
//     if (value == null || value.isEmpty) return 'Gender is required';
//     return null;
//   }
//
//   // File picker methods (same as original)
//   Future<void> _pickImage() async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       allowMultiple: false,
//       type: FileType.any,
//     );
//
//     if (result != null) {
//       setState(() {
//         _selectedImage = result.files.first;
//         if (kIsWeb) _webImageBytes = result.files.first.bytes;
//       });
//     }
//   }
//
//   Future<void> _pickProof() async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       allowMultiple: false,
//       type: FileType.any,
//     );
//
//     if (result != null) {
//       setState(() {
//         _selectedProof = result.files.first;
//         if (kIsWeb) _webProofBytes = result.files.first.bytes;
//       });
//     }
//   }
//
//   // Registration method (same as original)
//   Future<void> _register() async {
//     if (!_formKey.currentState!.validate()) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please fix all errors before submitting")),
//       );
//       return;
//     }
//
//     if (_selectedGender == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please select your gender")),
//       );
//       return;
//     }
//
//     if (_selectedImage == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please upload your profile image")),
//       );
//       return;
//     }
//
//     if (_selectedProof == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please upload your proof document")),
//       );
//       return;
//     }
//
//     setState(() => _isLoading = true);
//
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? ip = prefs.getString("ip");
//
//     if (ip == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Server IP not found in preferences")),
//       );
//       setState(() => _isLoading = false);
//       return;
//     }
//
//     try {
//       var request = http.MultipartRequest('POST', Uri.parse('$ip/register'));
//
//       // Add form fields
//       request.fields['name'] = name.text;
//       request.fields['email'] = email.text;
//       request.fields['phone'] = phone.text;
//       request.fields['gender'] = _selectedGender!;
//       request.fields['qualification'] = qualification.text;
//       request.fields['experience'] = experience.text;
//       request.fields['password'] = password.text;
//       request.fields['confirm_password'] = confirm_password.text;
//       request.fields['category'] = _laywerCategory!;
//
//       // Add files
//       if (kIsWeb) {
//         if (_webImageBytes != null) {
//           request.files.add(http.MultipartFile.fromBytes(
//             'image',
//             _webImageBytes!,
//             filename: _selectedImage!.name,
//           ));
//         }
//         if (_webProofBytes != null) {
//           request.files.add(http.MultipartFile.fromBytes(
//             'proof',
//             _webProofBytes!,
//             filename: _selectedProof!.name,
//           ));
//         }
//       } else {
//         if (_selectedImage!.path != null) {
//           request.files.add(await http.MultipartFile.fromPath(
//             'image',
//             _selectedImage!.path!,
//           ));
//         }
//         if (_selectedProof!.path != null) {
//           request.files.add(await http.MultipartFile.fromPath(
//             'proof',
//             _selectedProof!.path!,
//           ));
//         }
//       }
//
//       var response = await request.send();
//       var responseString = await response.stream.bytesToString();
//       var jsonData = json.decode(responseString);
//
//       if (response.statusCode == 200) {
//         if (jsonData['status'] == 'ok' || jsonData.toString().toLowerCase().contains('ok')) {
//           _showSuccessDialog("Registration Successful!");
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text("Error: ${jsonData['message'] ?? jsonData.toString()}")),
//           );
//         }
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Server error: ${response.statusCode}")),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Connection error: $e")),
//       );
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }
//
//   void _showSuccessDialog(String message) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         backgroundColor: Colors.white,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         title: const Text(
//           'Success',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.green,
//           ),
//         ),
//         content: Text(message),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               Navigator.push(context, MaterialPageRoute(builder: (context) => LoginApp()));
//             },
//             child: const Text(
//               "Continue to Login",
//               style: TextStyle(color: Colors.blue),
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.all(24),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               // Back Button
//               Row(
//                 children: [
//                   IconButton(
//                     onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => LoginApp())),
//                     icon: Container(
//                       padding: const EdgeInsets.all(8),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.2),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: const Icon(Icons.arrow_back, color: Colors.white),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),
//
//               // Main Content Container
//               Container(
//                 padding: const EdgeInsets.all(32),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.95),
//                   borderRadius: BorderRadius.circular(20),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.3),
//                       blurRadius: 25,
//                       offset: const Offset(0, 10),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   children: [
//                     // Header with Image
//                     Container(
//                       padding: const EdgeInsets.all(20),
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                           colors: [
//                             Colors.blue.shade50,
//                             Colors.purple.shade50,
//                           ],
//                         ),
//                         borderRadius: BorderRadius.circular(16),
//                       ),
//                       child: Row(
//                         children: [
//                           Container(
//                             width: 80,
//                             height: 80,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(12),
//                               image: const DecorationImage(
//                                 image: NetworkImage(
//                                   "https://images.unsplash.com/photo-1589829545856-d10d557cf95f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80",
//                                 ),
//                                 fit: BoxFit.cover,
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.blue.shade300.withOpacity(0.3),
//                                   blurRadius: 10,
//                                   offset: const Offset(0, 4),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           const SizedBox(width: 20),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   'Join Our Legal Team',
//                                   style: TextStyle(
//                                     fontSize: 22,
//                                     fontWeight: FontWeight.bold,
//                                     color: Colors.blue.shade800,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Text(
//                                   'Fill in your details to create account',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.purple.shade700,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 32),
//
//                     // Personal Details Section
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Expanded(
//                           child: Column(
//                             children: [
//                               _buildTextField(
//                                 name,
//                                 'Full Name',
//                                 Icons.person_outline,
//                                 Colors.blue,
//                                 _validateName,
//                               ),
//                               const SizedBox(height: 16),
//                               _buildTextField(
//                                 email,
//                                 'Email Address',
//                                 Icons.email_outlined,
//                                 Colors.blue,
//                                 _validateEmail,
//                               ),
//                               const SizedBox(height: 16),
//                               _buildTextField(
//                                 phone,
//                                 'Phone Number',
//                                 Icons.phone_outlined,
//                                 Colors.blue,
//                                 _validatePhone,
//                                 keyboardType: TextInputType.phone,
//                               ),
//                               const SizedBox(height: 16),
//                               // Gender Dropdown
//                               Container(
//                                 decoration: BoxDecoration(
//                                   color: Colors.grey.shade50,
//                                   borderRadius: BorderRadius.circular(12),
//                                   border: Border.all(color: Colors.blue.withOpacity(0.3)),
//                                 ),
//                                 child: DropdownButtonFormField<String>(
//                                   value: _selectedGender,
//                                   decoration: InputDecoration(
//                                     hintText: 'Select Gender',
//                                     border: InputBorder.none,
//                                     prefixIcon: Icon(Icons.person_outline, color: Colors.blue),
//                                     contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//                                   ),
//                                   validator: _validateGender,
//                                   items: const [
//                                     DropdownMenuItem(value: 'Male', child: Text('Male')),
//                                     DropdownMenuItem(value: 'Female', child: Text('Female')),
//                                     DropdownMenuItem(value: 'Other', child: Text('Other')),
//                                   ],
//                                   onChanged: (value) => setState(() => _selectedGender = value),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(width: 20),
//
//                         // Professional Details Section
//                         Expanded(
//                           child: Column(
//                             children: [
//                               // Lawyer Category Dropdown
//                               Container(
//                                 decoration: BoxDecoration(
//                                   color: Colors.grey.shade50,
//                                   borderRadius: BorderRadius.circular(12),
//                                   border: Border.all(color: Colors.purple.withOpacity(0.3)),
//                                 ),
//                                 child: DropdownButtonFormField<String>(
//                                   value: _laywerCategory,
//                                   decoration: InputDecoration(
//                                     hintText: 'Select Lawyer Category',
//                                     border: InputBorder.none,
//                                     prefixIcon: Icon(Icons.category_outlined, color: Colors.purple),
//                                     contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//                                   ),
//                                   items: lawyertype.map((String value) {
//                                     return DropdownMenuItem<String>(
//                                       value: value,
//                                       child: Text(value),
//                                     );
//                                   }).toList(),
//                                   onChanged: (value) => setState(() => _laywerCategory = value),
//                                 ),
//                               ),
//                               const SizedBox(height: 16),
//                               _buildTextField(
//                                 qualification,
//                                 'Qualification',
//                                 Icons.school_outlined,
//                                 Colors.purple,
//                                 _validateQualification,
//                               ),
//                               const SizedBox(height: 16),
//                               _buildTextField(
//                                 experience,
//                                 'Years of Experience',
//                                 Icons.work_outline,
//                                 Colors.purple,
//                                 _validateExperience,
//                                 keyboardType: TextInputType.number,
//                               ),
//                               const SizedBox(height: 16),
//                               // Password Field
//                               Container(
//                                 decoration: BoxDecoration(
//                                   color: Colors.grey.shade50,
//                                   borderRadius: BorderRadius.circular(12),
//                                   border: Border.all(color: Colors.blue.shade200),
//                                 ),
//                                 child: TextFormField(
//                                   controller: password,
//                                   obscureText: _obscurePassword,
//                                   validator: _validatePassword,
//                                   decoration: InputDecoration(
//                                     hintText: 'Password',
//                                     border: InputBorder.none,
//                                     prefixIcon: Icon(Icons.lock_outline, color: Colors.blue.shade700),
//                                     suffixIcon: IconButton(
//                                       icon: Icon(
//                                         _obscurePassword ? Icons.visibility_off : Icons.visibility,
//                                         color: Colors.blue.shade700,
//                                       ),
//                                       onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
//                                     ),
//                                     contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(height: 16),
//                               // Confirm Password Field
//                               Container(
//                                 decoration: BoxDecoration(
//                                   color: Colors.grey.shade50,
//                                   borderRadius: BorderRadius.circular(12),
//                                   border: Border.all(color: Colors.purple.shade200),
//                                 ),
//                                 child: TextFormField(
//                                   controller: confirm_password,
//                                   obscureText: _obscureConfirmPassword,
//                                   validator: _validateConfirmPassword,
//                                   decoration: InputDecoration(
//                                     hintText: 'Confirm Password',
//                                     border: InputBorder.none,
//                                     prefixIcon: Icon(Icons.lock_outline, color: Colors.purple.shade700),
//                                     suffixIcon: IconButton(
//                                       icon: Icon(
//                                         _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
//                                         color: Colors.purple.shade700,
//                                       ),
//                                       onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
//                                     ),
//                                     contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 32),
//
//                     // File Upload Sections
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Profile Image',
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                   color: Colors.blue.shade800,
//                                 ),
//                               ),
//                               const SizedBox(height: 8),
//                               ElevatedButton.icon(
//                                 onPressed: _pickImage,
//                                 icon: Icon(Icons.photo_camera, color: Colors.white),
//                                 label: Text(
//                                   _selectedImage?.name ?? 'Upload Profile Image',
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.blue,
//                                   foregroundColor: Colors.white,
//                                   minimumSize: Size(double.infinity, 50),
//                                 ),
//                               ),
//                               if (_selectedImage != null)
//                                 Padding(
//                                   padding: const EdgeInsets.only(top: 8.0),
//                                   child: Text(
//                                     'Selected: ${_selectedImage!.name}',
//                                     style: TextStyle(
//                                       fontSize: 12,
//                                       color: Colors.green.shade700,
//                                     ),
//                                   ),
//                                 ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(width: 20),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Proof Document',
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                   color: Colors.purple.shade800,
//                                 ),
//                               ),
//                               const SizedBox(height: 8),
//                               ElevatedButton.icon(
//                                 onPressed: _pickProof,
//                                 icon: Icon(Icons.attach_file, color: Colors.white),
//                                 label: Text(
//                                   _selectedProof?.name ?? 'Upload Proof',
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.purple,
//                                   foregroundColor: Colors.white,
//                                   minimumSize: Size(double.infinity, 50),
//                                 ),
//                               ),
//                               if (_selectedProof != null)
//                                 Padding(
//                                   padding: const EdgeInsets.only(top: 8.0),
//                                   child: Text(
//                                     'Selected: ${_selectedProof!.name}',
//                                     style: TextStyle(
//                                       fontSize: 12,
//                                       color: Colors.green.shade700,
//                                     ),
//                                   ),
//                                 ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 32),
//
//                     // Register Button
//                     Container(
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           begin: Alignment.centerLeft,
//                           end: Alignment.centerRight,
//                           colors: [
//                             Colors.blue.shade600,
//                             Colors.purple.shade600,
//                           ],
//                         ),
//                         borderRadius: BorderRadius.circular(12),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.blue.shade300.withOpacity(0.4),
//                             blurRadius: 10,
//                             offset: const Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       child: SizedBox(
//                         width: double.infinity,
//                         height: 50,
//                         child: ElevatedButton(
//                           onPressed: _isLoading ? null : _register,
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.transparent,
//                             foregroundColor: Colors.white,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             elevation: 0,
//                             shadowColor: Colors.transparent,
//                           ),
//                           child: _isLoading
//                               ? const SizedBox(
//                             width: 20,
//                             height: 20,
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                               valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                             ),
//                           )
//                               : const Text(
//                             "Create Advocate Account",
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//
//                     // Footer Text
//                     Center(
//                       child: Text(
//                         'LegalAdvisor © 2024',
//                         style: TextStyle(
//                           color: Colors.grey.shade600,
//                           fontSize: 12,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTextField(
//       TextEditingController controller,
//       String hintText,
//       IconData icon,
//       Color color,
//       String? Function(String?)? validator, {
//         TextInputType keyboardType = TextInputType.text,
//       }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.grey.shade50,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: color.withOpacity(0.3)),
//       ),
//       child: TextFormField(
//         controller: controller,
//         validator: validator,
//         keyboardType: keyboardType,
//         decoration: InputDecoration(
//           hintText: hintText,
//           border: InputBorder.none,
//           prefixIcon: Icon(icon, color: color),
//           contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//           errorStyle: const TextStyle(
//             fontSize: 12,
//             height: 0.8,
//           ),
//         ),
//       ),
//     );
//   }
// }













import 'dart:core';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'dart:typed_data';
import '../login.dart';

void main() {
  runApp(SignupApp());
}

class SignupApp extends StatelessWidget {
  const SignupApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.blue.shade900,
                Colors.purple.shade800,
                Colors.deepPurple.shade900,
              ],
              stops: [0.0, 0.5, 1.0],
            ),
          ),
          child: SignupPage(),
        ),
      ),
    );
  }
}

class SignupPage extends StatefulWidget {
  const SignupPage({Key? key}) : super(key: key);

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  // Text Editing Controllers
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController qualification = TextEditingController();
  TextEditingController experience = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirm_password = TextEditingController();

  // Form Key for validation
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // State variables
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  String? _selectedGender;
  String? _laywerCategory = "Civil";

  // Lawyer categories
  List<String> lawyertype = [
    'Family/Matrimonial', 'Civil', 'Criminal',
    'Consumer', 'Labour/Employment', 'Corporate/Business',
    'Banking and Finance', 'Documentation and Legal Drafting','Others'
  ];

  // File upload variables
  PlatformFile? _selectedImage;
  PlatformFile? _selectedProof;
  Uint8List? _webImageBytes;
  Uint8List? _webProofBytes;

  // Validation patterns (same as original)
  final RegExp emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  final RegExp phoneRegex = RegExp(r'^[0-9]{10}$');
  final RegExp nameRegex = RegExp(r'^[a-zA-Z\s]{2,}$');
  final RegExp qualificationRegex = RegExp(r'^[a-zA-Z\s.,]{2,}$');
  final RegExp experienceRegex = RegExp(r'^[0-9]{1,2}$');
  final RegExp passwordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$');

  // Validation methods (same as original)
  String? _validateName(String? value) {
    if (value == null || value.isEmpty) return 'Name is required';
    if (!nameRegex.hasMatch(value)) return 'Name should contain only letters and spaces (min 2 characters)';
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    if (!emailRegex.hasMatch(value)) return 'Please enter a valid email address';
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) return 'Phone number is required';
    if (!phoneRegex.hasMatch(value)) return 'Please enter a valid 10-digit phone number';
    return null;
  }

  String? _validateQualification(String? value) {
    if (value == null || value.isEmpty) return 'Qualification is required';
    if (!qualificationRegex.hasMatch(value)) return 'Please enter a valid qualification';
    if (value.length < 2) return 'Qualification should be at least 2 characters';
    return null;
  }

  String? _validateExperience(String? value) {
    if (value == null || value.isEmpty) return 'Experience is required';
    if (!experienceRegex.hasMatch(value)) return 'Please enter valid years of experience (1-99)';
    final exp = int.tryParse(value);
    if (exp == null || exp < 0 || exp > 99) return 'Experience should be between 0-99 years';
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (!passwordRegex.hasMatch(value)) {
      return 'Password must contain:\n• 8+ characters\n• Uppercase letter\n• Lowercase letter\n• Number\n• Special character';
    }
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return 'Please confirm your password';
    if (value != password.text) return 'Passwords do not match';
    return null;
  }

  String? _validateGender(String? value) {
    if (value == null || value.isEmpty) return 'Gender is required';
    return null;
  }

  // File picker methods (same as original)
  Future<void> _pickImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.any,
      // allowedExtensions: ['jpg', 'jpeg', 'png', 'gif'],
    );

    if (result != null) {
      setState(() {
        _selectedImage = result.files.first;
        if (kIsWeb) _webImageBytes = result.files.first.bytes;
      });
    }
  }

  Future<void> _pickProof() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png'],
    );

    if (result != null) {
      setState(() {
        _selectedProof = result.files.first;
        if (kIsWeb) _webProofBytes = result.files.first.bytes;
      });
    }
  }

  // Registration method (same as original)
  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fix all errors before submitting")),
      );
      return;
    }

    if (_selectedGender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select your gender")),
      );
      return;
    }

    if (_selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please upload your profile image")),
      );
      return;
    }

    if (_selectedProof == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please upload your proof document")),
      );
      return;
    }

    setState(() => _isLoading = true);

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");

    if (ip == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Server IP not found in preferences")),
      );
      setState(() => _isLoading = false);
      return;
    }

    try {
      var request = http.MultipartRequest('POST', Uri.parse('$ip/register'));

      // Add form fields
      request.fields['name'] = name.text;
      request.fields['email'] = email.text;
      request.fields['phone'] = phone.text;
      request.fields['gender'] = _selectedGender!;
      request.fields['qualification'] = qualification.text;
      request.fields['experience'] = experience.text;
      request.fields['password'] = password.text;
      request.fields['confirm_password'] = confirm_password.text;
      request.fields['category'] = _laywerCategory!;

      // Add files - web vs mobile handling
      if (kIsWeb) {
        // Web file upload
        if (_webImageBytes != null) {
          request.files.add(http.MultipartFile.fromBytes(
            'image',
            _webImageBytes!,
            filename: _selectedImage!.name,
          ));
        }
        if (_webProofBytes != null) {
          request.files.add(http.MultipartFile.fromBytes(
            'proof',
            _webProofBytes!,
            filename: _selectedProof!.name,
          ));
        }
      } else {
        // Mobile file upload
        if (_selectedImage!.path != null) {
          request.files.add(await http.MultipartFile.fromPath(
            'image',
            _selectedImage!.path!,
          ));
        }
        if (_selectedProof!.path != null) {
          request.files.add(await http.MultipartFile.fromPath(
            'proof',
            _selectedProof!.path!,
          ));
        }
      }

      var response = await request.send();
      var responseString = await response.stream.bytesToString();
      var jsonData = json.decode(responseString);

      if (response.statusCode == 200) {
        if (jsonData['status'] == 'ok' || jsonData.toString().toLowerCase().contains('ok')) {
          _showSuccessDialog("Registration Successful!");
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Error: ${jsonData['message'] ?? jsonData.toString()}")),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Server error: ${response.statusCode}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Connection error: $e")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showSuccessDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [
                Colors.white,
                Colors.blue.shade50,
              ],
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.green, width: 2),
                ),
                child: const Icon(
                  Icons.check_circle_outline_rounded,
                  color: Colors.green,
                  size: 48,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Success!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.blue.shade600,
                      Colors.purple.shade600,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.shade300.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LoginApp()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(200, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Continue to Login',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Premium App Bar (Same as advocate code)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue.shade800.withOpacity(0.9),
                        Colors.purple.shade800.withOpacity(0.9),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Back Button with Glass Effect
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => LoginApp())),
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Title with Better Typography
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Advocate Registration',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Join our legal professionals team',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Colors.white.withOpacity(0.85),
                                letterSpacing: 0.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Registration Badge with Glow Effect
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Colors.blueAccent,
                              Colors.purpleAccent,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blueAccent.withOpacity(0.5),
                              blurRadius: 15,
                              spreadRadius: 2,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                            width: 1.5,
                          ),
                        ),
                        child: const Icon(
                          Icons.person_add_alt_1_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Main Content Area (Responsive for mobile/web)
                Container(
                  margin: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.97),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 40,
                        spreadRadius: -10,
                        offset: const Offset(0, 20),
                      ),
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Premium Header Section
                        Container(
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(30),
                              topRight: Radius.circular(30),
                            ),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.blue.shade900.withOpacity(0.7),
                              ],
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Colors.blueAccent,
                                      Colors.purpleAccent,
                                    ],
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.blueAccent.withOpacity(0.4),
                                      blurRadius: 15,
                                      spreadRadius: 2,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.gavel_rounded,
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Legal Advocate Registration',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Complete all fields to create your account',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.white.withOpacity(0.9),
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Form Content (Responsive layout)
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            children: [
                              // Responsive Row for Desktop/Tablet
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  if (constraints.maxWidth > 600) {
                                    // Desktop/Tablet layout
                                    return Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: _buildPersonalInfoSection(),
                                        ),
                                        const SizedBox(width: 24),
                                        Expanded(
                                          child: _buildProfessionalInfoSection(),
                                        ),
                                      ],
                                    );
                                  } else {
                                    // Mobile layout
                                    return Column(
                                      children: [
                                        _buildPersonalInfoSection(),
                                        const SizedBox(height: 24),
                                        _buildProfessionalInfoSection(),
                                      ],
                                    );
                                  }
                                },
                              ),
                              const SizedBox(height: 32),

                              // File Upload Section
                              _buildFileUploadSection(),
                              const SizedBox(height: 32),

                              // Register Button
                              Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    colors: [
                                      Colors.blue.shade600,
                                      Colors.purple.shade600,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.blue.shade300.withOpacity(0.4),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: SizedBox(
                                  width: double.infinity,
                                  height: 56,
                                  child: ElevatedButton(
                                    onPressed: _isLoading ? null : _register,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      elevation: 0,
                                      shadowColor: Colors.transparent,
                                    ),
                                    child: _isLoading
                                        ? const SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 3,
                                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                      ),
                                    )
                                        : const Text(
                                      "Create Advocate Account",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),

                              // Footer Text
                              Text(
                                'LegalAdvisor © 2026 | All rights reserved',
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPersonalInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Personal Information',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.blue
          ),
        ),
        const SizedBox(height: 16),
        _buildTextField(
          name,
          'Full Name',
          Icons.person_outline_rounded,
          Colors.blue,
          _validateName,
        ),
        const SizedBox(height: 12),
        _buildTextField(
          email,
          'Email Address',
          Icons.email_outlined,
          Colors.blue,
          _validateEmail,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 12),
        _buildTextField(
          phone,
          'Phone Number',
          Icons.phone_iphone_rounded,
          Colors.blue,
          _validatePhone,
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 12),
        // Gender Dropdown
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue.withOpacity(0.3)),
          ),
          child: DropdownButtonFormField<String>(
            value: _selectedGender,
            isExpanded: true,
            decoration: InputDecoration(
              hintText: 'Select Gender',
              border: InputBorder.none,
              prefixIcon: Icon(Icons.person_outline_rounded, color: Colors.blue),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
            validator: _validateGender,
            items: const [
              DropdownMenuItem(value: 'Male', child: Text('Male')),
              DropdownMenuItem(value: 'Female', child: Text('Female')),
              DropdownMenuItem(value: 'Other', child: Text('Other')),
            ],
            onChanged: (value) => setState(() => _selectedGender = value),
          ),
        ),
      ],
    );
  }

  Widget _buildProfessionalInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Professional Information',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.purple,
          ),
        ),
        const SizedBox(height: 16),
        // Lawyer Category Dropdown
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.purple.withOpacity(0.3)),
          ),
          child: DropdownButtonFormField<String>(
            value: _laywerCategory,
            isExpanded: true,
            decoration: InputDecoration(
              hintText: 'Select Lawyer Category',
              border: InputBorder.none,
              prefixIcon: Icon(Icons.category_outlined, color: Colors.purple),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
            items: lawyertype.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (value) => setState(() => _laywerCategory = value),
          ),
        ),
        const SizedBox(height: 12),
        _buildTextField(
          qualification,
          'Qualification',
          Icons.school_rounded,
          Colors.purple,
          _validateQualification,
        ),
        const SizedBox(height: 12),
        _buildTextField(
          experience,
          'Years of Experience',
          Icons.work_history_rounded,
          Colors.purple,
          _validateExperience,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 12),
        // Password Field
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: TextFormField(
            controller: password,
            obscureText: _obscurePassword,
            validator: _validatePassword,
            decoration: InputDecoration(
              hintText: 'Password',
              border: InputBorder.none,
              prefixIcon: Icon(Icons.lock_outline_rounded, color: Colors.blue.shade700),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  color: Colors.blue.shade700,
                ),
                onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Confirm Password Field
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.purple.shade200),
          ),
          child: TextFormField(
            controller: confirm_password,
            obscureText: _obscureConfirmPassword,
            validator: _validateConfirmPassword,
            decoration: InputDecoration(
              hintText: 'Confirm Password',
              border: InputBorder.none,
              prefixIcon: Icon(Icons.lock_outline_rounded, color: Colors.purple.shade700),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                  color: Colors.purple.shade700,
                ),
                onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFileUploadSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          // Desktop layout - side by side
          return Row(
            children: [
              Expanded(
                child: _buildFileUploadCard(
                  'Profile Image',
                  Icons.photo_camera_rounded,
                  Colors.blue,
                  _selectedImage,
                  _pickImage,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildFileUploadCard(
                  'Proof Document',
                  Icons.description_rounded,
                  Colors.purple,
                  _selectedProof,
                  _pickProof,
                ),
              ),
            ],
          );
        } else {
          // Mobile layout - stacked
          return Column(
            children: [
              _buildFileUploadCard(
                'Profile Image',
                Icons.photo_camera_rounded,
                Colors.blue,
                _selectedImage,
                _pickImage,
              ),
              const SizedBox(height: 16),
              _buildFileUploadCard(
                'Proof Document',
                Icons.description_rounded,
                Colors.purple,
                _selectedProof,
                _pickProof,
              ),
            ],
          );
        }
      },
    );
  }

  Widget _buildFileUploadCard(
      String title,
      IconData icon,
      Color color,
      PlatformFile? selectedFile,
      VoidCallback onPressed,
      ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: onPressed,
            icon: Icon(icon, color: Colors.white),
            label: Text(
              selectedFile?.name ?? 'Upload $title',
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 48),
            ),
          ),
          if (selectedFile != null)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.green, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Selected: ${selectedFile.name} (${(selectedFile.size / 1024).toStringAsFixed(1)} KB)',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.green.shade700,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller,
      String hintText,
      IconData icon,
      Color color,
      String? Function(String?)? validator, {
        TextInputType keyboardType = TextInputType.text,
      }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hintText,
          border: InputBorder.none,
          prefixIcon: Icon(icon, color: color),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          errorStyle: const TextStyle(
            fontSize: 12,
            height: 0.8,
          ),
        ),
      ),
    );
  }
}