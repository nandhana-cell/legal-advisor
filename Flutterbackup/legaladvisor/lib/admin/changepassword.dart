// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/admin/adminhome.dart';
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
//     backgroundColor:Colors.brown,
//     title: Text("View verified advocate"),
//       leading: IconButton(onPressed: (){
//         Navigator.push(
//             context, MaterialPageRoute(
//             builder: (context) => adminhome()));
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
//             var response = await http.post(Uri.parse(ip.toString() + "/admin_change_password"), body: {"current_password":current_password.text,"new_password":new_password.text,"confirm_password":confirm_password.text});
//             var jsonData = json.decode(response.body);
//             print(jsonData);
//
//             if (jsonData['status'] == "ok") {
//               prefs.setString('admin', jsonData['type'].toString());
//               if(jsonData['type'] == "admin") {
//                 Navigator.push(
//                     context, MaterialPageRoute(builder: (context) => adminhome()));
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
//       ,),);
//   }
// }







// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/admin/adminhome.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// void main() {
//   runApp(const changepassword());
// }
//
// class changepassword extends StatelessWidget {
//   const changepassword({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: changepasswordsub(),
//     );
//   }
// }
//
// class changepasswordsub extends StatefulWidget {
//   const changepasswordsub({Key? key}) : super(key: key);
//
//   @override
//   State<changepasswordsub> createState() => _State();
// }
//
// class _State extends State<changepasswordsub> {
//   TextEditingController current_password = TextEditingController();
//   TextEditingController new_password = TextEditingController();
//   TextEditingController confirm_password = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.brown.shade800,
//         title: const Text("Change Password"),
//         leading: IconButton(
//           onPressed: () {
//             Navigator.push(
//                 context, MaterialPageRoute(builder: (context) => const adminhome()));
//           },
//           icon: const Icon(Icons.arrow_back),
//         ),
//       ),
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         // 🌈 Add gradient background
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF8B4513), Color(0xFFDAA520)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: SingleChildScrollView(
//           child: Center(
//             child: Padding(
//               padding: const EdgeInsets.all(25.0),
//               child: Column(
//                 children: [
//                   const SizedBox(height: 40),
//                   const Icon(
//                     Icons.admin_panel_settings,
//                     color: Colors.white,
//                     size: 100,
//                   ),
//                   const SizedBox(height: 10),
//                   const Text(
//                     "Admin - Change Password",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       letterSpacing: 1,
//                     ),
//                   ),
//                   const SizedBox(height: 30),
//                   // 💎 Card-like form container
//                   Container(
//                     padding: const EdgeInsets.all(20),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.15),
//                       borderRadius: BorderRadius.circular(20),
//                       border: Border.all(color: Colors.white24),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.2),
//                           blurRadius: 8,
//                           offset: const Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       children: [
//                         buildTextField(
//                             controller: current_password,
//                             hint: "Current Password",
//                             icon: Icons.lock_person),
//                         const SizedBox(height: 20),
//                         buildTextField(
//                             controller: new_password,
//                             hint: "New Password",
//                             icon: Icons.lock_reset),
//                         const SizedBox(height: 20),
//                         buildTextField(
//                             controller: confirm_password,
//                             hint: "Confirm Password",
//                             icon: Icons.verified_user_outlined),
//                         const SizedBox(height: 30),
//                         // 🌟 Gradient button
//                         Container(
//                           width: double.infinity,
//                           height: 50,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(30),
//                             gradient: const LinearGradient(
//                               colors: [Color(0xFFFFA726), Color(0xFFFF7043)],
//                             ),
//                           ),
//                           child: ElevatedButton(
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.transparent,
//                               shadowColor: Colors.transparent,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(30),
//                               ),
//                             ),
//                             onPressed: () async {
//                               String password = current_password.text;
//                               String newpassword = new_password.text;
//                               String confirmpassword = confirm_password.text;
//
//                               SharedPreferences prefs =
//                               await SharedPreferences.getInstance();
//                               String? ip = prefs.getString("ip");
//                               var response = await http.post(
//                                 Uri.parse(ip.toString() + "/admin_change_password"),
//                                 body: {
//                                   "current_password": current_password.text,
//                                   "new_password": new_password.text,
//                                   "confirm_password": confirm_password.text
//                                 },
//                               );
//                               var jsonData = json.decode(response.body);
//                               print(jsonData);
//
//                               if (jsonData['status'] == "ok") {
//                                 prefs.setString(
//                                     'admin', jsonData['type'].toString());
//                                 if (jsonData['type'] == "admin") {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) => const adminhome(),
//                                     ),
//                                   );
//                                 }
//                               }
//                             },
//                             child: const Text(
//                               "Change Password",
//                               style: TextStyle(
//                                   fontSize: 18,
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.bold),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 40),
//                   Text(
//                     "Keep your account secure 🔒",
//                     style: TextStyle(
//                         color: Colors.white.withOpacity(0.9),
//                         fontStyle: FontStyle.italic),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   // 🎨 Reusable styled TextField widget
//   Widget buildTextField({
//     required TextEditingController controller,
//     required String hint,
//     required IconData icon,
//   }) {
//     return TextField(
//       controller: controller,
//       obscureText: true,
//       style: const TextStyle(color: Colors.white),
//       decoration: InputDecoration(
//         prefixIcon: Icon(icon, color: Colors.white),
//         hintText: hint,
//         hintStyle: TextStyle(color: Colors.white.withOpacity(0.8)),
//         filled: true,
//         fillColor: Colors.white.withOpacity(0.1),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(15),
//           borderSide: const BorderSide(color: Colors.white54),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(15),
//           borderSide: const BorderSide(color: Colors.white, width: 2),
//         ),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:legaladvisor/admin/adminhome.dart';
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
    return MaterialApp(home: changepasswordsub(),);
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

  Future<void> _changePassword() async {
    if (current_password.text.isEmpty || new_password.text.isEmpty || confirm_password.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    if (new_password.text != confirm_password.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("New passwords do not match")),
      );
      return;
    }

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
          Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => LoginApp())
          );
        });

      } else {
        _showErrorDialog(jsonData['message'] ?? "Password change failed");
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

  void _showSuccessDialog(String message, VoidCallback onOk) {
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
              onOk();
            },
            child: const Text(
              "Continue",
              style: TextStyle(color: Colors.blue),
            ),
          )
        ],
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
                    gradient: LinearGradient(
                      colors: [Colors.red.shade400, Colors.red.shade600],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.shade300.withOpacity(0.4),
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
              child: Column(
                children: [
                  // Back Button and Title
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => adminhome())
                          );
                        },
                        icon: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.arrow_back, color: Colors.white),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Change Password',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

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
                        // Header Icon
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.blue.shade100,
                                Colors.purple.shade100,
                              ],
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.lock_reset,
                            size: 40,
                            color: Colors.blue,
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Update Your Password',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Enter your current and new password',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Current Password Field
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.blue.shade200),
                          ),
                          child: TextField(
                            controller: current_password,
                            obscureText: _obscureCurrentPassword,
                            decoration: InputDecoration(
                              hintText: 'Current Password',
                              border: InputBorder.none,
                              prefixIcon: const Icon(Icons.lock_outline, color: Colors.blue),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscureCurrentPassword ? Icons.visibility_off : Icons.visibility,
                                  color: Colors.blue.shade700,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscureCurrentPassword = !_obscureCurrentPassword;
                                  });
                                },
                              ),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // New Password Field
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.purple.shade200),
                          ),
                          child: TextField(
                            controller: new_password,
                            obscureText: _obscureNewPassword,
                            decoration: InputDecoration(
                              hintText: 'New Password',
                              border: InputBorder.none,
                              prefixIcon: const Icon(Icons.lock_outline, color: Colors.purple),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscureNewPassword ? Icons.visibility_off : Icons.visibility,
                                  color: Colors.purple.shade700,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscureNewPassword = !_obscureNewPassword;
                                  });
                                },
                              ),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Confirm Password Field
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.purple.shade200),
                          ),
                          child: TextField(
                            controller: confirm_password,
                            obscureText: _obscureConfirmPassword,
                            decoration: InputDecoration(
                              hintText: 'Confirm New Password',
                              border: InputBorder.none,
                              prefixIcon: const Icon(Icons.lock_outline, color: Colors.purple),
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
                        const SizedBox(height: 32),

                        // Change Password Button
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
                              onPressed: _isLoading ? null : _changePassword,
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
                                "Change Password",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Security Tips
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.blue.shade100),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.security, size: 18, color: Colors.blue.shade700),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Security Tips',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.blue.shade700,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '• Use a strong password with mix of letters, numbers & symbols\n• Avoid using personal information\n• Make sure your new password is different from the old one',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.blue.shade800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Footer
                  Text(
                    'LegalAdvisor © 2026',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}