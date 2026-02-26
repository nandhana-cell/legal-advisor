// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:legaladvisor/user/userhome.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'chat.dart';
//
// void main() {
//   runApp(ChoosenAdvocateApp());
// }
//
// class ChoosenAdvocateApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Chosen Advocate',
//       theme: ThemeData(
//         primaryColor: Colors.brown,
//       ),
//       home: ChoosenAdvocatePage(),
//     );
//   }
// }
//
// class ChoosenAdvocatePage extends StatefulWidget {
//   @override
//   _ChoosenAdvocatePageState createState() => _ChoosenAdvocatePageState();
// }
//
// class _ChoosenAdvocatePageState extends State<ChoosenAdvocatePage> {
//   List<ChosenAdvocate> _advocates = [];
//   bool _isLoading = true;
//   bool _hasError = false;
//   String _errorMessage = '';
//
//   @override
//   void initState() {
//     super.initState();
//     _loadChosenAdvocates();
//   }
//
//   Future<void> _loadChosenAdvocates() async {
//     setState(() {
//       _isLoading = true;
//       _hasError = false;
//     });
//
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? ip = prefs.getString("ip");
//     String? cid = prefs.getString("cid");
//
//     if (ip == null || cid == null) {
//       setState(() {
//         _isLoading = false;
//         _hasError = true;
//         _errorMessage = "IP address or Case ID not set";
//       });
//       return;
//     }
//
//     try {
//       var response = await http.post(
//         Uri.parse("$ip/choosenadvocate"),
//         body: {'cid': cid},
//       );
//
//       print("API URL: $ip/choosenadvocate");
//       print("Case ID: $cid");
//       print("Response status: ${response.statusCode}");
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         print("Response data: $jsonData");
//
//         if (jsonData['status'] == 'ok' && jsonData['data'] is List) {
//           List<ChosenAdvocate> advocates = [];
//           for (var advocateData in jsonData['data']) {
//             ChosenAdvocate advocate = ChosenAdvocate(
//               id: advocateData['id']?.toString() ?? '',
//               rid: advocateData['rid']?.toString() ?? '',
//               caseId: advocateData['cid']?.toString() ?? '',
//               name: advocateData['name']?.toString() ?? 'Unknown Advocate',
//               email: advocateData['email']?.toString() ?? 'No email',
//               phone: advocateData['phone']?.toString() ?? 'No phone',
//               qualification: advocateData['qualification']?.toString() ?? 'Not specified',
//               experience: advocateData['experience']?.toString() ?? 'Not specified',
//               advocateStatus: advocateData['advocatestatus']?.toString() ?? 'Unknown',
//             );
//             advocates.add(advocate);
//           }
//           setState(() {
//             _advocates = advocates;
//             _isLoading = false;
//           });
//         } else {
//           throw Exception("Invalid data format from server");
//         }
//       } else {
//         throw Exception("Server error: ${response.statusCode}");
//       }
//     } catch (e) {
//       print("Error loading chosen advocates: $e");
//       setState(() {
//         _isLoading = false;
//         _hasError = true;
//         _errorMessage = e.toString();
//       });
//     }
//   }
//
//
//
//   void _sendFeedback(ChosenAdvocate advocate) {
//     // Navigate to feedback screen
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => FeedbackScreen(advocate: advocate),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.brown,
//         title: Text("Your Advocate"),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () =>           Navigator.push(context,MaterialPageRoute(builder: (context)=>userhome())),
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.refresh),
//             onPressed: _loadChosenAdvocates,
//           ),
//         ],
//       ),
//       body: _buildBody(),
//     );
//   }
//
//   Widget _buildBody() {
//     if (_isLoading) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CircularProgressIndicator(color: Colors.brown),
//             SizedBox(height: 16),
//             Text(
//               "Loading your advocate...",
//               style: TextStyle(fontSize: 16),
//             ),
//           ],
//         ),
//       );
//     }
//
//     if (_hasError) {
//       return Center(
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Icons.error_outline, size: 64, color: Colors.red),
//               SizedBox(height: 16),
//               Text(
//                 "Error Loading Advocate",
//                 style: TextStyle(
//                   fontSize: 18,
//                   color: Colors.red,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 _errorMessage,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(color: Colors.grey.shade600),
//               ),
//               SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: _loadChosenAdvocates,
//                 child: Text("Try Again"),
//               ),
//             ],
//           ),
//         ),
//       );
//     }
//
//     if (_advocates.isEmpty) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.person_off, size: 64, color: Colors.grey),
//             SizedBox(height: 16),
//             Text(
//               "No Advocate Assigned",
//               style: TextStyle(fontSize: 18, color: Colors.grey),
//             ),
//             SizedBox(height: 8),
//             Text(
//               "Your case doesn't have an accepted advocate yet",
//               textAlign: TextAlign.center,
//               style: TextStyle(color: Colors.grey.shade600),
//             ),
//           ],
//         ),
//       );
//     }
//
//     return ListView.builder(
//       itemCount: _advocates.length,
//       itemBuilder: (context, index) {
//         return _buildAdvocateCard(_advocates[index]);
//       },
//     );
//   }
//
//   Widget _buildAdvocateCard(ChosenAdvocate advocate) {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Card(
//         elevation: 4,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header with status
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     advocate.name,
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.brown,
//                     ),
//                   ),
//                   Container(
//                     padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                     decoration: BoxDecoration(
//                       color: _getStatusColor(advocate.advocateStatus),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Text(
//                       advocate.advocateStatus.toUpperCase(),
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 12,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 16),
//
//               // Advocate Details
//               _buildDetailRow(Icons.email, "Email", advocate.email),
//               _buildDetailRow(Icons.phone, "Phone", advocate.phone),
//               _buildDetailRow(Icons.school, "Qualification", advocate.qualification),
//               _buildDetailRow(Icons.work, "Experience", advocate.experience),
//
//               SizedBox(height: 20),
//
//               // Action Buttons
//               Row(
//                 children: [
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       onPressed: () async {
//                         SharedPreferences sh = await SharedPreferences.getInstance();
//                         sh.setString("adv_id", advocate.id);
//                         Navigator.push(context, MaterialPageRoute(builder: (context)=>MyChatApp()));
//                       },
//                       icon: Icon(Icons.chat, size: 20),
//                       label: Text("Chat"),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.green,
//                         foregroundColor: Colors.white,
//                         padding: EdgeInsets.symmetric(vertical: 12),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 12),
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       onPressed: () => _sendFeedback(advocate),
//                       icon: Icon(Icons.feedback, size: 20),
//                       label: Text("Feedback"),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.orange,
//                         foregroundColor: Colors.white,
//                         padding: EdgeInsets.symmetric(vertical: 12),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDetailRow(IconData icon, String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, size: 20, color: Colors.brown),
//           SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   label,
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     color: Colors.grey.shade700,
//                   ),
//                 ),
//                 SizedBox(height: 2),
//                 Text(
//                   value,
//                   style: TextStyle(
//                     color: Colors.grey.shade800,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case "active":
//         return Colors.green;
//       case "busy":
//         return Colors.orange;
//       case "away":
//         return Colors.yellow.shade700;
//       case "offline":
//         return Colors.grey;
//       default:
//         return Colors.blue;
//     }
//   }
// }
//
// // Chat Screen
//
//
// // Feedback Screen
// class FeedbackScreen extends StatefulWidget {
//   final ChosenAdvocate advocate;
//
//   const FeedbackScreen({Key? key, required this.advocate}) : super(key: key);
//
//   @override
//   _FeedbackScreenState createState() => _FeedbackScreenState();
// }
//
// class _FeedbackScreenState extends State<FeedbackScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _feedbackController = TextEditingController();
//   double _rating = 0.0;
//
//   @override
//   void dispose() {
//     _feedbackController.dispose();
//     super.dispose();
//   }
//
//   void _submitFeedback() async {
//     if (_formKey.currentState!.validate()) {
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       String? ip = prefs.getString("ip");
//
//       try {
//         var response = await http.post(
//           Uri.parse("$ip/submit_feedback"),
//           body: {
//             'id': widget.advocate.rid,
//             'rating': _rating.toString(),
//             'feedback': _feedbackController.text,
//           },
//         );
//
//         if (response.statusCode == 200) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text("Feedback submitted successfully"),
//               backgroundColor: Colors.green,
//             ),
//           );
//           Navigator.pop(context);
//         }
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text("Error submitting feedback"),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.brown,
//         title: Text("Feedback for ${widget.advocate.name}"),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "Rate your experience",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 8),
//               Row(
//                 children: [
//                   for (int i = 1; i <= 5; i++)
//                     IconButton(
//                       icon: Icon(
//                         i <= _rating ? Icons.star : Icons.star_border,
//                         color: Colors.amber,
//                         size: 30,
//                       ),
//                       onPressed: () {
//                         setState(() {
//                           _rating = i.toDouble();
//                         });
//                       },
//                     ),
//                 ],
//               ),
//               SizedBox(height: 20),
//               Text(
//                 "Your Feedback",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 8),
//               TextFormField(
//                 controller: _feedbackController,
//                 maxLines: 5,
//                 decoration: InputDecoration(
//                   hintText: "Write your feedback here...",
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return 'Please enter your feedback';
//                   }
//                   return null;
//                 },
//               ),
//               SizedBox(height: 20),
//               Center(
//                 child: ElevatedButton(
//                   onPressed: _submitFeedback,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.brown,
//                     foregroundColor: Colors.white,
//                     padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
//                   ),
//                   child: Text("Submit Feedback"),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class ChosenAdvocate {
//   final String id;
//   final String rid;
//   final String caseId;
//   final String name;
//   final String email;
//   final String phone;
//   final String qualification;
//   final String experience;
//   final String advocateStatus;
//
//   ChosenAdvocate({
//     required this.id,
//     required this.rid,
//     required this.caseId,
//     required this.name,
//     required this.email,
//     required this.phone,
//     required this.qualification,
//     required this.experience,
//     required this.advocateStatus,
//   });
// }











import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:legaladvisor/user/userhome.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'chat.dart';

void main() {
  runApp(ChoosenAdvocateApp());
}

class ChoosenAdvocateApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Advocate',
      theme: ThemeData(
        primaryColor: const Color(0xFF6A11CB),
        scaffoldBackgroundColor: const Color(0xFFF8FAFF),
        fontFamily: 'Inter',
      ),
      home: ChoosenAdvocatePage(),
    );
  }
}

class ChoosenAdvocatePage extends StatefulWidget {
  @override
  _ChoosenAdvocatePageState createState() => _ChoosenAdvocatePageState();
}

class _ChoosenAdvocatePageState extends State<ChoosenAdvocatePage> {
  List<ChosenAdvocate> _advocates = [];
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadChosenAdvocates();
  }

  Future<void> _loadChosenAdvocates() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");
    String? cid = prefs.getString("cid");

    if (ip == null || cid == null) {
      setState(() {
        _isLoading = false;
        _hasError = true;
        _errorMessage = "IP address or Case ID not set";
      });
      return;
    }

    try {
      var response = await http.post(
        Uri.parse("$ip/choosenadvocate"),
        body: {'cid': cid},
      );

      print("API URL: $ip/choosenadvocate");
      print("Case ID: $cid");
      print("Response status: ${response.statusCode}");

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        print("Response data: $jsonData");

        if (jsonData['status'] == 'ok' && jsonData['data'] is List) {
          List<ChosenAdvocate> advocates = [];
          for (var advocateData in jsonData['data']) {
            ChosenAdvocate advocate = ChosenAdvocate(
              id: advocateData['id']?.toString() ?? '',
              rid: advocateData['rid']?.toString() ?? '',
              caseId: advocateData['cid']?.toString() ?? '',
              name: advocateData['name']?.toString() ?? 'Unknown Advocate',
              email: advocateData['email']?.toString() ?? 'No email',
              phone: advocateData['phone']?.toString() ?? 'No phone',
              qualification: advocateData['qualification']?.toString() ?? 'Not specified',
              experience: advocateData['experience']?.toString() ?? 'Not specified',
              advocateStatus: advocateData['advocatestatus']?.toString() ?? 'Unknown',
            );
            advocates.add(advocate);
          }
          setState(() {
            _advocates = advocates;
            _isLoading = false;
          });
        } else {
          throw Exception("Invalid data format from server");
        }
      } else {
        throw Exception("Server error: ${response.statusCode}");
      }
    } catch (e) {
      print("Error loading chosen advocates: $e");
      setState(() {
        _isLoading = false;
        _hasError = true;
        _errorMessage = e.toString();
      });
    }
  }

  void _sendFeedback(ChosenAdvocate advocate) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FeedbackScreen(advocate: advocate),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6A11CB),
        title: const Text(
          "My Legal Advocate",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1.5,
            ),
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome())),
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 1.5,
              ),
            ),
            child: IconButton(
              icon: const Icon(Icons.refresh_rounded, color: Colors.white, size: 22),
              onPressed: _loadChosenAdvocates,
            ),
          ),
        ],
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        elevation: 8,
        shadowColor: Colors.purple.withOpacity(0.3),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF8FAFF),
              Color(0xFFE8F4FD),
              Color(0xFFF3E5F5),
            ],
          ),
        ),
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 70,
              height: 70,
              child: CircularProgressIndicator(
                strokeWidth: 5,
                valueColor: AlwaysStoppedAnimation<Color>(const Color(0xFF6A11CB)),
                backgroundColor: Colors.purple.shade100,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Loading Your Advocate",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF6A11CB).withOpacity(0.9),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Please wait while we fetch your advocate details",
              style: TextStyle(
                fontSize: 14,
                color: Colors.blue.shade600,
              ),
            ),
          ],
        ),
      );
    }

    if (_hasError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      Colors.red.shade100,
                      Colors.red.shade300,
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.error_outline_rounded,
                  size: 50,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Error Loading Advocate",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.red.shade800,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  _errorMessage,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey.shade700,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: _loadChosenAdvocates,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade600,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Try Again",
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
      );
    }

    if (_advocates.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.person_search_rounded,
              size: 90,
              color: Colors.blue.shade300,
            ),
            const SizedBox(height: 20),
            Text(
              "No Advocate Assigned",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.purple.shade700,
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "Your case doesn't have an accepted advocate yet. Please wait for advocate approval.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade600,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _advocates.length,
      itemBuilder: (context, index) {
        return _buildAdvocateCard(_advocates[index]);
      },
    );
  }

  Widget _buildAdvocateCard(ChosenAdvocate advocate) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            Colors.blue.shade50,
            Colors.purple.shade50,
          ],
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: Colors.purple.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with avatar and status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF6A11CB),
                            Colors.pink.shade400,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                        border: Border.all(
                          color: Colors.white,
                          width: 3,
                        ),
                      ),
                      child: const Icon(
                        Icons.gavel_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          advocate.name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade900,
                            letterSpacing: 0.3,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Your Legal Representative",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: _getStatusGradient(advocate.advocateStatus),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: _getStatusColor(advocate.advocateStatus).withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    advocate.advocateStatus.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Advocate Details Container
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.grey.shade200,
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildEnhancedDetailRow(Icons.email_rounded, "Email", advocate.email),
                  const Divider(height: 20, color: Colors.grey),
                  _buildEnhancedDetailRow(Icons.phone_android_rounded, "Phone", advocate.phone),
                  const Divider(height: 20, color: Colors.grey),
                  _buildEnhancedDetailRow(Icons.school_rounded, "Qualification", advocate.qualification),
                  const Divider(height: 20, color: Colors.grey),
                  _buildEnhancedDetailRow(Icons.work_history_rounded, "Experience", advocate.experience),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // Action Buttons
            Column(
              children: [
                // Chat Button
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        SharedPreferences sh = await SharedPreferences.getInstance();
                        sh.setString("adv_id", advocate.id);
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> MyChatApp()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade600,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.chat_rounded, size: 22),
                          const SizedBox(width: 12),
                          const Text(
                            "START CHAT",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Feedback Button
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _sendFeedback(advocate),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange.shade600,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.feedback_rounded, size: 22),
                          const SizedBox(width: 12),
                          const Text(
                            "SEND FEEDBACK",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEnhancedDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.blue.shade100,
                  Colors.blue.shade200,
                ],
              ),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.15),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Icon(
              icon,
              size: 20,
              color: Colors.blue.shade800,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey.shade900,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "active":
        return Colors.green;
      case "busy":
        return Colors.orange;
      case "away":
        return Colors.yellow.shade700;
      case "offline":
        return Colors.grey;
      default:
        return Colors.blue;
    }
  }

  Gradient _getStatusGradient(String status) {
    switch (status.toLowerCase()) {
      case "active":
        return LinearGradient(
          colors: [Colors.green.shade500, Colors.green.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case "busy":
        return LinearGradient(
          colors: [Colors.orange.shade500, Colors.orange.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case "away":
        return LinearGradient(
          colors: [Colors.yellow.shade600, Colors.yellow.shade500],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case "offline":
        return LinearGradient(
          colors: [Colors.grey.shade500, Colors.grey.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      default:
        return LinearGradient(
          colors: [Colors.blue.shade500, Colors.blue.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }
}

// Feedback Screen
class FeedbackScreen extends StatefulWidget {
  final ChosenAdvocate advocate;

  const FeedbackScreen({Key? key, required this.advocate}) : super(key: key);

  @override
  _FeedbackScreenState createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final _formKey = GlobalKey<FormState>();
  final _feedbackController = TextEditingController();
  double _rating = 0.0;

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _submitFeedback() async {
    if (_formKey.currentState!.validate()) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? ip = prefs.getString("ip");

      try {
        var response = await http.post(
          Uri.parse("$ip/submit_feedback"),
          body: {
            'id': widget.advocate.rid,
            'rating': _rating.toString(),
            'feedback': _feedbackController.text,
          },
        );

        if (response.statusCode == 200) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.white, size: 20),
                  SizedBox(width: 10),
                  Text("Feedback submitted successfully"),
                ],
              ),
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
          Navigator.pop(context);
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.error_outline, color: Colors.white, size: 20),
                SizedBox(width: 10),
                Text("Error submitting feedback"),
              ],
            ),
            backgroundColor: Colors.red,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6A11CB),
        title: Text(
          "Feedback for ${widget.advocate.name}",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1.5,
            ),
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        elevation: 8,
        shadowColor: Colors.purple.withOpacity(0.3),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF8FAFF),
              Color(0xFFE8F4FD),
              Color(0xFFF3E5F5),
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
              border: Border.all(
                color: Colors.blue.shade100,
                width: 1.5,
              ),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Advocate Info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: Colors.blue.shade100,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFF6A11CB),
                                Colors.pink.shade400,
                              ],
                            ),
                          ),
                          child: const Icon(
                            Icons.gavel_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.advocate.name,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue.shade900,
                                ),
                              ),
                              Text(
                                widget.advocate.qualification,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Rating Section
                  Text(
                    "Rate Your Experience",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade900,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "How would you rate your experience with ${widget.advocate.name}?",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey.shade700,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.amber.shade50,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.amber.shade200,
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              for (int i = 1; i <= 5; i++)
                                IconButton(
                                  icon: Icon(
                                    i <= _rating ? Icons.star_rounded : Icons.star_border_rounded,
                                    color: Colors.amber,
                                    size: 36,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _rating = i.toDouble();
                                    });
                                  },
                                ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _rating == 0 ? "Tap to rate" : "${_rating.toInt()} Star${_rating > 1 ? 's' : ''}",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.amber.shade800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Feedback Section
                  Text(
                    "Your Feedback",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade900,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Share your thoughts about the advocate's service",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey.shade700,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _feedbackController,
                    maxLines: 6,
                    decoration: InputDecoration(
                      hintText: "Write your detailed feedback here...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.blue.shade400, width: 2),
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      contentPadding: const EdgeInsets.all(20),
                    ),
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey.shade900,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your feedback';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 30),

                  // Submit Button
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF6A11CB).withOpacity(0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _submitFeedback,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6A11CB),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 0,
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.send_rounded, size: 22),
                            SizedBox(width: 12),
                            Text(
                              "SUBMIT FEEDBACK",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ChosenAdvocate {
  final String id;
  final String rid;
  final String caseId;
  final String name;
  final String email;
  final String phone;
  final String qualification;
  final String experience;
  final String advocateStatus;

  ChosenAdvocate({
    required this.id,
    required this.rid,
    required this.caseId,
    required this.name,
    required this.email,
    required this.phone,
    required this.qualification,
    required this.experience,
    required this.advocateStatus,
  });
}