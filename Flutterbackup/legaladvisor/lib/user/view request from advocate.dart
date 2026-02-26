// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/user/send%20feedback.dart';
// import 'package:legaladvisor/user/userhome.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// void main(){
//   runApp(viewrequestfromadvocate());
// }
//
// class viewrequestfromadvocate extends StatelessWidget {
//   const viewrequestfromadvocate({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: viewrequestfromadvocatesub(),);
//   }
// }
//
// class viewrequestfromadvocatesub extends StatefulWidget {
//   const viewrequestfromadvocatesub({Key? key}) : super(key: key);
//
//   @override
//   State<viewrequestfromadvocatesub> createState() => _State();
// }
//
// class _State extends State<viewrequestfromadvocatesub> {
//   Future<List<Request>> _getRequests() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? ip = prefs.getString("ip");
//
//     if (ip == null) {
//       print("IP address not set in SharedPreferences");
//       return [];
//     }
//
//     try {
//       var response = await http.post(
//           Uri.parse(ip + "/userview_requestsendadvocate"),
//           body: {"uid": prefs.getString("uid")}
//       );
//       print(ip + "/userview_requestsendadvocate");
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//
//         List<Request> requests = [];
//         for (var request in jsonData["data"]) {
//           Request newRequest = Request(
//             request["id"].toString(),
//             request["type"].toString(),
//             request["date"].toString(),
//             request["status"].toString(),
//             request["case_type"].toString(),
//             request["description"].toString(),
//             request["casedate"].toString(),
//             request["casestatus"].toString(),
//             request["name"].toString(),
//             request["email"].toString(),
//             request["phone"].toString(),
//             request["qualification"].toString(),
//             request["experience"].toString(),
//             request["advocatestatus"].toString(),
//           );
//           requests.add(newRequest);
//         }
//         return requests;
//       } else {
//         print("Server error: ${response.statusCode}");
//         return [];
//       }
//     } catch (e) {
//       print("Error fetching data: $e");
//       return [];
//     }
//   }
//
//   Future<void> _handleRequest(String action, String requestId) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? ip = prefs.getString("ip");
//
//     if (ip == null) {
//       _showActionDialog(
//         "Error",
//         "IP address not configured",
//         Icons.error_outline,
//         Colors.red,
//       );
//       return;
//     }
//
//     try {
//       String endpoint = action == "accept" ? "/user_accept_request" : "/user_reject_request";
//       var response = await http.post(
//           Uri.parse("$ip$endpoint"),
//           body: {"request_id": requestId}
//       );
//
//       if (response.statusCode == 200) {
//         var jsonResponse = json.decode(response.body);
//         if (jsonResponse['status'] == 'ok') {
//           _showActionDialog(
//             action == "accept" ? "Request Accepted" : "Request Rejected",
//             action == "accept"
//                 ? "You have accepted the advocate's request"
//                 : "You have rejected the advocate's request",
//             action == "accept" ? Icons.check_circle : Icons.cancel,
//             action == "accept" ? Colors.green : Colors.red,
//           );
//
//           // Reload requests after action
//           setState(() {});
//         } else {
//           throw Exception(jsonResponse['message'] ?? "Action failed");
//         }
//       } else {
//         throw Exception("Server returned error: ${response.statusCode}");
//       }
//     } catch (e) {
//       _showActionDialog(
//         "Action Failed",
//         "Failed to $action request: ${e.toString()}",
//         Icons.error_outline,
//         Colors.red,
//       );
//     }
//   }
//
//   void _showActionDialog(String title, String message, IconData icon, Color color) {
//     showDialog(
//       context: context,
//       builder: (context) => Dialog(
//         backgroundColor: Colors.white,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.all(24),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 60,
//                 height: 60,
//                 decoration: BoxDecoration(
//                   color: color.withOpacity(0.1),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(icon, color: color, size: 30),
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 title,
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: color,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 message,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: Colors.grey.shade700,
//                 ),
//               ),
//               const SizedBox(height: 20),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                     _getRequests(); // Refresh the list
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: color,
//                     foregroundColor: Colors.white,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     padding: const EdgeInsets.symmetric(vertical: 12),
//                   ),
//                   child: const Text(
//                     "Continue",
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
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
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.brown,
//         title: Text("Requests from Advocates"),
//         leading: IconButton(
//             onPressed: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context)=>userhomesub()));
//             },
//             icon: Icon(Icons.arrow_back)
//         ),
//       ),
//       body: Container(
//         child: FutureBuilder(
//           future: _getRequests(),
//           builder: (BuildContext context, AsyncSnapshot snapshot) {
//             if (snapshot.data == null) {
//               return Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     CircularProgressIndicator(color: Colors.brown),
//                     SizedBox(height: 16),
//                     Text("Loading requests..."),
//                   ],
//                 ),
//               );
//             } else if (snapshot.data.isEmpty) {
//               return Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.request_quote_outlined, size: 64, color: Colors.grey),
//                     SizedBox(height: 16),
//                     Text(
//                       "No Requests Found",
//                       style: TextStyle(fontSize: 18, color: Colors.grey),
//                     ),
//                     SizedBox(height: 8),
//                     Text(
//                       "You don't have any advocate requests yet",
//                       style: TextStyle(color: Colors.grey.shade600),
//                     ),
//                   ],
//                 ),
//               );
//             } else {
//               return ListView.builder(
//                 itemCount: snapshot.data.length,
//                 itemBuilder: (BuildContext context, int index) {
//                   Request request = snapshot.data[index];
//                   bool showActions = request.status.toLowerCase() == 'pending';
//
//                   return Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Card(
//                       elevation: 3,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                         side: BorderSide(color: Colors.grey.shade300),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Status Badge
//                             Container(
//                               padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                               decoration: BoxDecoration(
//                                 color: _getStatusColor(request.status),
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                               child: Text(
//                                 request.status.toUpperCase(),
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//
//                             SizedBox(height: 10),
//                             _buildRow("Request ID:", request.id),
//                             _buildRow("Type:", request.type),
//                             _buildRow("Date:", request.date),
//
//                             SizedBox(height: 10),
//                             Text(
//                               "Case Details:",
//                               style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.brown,
//                               ),
//                             ),
//                             _buildRow("Case Type:", request.casetype),
//                             _buildRow("Description:", request.description),
//                             _buildRow("Case Date:", request.casedate),
//                             _buildRow("Case Status:", request.casestatus),
//
//                             SizedBox(height: 10),
//                             Text(
//                               "Advocate Details:",
//                               style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.brown,
//                               ),
//                             ),
//                             _buildRow("Name:", request.name),
//                             _buildRow("Email:", request.email),
//                             _buildRow("Phone:", request.phone),
//                             _buildRow("Qualification:", request.qualification),
//                             _buildRow("Experience:", request.experience),
//                             // _buildRow("Advocate Status:", request.advocatestatus),
//
//                             SizedBox(height: 16),
//
//                             // Action Buttons
//                             if (showActions) ...[
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: ElevatedButton(
//                                       onPressed: () => _handleRequest("accept", request.id),
//                                       style: ElevatedButton.styleFrom(
//                                         backgroundColor: Colors.green,
//                                         foregroundColor: Colors.white,
//                                       ),
//                                       child: Text("Accept"),
//                                     ),
//                                   ),
//                                   SizedBox(width: 10),
//                                   Expanded(
//                                     child: ElevatedButton(
//                                       onPressed: () => _handleRequest("reject", request.id),
//                                       style: ElevatedButton.styleFrom(
//                                         backgroundColor: Colors.red,
//                                         foregroundColor: Colors.white,
//                                       ),
//                                       child: Text("Reject"),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               SizedBox(height: 10),
//                             ],
//
//                             // Feedback Button (only for accepted requests)
//                             if (request.status.toLowerCase() == 'accepted' || request.status.toLowerCase() == 'approved')
//                               ElevatedButton(
//                                   onPressed: () async {
//                                     SharedPreferences prefs = await SharedPreferences.getInstance();
//                                     prefs.setString("id", request.id);
//                                     Navigator.push(
//                                         context,
//                                         MaterialPageRoute(builder: (context)=> sendfeedback())
//                                     );
//                                   },
//                                   style: ElevatedButton.styleFrom(
//                                     backgroundColor: Colors.orange,
//                                     foregroundColor: Colors.white,
//                                   ),
//                                   child: Text("Send Feedback")
//                               ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               );
//             }
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _buildRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: 120,
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 color: Colors.grey.shade700,
//               ),
//             ),
//           ),
//           SizedBox(width: 5),
//           Expanded(
//             child: Text(
//               value,
//               style: TextStyle(
//                 color: Colors.grey.shade800,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'accepted':
//       case 'approved':
//         return Colors.green;
//       case 'pending':
//         return Colors.orange;
//       case 'rejected':
//       case 'declined':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }
// }
//
// class Request {
//   final String id;
//   final String type;
//   final String date;
//   final String status;
//   final String casetype;
//   final String description;
//   final String casedate;
//   final String casestatus;
//   final String name;
//   final String email;
//   final String phone;
//   final String qualification;
//   final String experience;
//   final String advocatestatus;
//
//   Request(
//       this.id,
//       this.type,
//       this.date,
//       this.status,
//       this.casetype,
//       this.description,
//       this.casedate,
//       this.casestatus,
//       this.name,
//       this.email,
//       this.phone,
//       this.qualification,
//       this.experience,
//       this.advocatestatus,
//       );
// }












import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:legaladvisor/user/send%20feedback.dart';
import 'package:legaladvisor/user/userhome.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(viewrequestfromadvocate());
}

class viewrequestfromadvocate extends StatelessWidget {
  const viewrequestfromadvocate({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: viewrequestfromadvocatesub(),
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF8FAFF),
        fontFamily: 'Inter',
      ),
    );
  }
}

class viewrequestfromadvocatesub extends StatefulWidget {
  const viewrequestfromadvocatesub({Key? key}) : super(key: key);

  @override
  State<viewrequestfromadvocatesub> createState() => _State();
}

class _State extends State<viewrequestfromadvocatesub> {
  Future<List<Request>> _getRequests() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");

    if (ip == null) {
      print("IP address not set in SharedPreferences");
      return [];
    }

    try {
      var response = await http.post(
          Uri.parse(ip + "/userview_requestsendadvocate"),
          body: {"uid": prefs.getString("uid")}
      );
      print(ip + "/userview_requestsendadvocate");

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);

        List<Request> requests = [];
        for (var request in jsonData["data"]) {
          Request newRequest = Request(
            request["id"].toString(),
            request["type"].toString(),
            request["date"].toString(),
            request["status"].toString(),
            request["case_type"].toString(),
            request["description"].toString(),
            request["casedate"].toString(),
            request["casestatus"].toString(),
            request["name"].toString(),
            request["email"].toString(),
            request["phone"].toString(),
            request["qualification"].toString(),
            request["experience"].toString(),
            request["advocatestatus"].toString(),
          );
          requests.add(newRequest);
        }
        return requests;
      } else {
        print("Server error: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      print("Error fetching data: $e");
      return [];
    }
  }

  Future<void> _handleRequest(String action, String requestId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");

    if (ip == null) {
      _showActionDialog(
        "Error",
        "IP address not configured",
        Icons.error_outline,
        Colors.red,
      );
      return;
    }

    try {
      String endpoint = action == "accept" ? "/user_accept_request" : "/user_reject_request";
      var response = await http.post(
          Uri.parse("$ip$endpoint"),
          body: {"request_id": requestId}
      );

      if (response.statusCode == 200) {
        var jsonResponse = json.decode(response.body);
        if (jsonResponse['status'] == 'ok') {
          _showActionDialog(
            action == "accept" ? "Request Accepted" : "Request Rejected",
            action == "accept"
                ? "You have accepted the advocate's request"
                : "You have rejected the advocate's request",
            action == "accept" ? Icons.check_circle : Icons.cancel,
            action == "accept" ? Colors.green : Colors.red,
          );

          // Reload requests after action
          setState(() {});
        } else {
          throw Exception(jsonResponse['message'] ?? "Action failed");
        }
      } else {
        throw Exception("Server returned error: ${response.statusCode}");
      }
    } catch (e) {
      _showActionDialog(
        "Action Failed",
        "Failed to $action request: ${e.toString()}",
        Icons.error_outline,
        Colors.red,
      );
    }
  }

  void _showActionDialog(String title, String message, IconData icon, Color color) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        elevation: 8,
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.withOpacity(0.9),
                      color.withOpacity(0.7),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 34),
              ),
              const SizedBox(height: 20),
              Text(
                title,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: color,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey.shade700,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _getRequests();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    elevation: 3,
                  ),
                  child: const Text(
                    "Continue",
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
      appBar: AppBar(
        title: const Text(
          "Advocate Requests",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.white,
            letterSpacing: 0.8,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF6A11CB),
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => userhomesub()),
            );
          },
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
        ),
        elevation: 10,
        shadowColor: Colors.purple.withOpacity(0.4),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF8FAFF),
              Color(0xFFF0F4FF),
              Color(0xFFF5F0FF),
            ],
          ),
        ),
        child: FutureBuilder(
          future: _getRequests(),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 70,
                      height: 70,
                      child: CircularProgressIndicator(
                        strokeWidth: 5,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          const Color(0xFF6A11CB),
                        ),
                        backgroundColor: Colors.purple.shade100,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Loading Requests...",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF6A11CB).withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.red.shade400,
                            Colors.pink.shade400,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.error_outline_rounded,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Loading Error",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple.shade700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Please try again later",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              );
            } else if (snapshot.data == null || snapshot.data.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.assignment_ind_outlined,
                      size: 90,
                      color: Colors.blue.shade300,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "No Advocate Requests",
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
                        "You don't have any advocate requests at the moment",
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
            } else {
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: snapshot.data.length,
                itemBuilder: (BuildContext context, int index) {
                  Request request = snapshot.data[index];
                  bool showActions = request.status.toLowerCase() == 'pending';
                  bool isAccepted = request.status.toLowerCase() == 'accepted' ||
                      request.status.toLowerCase() == 'approved';

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: Container(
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
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.1),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                          BoxShadow(
                            color: Colors.purple.withOpacity(0.05),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(22),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header with Status Badge
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    "Request #${request.id}",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF6A11CB),
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(
                                    gradient: _getStatusGradient(request.status),
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: _getStatusColor(request.status).withOpacity(0.3),
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    request.status.toUpperCase(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            // Request Details Section
                            _buildSectionHeader("Request Details", Icons.request_page_rounded),
                            const SizedBox(height: 12),
                            _buildDetailRow("Type:", request.type, Icons.category_rounded),
                            _buildDetailRow("Date:", request.date, Icons.calendar_today_rounded),

                            const SizedBox(height: 20),

                            // Case Details Section
                            _buildSectionHeader("Case Details", Icons.gavel_rounded),
                            const SizedBox(height: 12),
                            _buildDetailRow("Case Type:", request.casetype, Icons.type_specimen_rounded),
                            _buildDetailRow("Description:", request.description, Icons.description_rounded),
                            _buildDetailRow("Case Date:", request.casedate, Icons.date_range_rounded),
                            _buildDetailRow("Status:", request.casestatus, Icons.signal_wifi_statusbar_4_bar_rounded),

                            const SizedBox(height: 20),

                            // Advocate Details Section
                            _buildSectionHeader("Advocate Details", Icons.person_outline_rounded),
                            const SizedBox(height: 12),
                            _buildDetailRow("Name:", request.name, Icons.person_rounded),
                            _buildDetailRow("Email:", request.email, Icons.email_rounded),
                            _buildDetailRow("Phone:", request.phone, Icons.phone_rounded),
                            _buildDetailRow("Qualification:", request.qualification, Icons.school_rounded),
                            _buildDetailRow("Experience:", request.experience, Icons.work_history_rounded),

                            const SizedBox(height: 24),

                            // Action Buttons
                            if (showActions) ...[
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () => _handleRequest("accept", request.id),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF00C851),
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(vertical: 14),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        elevation: 3,
                                      ),
                                      child: const Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.check_circle_outline_rounded, size: 20),
                                          SizedBox(width: 8),
                                          Text(
                                            "Accept",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 15,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () => _handleRequest("reject", request.id),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFFff4444),
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(vertical: 14),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        elevation: 3,
                                      ),
                                      child: const Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.cancel_outlined, size: 20),
                                          SizedBox(width: 8),
                                          Text(
                                            "Reject",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 15,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                            ],

                            // Feedback Button (only for accepted requests)
                            if (isAccepted) ...[
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    SharedPreferences prefs = await SharedPreferences.getInstance();
                                    prefs.setString("id", request.id);
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => sendfeedback()),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF6A11CB),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 3,
                                  ),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.feedback_rounded, size: 20),
                                      SizedBox(width: 8),
                                      Text(
                                        "Send Feedback",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFF6A11CB),
          size: 22,
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF6A11CB),
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: Colors.pink.shade400,
            size: 18,
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.blue.shade800,
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: Colors.grey.shade800,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade700,
              ),
            ),
          ),
          SizedBox(width: 5),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: Colors.grey.shade800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
      case 'approved':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'rejected':
      case 'declined':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Gradient _getStatusGradient(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
      case 'approved':
        return LinearGradient(
          colors: [Colors.green.shade500, Colors.green.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'pending':
        return LinearGradient(
          colors: [Colors.orange.shade500, Colors.orange.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'rejected':
      case 'declined':
        return LinearGradient(
          colors: [Colors.red.shade500, Colors.red.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      default:
        return LinearGradient(
          colors: [Colors.grey.shade500, Colors.grey.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }
}

class Request {
  final String id;
  final String type;
  final String date;
  final String status;
  final String casetype;
  final String description;
  final String casedate;
  final String casestatus;
  final String name;
  final String email;
  final String phone;
  final String qualification;
  final String experience;
  final String advocatestatus;

  Request(
      this.id,
      this.type,
      this.date,
      this.status,
      this.casetype,
      this.description,
      this.casedate,
      this.casestatus,
      this.name,
      this.email,
      this.phone,
      this.qualification,
      this.experience,
      this.advocatestatus,
      );
}