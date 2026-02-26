// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/login.dart';
//
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
//
// void main(){
//   runApp(usignup());
// }
//
// class usignup extends StatelessWidget {
// const usignup ({Key? key}) : super(key: key);
//
// @override
// Widget build(BuildContext context) {
// return MaterialApp(home: signupsub(),);
// }
// }
//
// class signupsub extends StatefulWidget {
// const signupsub({Key? key}) : super(key: key);
//
// @override
// State<signupsub> createState() => _State();
// }
//
// class _State extends State<signupsub> {
//   TextEditingController name=TextEditingController();
//   TextEditingController email=TextEditingController();
//   TextEditingController phone=TextEditingController();
//   TextEditingController pin=TextEditingController();
//   TextEditingController post=TextEditingController();
//   TextEditingController place=TextEditingController();
//   TextEditingController password=TextEditingController();
//   TextEditingController confirm_password=TextEditingController();
//
//   @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     appBar: AppBar(
//       backgroundColor:Colors.brown,
//       title: Text("register"),
//
//
//     ),
//
//     body: Center(child:
//     Column(
//       children: [
//         TextField(controller: name,decoration: InputDecoration(hintText: 'name',border: OutlineInputBorder()),),
//         TextField(controller: email,decoration: InputDecoration(hintText: 'email',border: OutlineInputBorder()),),
//         TextField(controller: phone,decoration: InputDecoration(hintText: 'phone',border: OutlineInputBorder()),),
//         TextField(controller: pin,decoration: InputDecoration(hintText: 'pin',border: OutlineInputBorder()),),
//         TextField(controller: post,decoration: InputDecoration(hintText: 'post',border: OutlineInputBorder()),),
//         TextField(controller: place,decoration: InputDecoration(hintText: 'place',border: OutlineInputBorder()),),
//         TextField(controller: password,decoration: InputDecoration(hintText: 'password',border: OutlineInputBorder()),),
//         TextField(controller: confirm_password,decoration: InputDecoration(hintText: 'confirm_password',border: OutlineInputBorder()),),
//         ElevatedButton(onPressed: () async {
//
//
//           SharedPreferences prefs = await SharedPreferences.getInstance();
//           String? ip = prefs.getString("ip");
//
//           var response = await http.post(Uri.parse('${prefs.getString("ip")}/uregister'), body: {"name":name.text,"email":email.text,"phone":phone.text,"pin":pin.text,"post":post.text,"place":place.text,"password":password.text,"confirm_password":confirm_password.text});
//           var jsonData = json.decode(response.body);
//           print(jsonData);
//
//     Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginApp()));
//
//
//
//
//
//
//
//         },
//             child: Text("register")),
//
//       ],
//     )
//
//       ,),);
// }
// }
//
//
//
//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/login.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// void main() {
//   runApp(usignup());
// }
//
// class usignup extends StatelessWidget {
//   const usignup({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Legal Advisor',
//       theme: ThemeData(
//         primarySwatch: Colors.brown,
//         fontFamily: 'Poppins',
//         inputDecorationTheme: InputDecorationTheme(
//           filled: true,
//           fillColor: Colors.white,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//             borderSide: BorderSide.none,
//           ),
//           contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//         ),
//       ),
//       home: signupsub(),
//     );
//   }
// }
//
// class signupsub extends StatefulWidget {
//   const signupsub({Key? key}) : super(key: key);
//
//   @override
//   State<signupsub> createState() => _SignupScreenState();
// }
//
// class _SignupScreenState extends State<signupsub> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController name = TextEditingController();
//   final TextEditingController email = TextEditingController();
//   final TextEditingController phone = TextEditingController();
//   final TextEditingController pin = TextEditingController();
//   final TextEditingController post = TextEditingController();
//   final TextEditingController place = TextEditingController();
//   final TextEditingController password = TextEditingController();
//   final TextEditingController confirmPassword = TextEditingController();
//
//   bool _isLoading = false;
//   bool _obscurePassword = true;
//   bool _obscureConfirmPassword = true;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: EdgeInsets.all(24),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Back button and title
//               Row(
//                 children: [
//                   IconButton(
//                     onPressed: () => Navigator.pop(context),
//                     icon: Icon(Icons.arrow_back_ios, color: Colors.brown),
//                     padding: EdgeInsets.zero,
//                     constraints: BoxConstraints(),
//                   ),
//                   SizedBox(width: 16),
//                   Text(
//                     "Create Account",
//                     style: TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.brown[800],
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 8),
//               Text(
//                 "Fill in your details to get started",
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.grey[600],
//                 ),
//               ),
//               SizedBox(height: 32),
//
//               // Form
//               Form(
//                 key: _formKey,
//                 child: Column(
//                   children: [
//                     _buildTextField(
//                       controller: name,
//                       hintText: 'Full Name',
//                       prefixIcon: Icons.person_outline,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please enter your name';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(height: 16),
//                     _buildTextField(
//                       controller: email,
//                       hintText: 'Email Address',
//                       prefixIcon: Icons.email_outlined,
//                       keyboardType: TextInputType.emailAddress,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please enter your email';
//                         }
//                         if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
//                           return 'Please enter a valid email';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(height: 16),
//                     _buildTextField(
//                       controller: phone,
//                       hintText: 'Phone Number',
//                       prefixIcon: Icons.phone_outlined,
//                       keyboardType: TextInputType.phone,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please enter your phone number';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(height: 16),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: _buildTextField(
//                             controller: pin,
//                             hintText: 'PIN Code',
//                             prefixIcon: Icons.location_on_outlined,
//                             keyboardType: TextInputType.number,
//                             validator: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return 'Please enter PIN code';
//                               }
//                               return null;
//                             },
//                           ),
//                         ),
//                         SizedBox(width: 16),
//                         Expanded(
//                           child: _buildTextField(
//                             controller: post,
//                             hintText: 'Post Office',
//                             prefixIcon: Icons.local_post_office_outlined,
//                             validator: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return 'Please enter post office';
//                               }
//                               return null;
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 16),
//                     _buildTextField(
//                       controller: place,
//                       hintText: 'Place',
//                       prefixIcon: Icons.place_outlined,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please enter your place';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(height: 16),
//                     _buildPasswordField(
//                       controller: password,
//                       hintText: 'Password',
//                       obscureText: _obscurePassword,
//                       onToggle: () {
//                         setState(() {
//                           _obscurePassword = !_obscurePassword;
//                         });
//                       },
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please enter password';
//                         }
//                         if (value.length < 6) {
//                           return 'Password must be at least 6 characters';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(height: 16),
//                     _buildPasswordField(
//                       controller: confirmPassword,
//                       hintText: 'Confirm Password',
//                       obscureText: _obscureConfirmPassword,
//                       onToggle: () {
//                         setState(() {
//                           _obscureConfirmPassword = !_obscureConfirmPassword;
//                         });
//                       },
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please confirm your password';
//                         }
//                         if (value != password.text) {
//                           return 'Passwords do not match';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(height: 32),
//
//                     // Register Button
//                     SizedBox(
//                       width: double.infinity,
//                       height: 56,
//                       child: ElevatedButton(
//                         onPressed: _isLoading ? null : _register,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.brown,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           elevation: 2,
//                         ),
//                         child: _isLoading
//                             ? SizedBox(
//                           height: 20,
//                           width: 20,
//                           child: CircularProgressIndicator(
//                             strokeWidth: 2,
//                             valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                           ),
//                         )
//                             : Text(
//                           "Create Account",
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 24),
//
//                     // Login redirect
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(
//                           "Already have an account? ",
//                           style: TextStyle(color: Colors.grey[600]),
//                         ),
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(builder: (context) => LoginApp()),
//                             );
//                           },
//                           child: Text(
//                             "Sign In",
//                             style: TextStyle(
//                               color: Colors.brown,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ],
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
//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String hintText,
//     required IconData prefixIcon,
//     TextInputType? keyboardType,
//     String? Function(String?)? validator,
//   }) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: keyboardType,
//       validator: validator,
//       decoration: InputDecoration(
//         hintText: hintText,
//         prefixIcon: Icon(prefixIcon, color: Colors.brown),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: Colors.brown, width: 2),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildPasswordField({
//     required TextEditingController controller,
//     required String hintText,
//     required bool obscureText,
//     required VoidCallback onToggle,
//     required String? Function(String?)? validator,
//   }) {
//     return TextFormField(
//       controller: controller,
//       obscureText: obscureText,
//       validator: validator,
//       decoration: InputDecoration(
//         hintText: hintText,
//         prefixIcon: Icon(Icons.lock_outline, color: Colors.brown),
//         suffixIcon: IconButton(
//           onPressed: onToggle,
//           icon: Icon(
//             obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
//             color: Colors.grey,
//           ),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: Colors.brown, width: 2),
//         ),
//       ),
//     );
//   }
//
//   Future<void> _register() async {
//     if (_formKey.currentState!.validate()) {
//       setState(() {
//         _isLoading = true;
//       });
//
//       try {
//         SharedPreferences prefs = await SharedPreferences.getInstance();
//         String? ip = prefs.getString("ip");
//
//         var response = await http.post(
//           Uri.parse('${prefs.getString("ip")}/uregister'),
//           body: {
//             "name": name.text,
//             "email": email.text,
//             "phone": phone.text,
//             "pin": pin.text,
//             "post": post.text,
//             "place": place.text,
//             "password": password.text,
//             "confirm_password": confirmPassword.text,
//           },
//         );
//
//         var jsonData = json.decode(response.body);
//         print(jsonData);
//
//         // Show success message
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Registration successful!'),
//             backgroundColor: Colors.green,
//           ),
//         );
//
//         // Navigate to login after a short delay
//         await Future.delayed(Duration(milliseconds: 1500));
//         Navigator.push(context, MaterialPageRoute(builder: (context) => LoginApp()));
//
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Registration failed. Please try again.'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       } finally {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }
//
//   @override
//   void dispose() {
//     name.dispose();
//     email.dispose();
//     phone.dispose();
//     pin.dispose();
//     post.dispose();
//     place.dispose();
//     password.dispose();
//     confirmPassword.dispose();
//     super.dispose();
//   }
// }


import 'dart:core';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:legaladvisor/login.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

void main(){
  runApp(usignup());
}

class usignup extends StatelessWidget {
  const usignup({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: signupsub());
  }
}

class signupsub extends StatefulWidget {
  const signupsub({Key? key}) : super(key: key);

  @override
  State<signupsub> createState() => _State();
}

class _State extends State<signupsub> {
  // Text Editing Controllers
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController pin = TextEditingController();
  TextEditingController post = TextEditingController();
  TextEditingController place = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirm_password = TextEditingController();

  // Form Key for validation
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // State variables
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  // Validation patterns
  final RegExp emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  final RegExp phoneRegex = RegExp(r'^[0-9]{10}$');
  final RegExp pinRegex = RegExp(r'^[0-9]{6}$');
  final RegExp nameRegex = RegExp(r'^[a-zA-Z\s]{2,}$');
  final RegExp passwordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$');

  // Validation messages
  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    if (!nameRegex.hasMatch(value)) {
      return 'Name should contain only letters and spaces (min 2 characters)';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    if (!phoneRegex.hasMatch(value)) {
      return 'Please enter a valid 10-digit phone number';
    }
    return null;
  }

  String? _validatePin(String? value) {
    if (value == null || value.isEmpty) {
      return 'PIN code is required';
    }
    if (!pinRegex.hasMatch(value)) {
      return 'Please enter a valid 6-digit PIN code';
    }
    return null;
  }

  String? _validatePost(String? value) {
    if (value == null || value.isEmpty) {
      return 'Post office is required';
    }
    if (value.length < 2) {
      return 'Post office should be at least 2 characters';
    }
    return null;
  }

  String? _validatePlace(String? value) {
    if (value == null || value.isEmpty) {
      return 'Place is required';
    }
    if (value.length < 2) {
      return 'Place should be at least 2 characters';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (!passwordRegex.hasMatch(value)) {
      return 'Password must contain:\n• 8+ characters\n• Uppercase letter\n• Lowercase letter\n• Number\n• Special character';
    }
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != password.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  Future<void> _register() async {
    // Validate all fields before proceeding
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fix all errors before submitting")),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");

    if (ip == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Server IP not found in preferences")),
      );
      setState(() {
        _isLoading = false;
      });
      return;
    }

    try {
      var response = await http.post(
          Uri.parse('${prefs.getString("ip")}/uregister'),
          body: {
            "name": name.text.trim(),
            "email": email.text.trim(),
            "phone": phone.text.trim(),
            "pin": pin.text.trim(),
            "post": post.text.trim(),
            "place": place.text.trim(),
            "password": password.text,
            "confirm_password": confirm_password.text
          }
      );

      var jsonData = json.decode(response.body);
      print(jsonData);

      if (jsonData['status'] == "ok") {
        _showSuccessDialog("Registration Successful!");
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(jsonData['message'] ?? "Registration failed")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Connection error: $e")),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showSuccessDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Success',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginApp()));
            },
            child: const Text(
              "Continue to Login",
              style: TextStyle(color: Colors.blue),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background with gradient theme
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.blue.shade700,
                  Colors.purple.shade700,
                ],
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Back Button
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => {
                            print("Back button pressed"),
                            Navigator.pop(context)},
                          icon: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.arrow_back, color: Colors.white),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Main Content Container
                    Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 25,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Header with Image
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.blue.shade50,
                                  Colors.purple.shade50,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                // Image Section
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    image: const DecorationImage(
                                      image: NetworkImage(
                                        "https://images.unsplash.com/photo-1560250097-0b93528c311a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80",
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.blue.shade300.withOpacity(0.3),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 20),
                                // Text Section
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Create User Account',
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blue.shade800,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Fill in your details to get started',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.purple.shade700,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 32),

                          // Form Fields in Two Columns
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Left Column - Personal Details
                              Expanded(
                                child: Column(
                                  children: [
                                    _buildTextField(
                                      name,
                                      'Full Name',
                                      Icons.person_outline,
                                      Colors.blue,
                                      _validateName,
                                    ),
                                    const SizedBox(height: 16),
                                    _buildTextField(
                                      email,
                                      'Email Address',
                                      Icons.email_outlined,
                                      Colors.blue,
                                      _validateEmail,
                                    ),
                                    const SizedBox(height: 16),
                                    _buildTextField(
                                      phone,
                                      'Phone Number',
                                      Icons.phone_outlined,
                                      Colors.blue,
                                      _validatePhone,
                                    ),
                                    const SizedBox(height: 16),
                                    _buildTextField(
                                      pin,
                                      'PIN Code',
                                      Icons.location_on_outlined,
                                      Colors.blue,
                                      _validatePin,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 20),
                              // Right Column - Address Details
                              Expanded(
                                child: Column(
                                  children: [
                                    _buildTextField(
                                      post,
                                      'Post Office',
                                      Icons.location_city_outlined,
                                      Colors.purple,
                                      _validatePost,
                                    ),
                                    const SizedBox(height: 16),
                                    _buildTextField(
                                      place,
                                      'Place',
                                      Icons.place_outlined,
                                      Colors.purple,
                                      _validatePlace,
                                    ),
                                    const SizedBox(height: 16),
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
                                          prefixIcon: Icon(Icons.lock_outline, color: Colors.blue.shade700),
                                          suffixIcon: IconButton(
                                            icon: Icon(
                                              _obscurePassword ? Icons.visibility_off : Icons.visibility,
                                              color: Colors.blue.shade700,
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                _obscurePassword = !_obscurePassword;
                                              });
                                            },
                                          ),
                                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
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
                                          prefixIcon: Icon(Icons.lock_outline, color: Colors.purple.shade700),
                                          suffixIcon: IconButton(
                                            icon: Icon(
                                              _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                                              color: Colors.purple.shade700,
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                _obscureConfirmPassword = !_obscureConfirmPassword;
                                              });
                                            },
                                          ),
                                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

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
                              height: 50,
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
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                                    : const Text(
                                  "Create User Account",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          // Footer Text
                          Center(
                            child: Text(
                              'LegalAdvisor © 2026',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12,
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
        ],
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller,
      String hintText,
      IconData icon,
      Color color,
      String? Function(String?)? validator,
      ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: TextFormField(
        controller: controller,
        validator: validator,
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