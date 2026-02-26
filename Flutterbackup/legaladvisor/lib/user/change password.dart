// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/admin/adminhome.dart';
// import 'package:legaladvisor/user/userhome.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// void main(){
//   runApp(changepassword());
// }
//
// class changepassword extends StatelessWidget {
//   const changepassword({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: changepasswordsub(),);
//   }
// }
//
// class changepasswordsub extends StatefulWidget {
//   const changepasswordsub({Key? key}) : super(key: key);
//
//   @override
//   State<changepasswordsub> createState() => _State();
//
// }
//
// class _State extends State<changepasswordsub> {
//   TextEditingController current_password=TextEditingController();
//   TextEditingController new_password=TextEditingController();
//   TextEditingController confirm_password=TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(appBar: AppBar(
//       backgroundColor:Colors.brown,
//       title: Text("View user"),
//       leading: IconButton(onPressed: (){
//         Navigator.push(
//             context, MaterialPageRoute(
//             builder: (context) => userhome()));
//       }, icon: Icon(Icons.arrow_back)),
//     ),
//
//       body: Center(child:
//       Column(
//         children: [
//           TextField(controller: current_password,decoration: InputDecoration(hintText: 'current password',border: OutlineInputBorder()),),
//           TextField(controller: new_password,decoration: InputDecoration(hintText: 'new password',border: OutlineInputBorder()),),
//           TextField(controller: confirm_password,decoration: InputDecoration(hintText: 'confirm password',border: OutlineInputBorder()),),
//           ElevatedButton(onPressed: () async {
//             String password= current_password.text;
//             String newpassword=new_password.text ;
//             String confirmpassword=confirm_password.text ;
//
//             print("Hiii");
//             SharedPreferences prefs = await SharedPreferences.getInstance();
//             String? ip = prefs.getString("ip");
//             var response = await http.post(Uri.parse(ip.toString() + "/user_change_password"), body: {"current_password":current_password.text,"new_password":new_password.text,"confirm_password":confirm_password.text});
//             var jsonData = json.decode(response.body);
//             print(jsonData);
//
//             if (jsonData['status'] == "ok") {
//               prefs.setString('user', jsonData['type'].toString());
//               if(jsonData['type'] == "user") {
//                 Navigator.push(
//                     context, MaterialPageRoute(builder: (context) => userhome()));
//               }
//
//
//             }
//
//
//
//
//
//           },
//               child: Text("change password")),
//
//         ],
//       )
//
//         ,),);
//   }
// }







import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:legaladvisor/admin/adminhome.dart';
import 'package:legaladvisor/user/userhome.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../login.dart';

void main(){
  runApp(changepassword());
}

class changepassword extends StatelessWidget {
  const changepassword({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: changepasswordsub(),
      theme: ThemeData(
        fontFamily: 'Inter',
      ),
    );
  }
}

class changepasswordsub extends StatefulWidget {
  const changepasswordsub({Key? key}) : super(key: key);

  @override
  State<changepasswordsub> createState() => _State();
}

class _State extends State<changepasswordsub> {
  TextEditingController current_password=TextEditingController();
  TextEditingController new_password=TextEditingController();
  TextEditingController confirm_password=TextEditingController();

  bool _isLoading = false;
  bool _obscureCurrentPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;
  final _formKey = GlobalKey<FormState>();
  final Random _random = Random();

  Future<void> _changePassword() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        print("Hiii");
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String? ip = prefs.getString("ip");

        var response = await http.post(
            Uri.parse(ip.toString() + "/user_change_password"),
            body: {
              "lid": prefs.getString("lid"),
              "pwd": prefs.getString("pwd"),
              "current_password": current_password.text,
              "new_password": new_password.text,
              "confirm_password": confirm_password.text
            }
        );

        var jsonData = json.decode(response.body);
        print(jsonData);

        if (jsonData['status'] == "ok") {
            _showSuccessDialog("Password changed successfully!", () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => LoginApp()));
            });

        } else {
          _showErrorDialog(jsonData['status'] ?? "Failed to change password. Please check your current password.");
        }

      } catch (e) {
        _showErrorDialog("Connection error: $e");
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showSuccessDialog(String message, VoidCallback onOk) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, Colors.green.shade50],
            ),
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.4),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.lock_reset, color: Colors.white, size: 40),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Password Updated!',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 25),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.blue.shade500, Colors.purple.shade500],
                    ),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.shade300.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        onOk();
                      },
                      child: const Text(
                        "Continue",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, Colors.red.shade50],
            ),
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withOpacity(0.4),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.error_outline, color: Colors.white, size: 40),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Password Change Failed',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 25),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.blue.shade500, Colors.purple.shade500],
                    ),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.shade300.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Try Again",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                  ),
                ),
              ],
            ),
          ),
        ),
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
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.blue.shade800,
                  Colors.purple.shade800,
                  Colors.deepPurple.shade900,
                ],
              ),
            ),
          ),

          // Background Pattern
          Positioned(
            top: -50,
            right: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ),
          Positioned(
            bottom: -80,
            left: -80,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ),

          // Floating Particles
          ..._buildFloatingParticles(),

          SafeArea(
            child: Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => userhome()));
                          },
                          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Text(
                          'Change Password',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.blue.shade400, Colors.purple.shade400],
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
                        child: const Icon(Icons.security, color: Colors.white, size: 24),
                      ),
                    ],
                  ),
                ),

                // Content
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 30,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Header Section
                            Center(
                              child: Column(
                                children: [
                                  Container(
                                    width: 80,
                                    height: 80,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [Colors.blue.shade400, Colors.purple.shade400],
                                      ),
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.blue.shade300.withOpacity(0.4),
                                          blurRadius: 15,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.lock_person,
                                      color: Colors.white,
                                      size: 40,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  const Text(
                                    'Update Your Password',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Secure your account with a new password',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey.shade600,
                                      height: 1.4,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 32),

                            // Current Password Field
                            _buildPasswordField(
                              controller: current_password,
                              hintText: 'Current Password',
                              obscureText: _obscureCurrentPassword,
                              onToggle: () {
                                setState(() {
                                  _obscureCurrentPassword = !_obscureCurrentPassword;
                                });
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter current password';
                                }
                                return null;
                              },
                              icon: Icons.lock_outline,
                              color: Colors.blue,
                            ),
                            const SizedBox(height: 16),

                            // New Password Field
                            _buildPasswordField(
                              controller: new_password,
                              hintText: 'New Password',
                              obscureText: _obscureNewPassword,
                              onToggle: () {
                                setState(() {
                                  _obscureNewPassword = !_obscureNewPassword;
                                });
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter new password';
                                }
                                if (value.length < 6) {
                                  return 'Password must be at least 6 characters';
                                }
                                return null;
                              },
                              icon: Icons.lock_reset,
                              color: Colors.purple,
                            ),
                            const SizedBox(height: 16),

                            // Confirm Password Field
                            _buildPasswordField(
                              controller: confirm_password,
                              hintText: 'Confirm New Password',
                              obscureText: _obscureConfirmPassword,
                              onToggle: () {
                                setState(() {
                                  _obscureConfirmPassword = !_obscureConfirmPassword;
                                });
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please confirm your password';
                                }
                                if (value != new_password.text) {
                                  return 'Passwords do not match';
                                }
                                return null;
                              },
                              icon: Icons.lock_outline,
                              color: Colors.green,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Password strength: ${_getPasswordStrength(new_password.text)}',
                              style: TextStyle(
                                fontSize: 12,
                                color: _getPasswordStrengthColor(new_password.text),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 32),

                            // Change Password Button
                            Container(
                              width: double.infinity,
                              height: 56,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: _isLoading
                                      ? [Colors.grey.shade400, Colors.grey.shade600]
                                      : [Colors.blue.shade600, Colors.purple.shade600],
                                ),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: _isLoading
                                    ? []
                                    : [
                                  BoxShadow(
                                    color: Colors.blue.shade300.withOpacity(0.4),
                                    blurRadius: 15,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                onPressed: _isLoading ? null : _changePassword,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  elevation: 0,
                                  shadowColor: Colors.transparent,
                                  padding: EdgeInsets.zero,
                                ),
                                child: _isLoading
                                    ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    const Text(
                                      "Updating...",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                )
                                    : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.lock_reset, size: 20),
                                    const SizedBox(width: 8),
                                    const Text(
                                      "Change Password",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Security Tips
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.blue.shade100, width: 1),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.security, color: Colors.blue.shade700, size: 20),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Password Security Tips:',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.blue.shade700,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          '• Use at least 8 characters\n• Include numbers and symbols\n• Avoid common words\n• Don\'t reuse old passwords\n• Use a mix of uppercase and lowercase',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.blue.shade800,
                                            height: 1.5,
                                          ),
                                        ),
                                      ],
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hintText,
    required bool obscureText,
    required VoidCallback onToggle,
    required String? Function(String?)? validator,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        validator: validator,
        style: const TextStyle(
          fontSize: 16,
          height: 1.5,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.grey.shade500,
            height: 1.5,
          ),
          border: InputBorder.none,
          prefixIcon: Icon(icon, color: color, size: 20),
          suffixIcon: IconButton(
            icon: Icon(
              obscureText ? Icons.visibility_off : Icons.visibility,
              color: color,
              size: 20,
            ),
            onPressed: onToggle,
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(
              minWidth: 48,
              minHeight: 48,
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
        onChanged: (value) {
          setState(() {});
        },
      ),
    );
  }

  String _getPasswordStrength(String password) {
    if (password.isEmpty) return 'None';
    if (password.length < 6) return 'Weak';
    if (password.length < 8) return 'Fair';
    if (password.length < 10) return 'Good';
    return 'Strong';
  }

  Color _getPasswordStrengthColor(String password) {
    if (password.isEmpty) return Colors.grey;
    if (password.length < 6) return Colors.red;
    if (password.length < 8) return Colors.orange;
    if (password.length < 10) return Colors.blue;
    return Colors.green;
  }

  List<Widget> _buildFloatingParticles() {
    return List.generate(15, (index) {
      return Positioned(
        left: MediaQuery.of(context).size.width * (0.02 + _random.nextDouble() * 0.9),
        top: 40 + _random.nextDouble() * MediaQuery.of(context).size.height * 0.7,
        child: Container(
          width: 2 + _random.nextDouble() * 4,
          height: 2 + _random.nextDouble() * 4,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05 + _random.nextDouble() * 0.1),
            shape: BoxShape.circle,
          ),
        ),
      );
    });
  }
}