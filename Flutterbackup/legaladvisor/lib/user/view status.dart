// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/user/send%20feedback.dart';
// import 'package:legaladvisor/user/userhome.dart';
// import 'package:legaladvisor/user/view%20advocate.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// void main() {
//   runApp(viewrequestfromadvocate());
// }
//
// class viewrequestfromadvocate extends StatelessWidget {
//   const viewrequestfromadvocate({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: viewrequestfromadvocatesub());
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
// class _State extends State<viewrequestfromadvocatesub> with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//   List<Joke> _allRequests = [];
//   List<Joke> _approvedRequests = [];
//   List<Joke> _rejectedRequests = [];
//   List<Joke> _pendingRequests = [];
//   bool _isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 3, vsync: this);
//     _loadRequests();
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   Future<void> _loadRequests() async {
//     setState(() {
//       _isLoading = true;
//     });
//
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? ip = prefs.getString("ip");
//     String? cid = prefs.getString("cid"); // Assuming you have user ID stored
//
//     if (ip == null || cid == null) {
//       print("IP address or user ID not set in SharedPreferences");
//       setState(() {
//         _isLoading = false;
//       });
//       return;
//     }
//
//     try {
//       var response = await http.post(
//         Uri.parse(ip + "/view_requeststatus_user"),
//         body: {'cid': cid}, // Send user ID in the request
//       );
//
//       print(ip + "/view_requeststatus_user");
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//
//         List<Joke> allRequests = [];
//         for (var joke in jsonData["data"]) {
//           Joke newJoke = Joke(
//             joke["id"].toString(),
//             joke["type"].toString(),
//             joke["date"].toString(),
//             joke["status"].toString(),
//             joke["case_type"].toString(), // Fixed field name
//             joke["description"].toString(),
//             joke["casedate"].toString(),
//             joke["casestatus"].toString(),
//             joke["name"].toString(),
//             joke["email"].toString(),
//             joke["phone"].toString(),
//             joke["qualification"].toString(),
//             joke["experience"].toString(),
//             joke["advocatestatus"].toString(),
//           );
//           allRequests.add(newJoke);
//         }
//
//         // Sort requests by status
//         _sortRequests(allRequests);
//
//         setState(() {
//           _allRequests = allRequests;
//           _isLoading = false;
//         });
//       } else {
//         print("Server error: ${response.statusCode}");
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     } catch (e) {
//       print("Error fetching data: $e");
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }
//
//   void _sortRequests(List<Joke> requests) {
//     _approvedRequests = requests.where((request) => request.status.toLowerCase() == "accepted").toList();
//     _rejectedRequests = requests.where((request) => request.status.toLowerCase() == "rejected").toList();
//     _pendingRequests = requests.where((request) => request.status.toLowerCase() == "pending").toList();
//   }
//
//   Widget _buildRequestCard(Joke request) {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Card(
//         elevation: 3,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(10),
//           side: BorderSide(color: Colors.grey.shade300),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Status badge
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                 decoration: BoxDecoration(
//                   color: _getStatusColor(request.status),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Text(
//                   request.status.toUpperCase(),
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 12,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 15),
//               _buildRow("Request ID:", request.id),
//               _buildRow("Type:", request.type),
//               _buildRow("Request Date:", request.date),
//               _buildRow("Case Type:", request.casetype),
//               _buildRow("Description:", request.description),
//               _buildRow("Case Date:", request.casedate),
//               _buildRow("Case Status:", request.casestatus),
//
//               SizedBox(height: 15),
//               Text(
//                 "Advocate Details:",
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16,
//                   color: Colors.brown,
//                 ),
//               ),
//               SizedBox(height: 10),
//               _buildRow("Name:", request.name),
//               _buildRow("Email:", request.email),
//               _buildRow("Phone:", request.phone),
//               _buildRow("Qualification:", request.qualification),
//               _buildRow("Experience:", request.experience),
//               _buildRow("Advocate Status:", request.advocatestatus),
//
//               if (request.status.toLowerCase() == "approved")
//                 ElevatedButton(
//                   onPressed: () async {
//                     SharedPreferences prefs = await SharedPreferences.getInstance();
//                     prefs.setString("id", request.id);
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => sendfeedback()),
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.brown,
//                     foregroundColor: Colors.white,
//                   ),
//                   child: Text("Send Feedback"),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case "accepted":
//         return Colors.green;
//       case "rejected":
//         return Colors.red;
//       case "pending":
//         return Colors.orange;
//       default:
//         return Colors.grey;
//     }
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
//               value.isNotEmpty ? value : "N/A",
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
//   Widget _buildTabContent(List<Joke> requests) {
//     if (_isLoading) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CircularProgressIndicator(color: Colors.brown),
//             SizedBox(height: 16),
//             Text("Loading requests..."),
//           ],
//         ),
//       );
//     }
//
//     if (requests.isEmpty) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.inbox_outlined, size: 64, color: Colors.grey.shade400),
//             SizedBox(height: 16),
//             Text(
//               "No requests found",
//               style: TextStyle(
//                 fontSize: 18,
//                 color: Colors.grey.shade600,
//               ),
//             ),
//           ],
//         ),
//       );
//     }
//
//     return RefreshIndicator(
//       onRefresh: _loadRequests,
//       color: Colors.brown,
//       child: ListView.builder(
//         itemCount: requests.length,
//         itemBuilder: (BuildContext context, int index) {
//           return _buildRequestCard(requests[index]);
//         },
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.brown,
//         title: Text("Request Status"),
//         leading: IconButton(
//           onPressed: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) => userhomesub()));
//           },
//           icon: Icon(Icons.arrow_back),
//         ),
//         bottom: TabBar(
//           controller: _tabController,
//           indicatorColor: Colors.white,
//           labelStyle: TextStyle(fontWeight: FontWeight.bold),
//           tabs: [
//             Tab(
//               text: "Approved (${_approvedRequests.length})",
//             ),
//             Tab(
//               text: "Rejected (${_rejectedRequests.length})",
//             ),
//             Tab(
//               text: "Pending (${_pendingRequests.length})",
//             ),
//           ],
//         ),
//       ),
//
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//           _buildTabContent(_approvedRequests),
//           _buildTabContent(_rejectedRequests),
//           _buildTabContent(_pendingRequests),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: (){
//             Navigator.push(context,MaterialPageRoute(builder: (context)=>view_advocate()));
//
//         },
//         backgroundColor: Colors.brown,
//         child: Icon(Icons.send, color: Colors.white),
//       ),
//     );
//   }
// }
//
// class Joke {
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
//   Joke(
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
import 'package:legaladvisor/user/view%20advocate.dart';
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
        primarySwatch: Colors.purple,
        scaffoldBackgroundColor: const Color(0xFFF8F7FF),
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

class _State extends State<viewrequestfromadvocatesub> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Joke> _allRequests = [];
  List<Joke> _approvedRequests = [];
  List<Joke> _rejectedRequests = [];
  List<Joke> _pendingRequests = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadRequests();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadRequests() async {
    setState(() {
      _isLoading = true;
    });

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");
    String? cid = prefs.getString("cid");

    if (ip == null || cid == null) {
      print("IP address or user ID not set in SharedPreferences");
      setState(() {
        _isLoading = false;
      });
      return;
    }

    try {
      var response = await http.post(
        Uri.parse(ip + "/view_requeststatus_user"),
        body: {'cid': cid},
      );

      print(ip + "/view_requeststatus_user");

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);

        List<Joke> allRequests = [];
        for (var joke in jsonData["data"]) {
          Joke newJoke = Joke(
            joke["id"].toString(),
            joke["type"].toString(),
            joke["date"].toString(),
            joke["status"].toString(),
            joke["case_type"].toString(),
            joke["description"].toString(),
            joke["casedate"].toString(),
            joke["casestatus"].toString(),
            joke["name"].toString(),
            joke["email"].toString(),
            joke["phone"].toString(),
            joke["qualification"].toString(),
            joke["experience"].toString(),
            joke["advocatestatus"].toString(),
          );
          allRequests.add(newJoke);
        }

        _sortRequests(allRequests);

        setState(() {
          _allRequests = allRequests;
          _isLoading = false;
        });
      } else {
        print("Server error: ${response.statusCode}");
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      print("Error fetching data: $e");
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _sortRequests(List<Joke> requests) {
    _approvedRequests = requests.where((request) => request.status.toLowerCase() == "accepted").toList();
    _rejectedRequests = requests.where((request) => request.status.toLowerCase() == "rejected").toList();
    _pendingRequests = requests.where((request) => request.status.toLowerCase() == "pending").toList();
  }

  Widget _buildRequestCard(Joke request) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, left: 8, right: 8),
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
              // Header with Status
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
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
              _buildDetailRow("Case Status:", request.casestatus, Icons.signal_wifi_statusbar_4_bar_rounded),

              const SizedBox(height: 20),

              // Advocate Details Section
              _buildSectionHeader("Advocate Details", Icons.person_outline_rounded),
              const SizedBox(height: 12),
              _buildDetailRow("Name:", request.name, Icons.person_rounded),
              _buildDetailRow("Email:", request.email, Icons.email_rounded),
              _buildDetailRow("Phone:", request.phone, Icons.phone_rounded),
              _buildDetailRow("Qualification:", request.qualification, Icons.school_rounded),
              _buildDetailRow("Experience:", request.experience, Icons.work_history_rounded),
              _buildDetailRow("Advocate Status:", request.advocatestatus, Icons.verified_rounded),

              if (request.status.toLowerCase() == "accepted")
                Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: SizedBox(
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
                ),
            ],
          ),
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
                value.isNotEmpty ? value : "N/A",
                style: TextStyle(
                  color: Colors.grey.shade800,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
          ],
        )
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "accepted":
        return Colors.green;
      case "rejected":
        return Colors.red;
      case "pending":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  Gradient _getStatusGradient(String status) {
    switch (status.toLowerCase()) {
      case "accepted":
        return LinearGradient(
          colors: [Colors.green.shade500, Colors.green.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case "rejected":
        return LinearGradient(
          colors: [Colors.red.shade500, Colors.red.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case "pending":
        return LinearGradient(
          colors: [Colors.orange.shade500, Colors.orange.shade400],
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

  Widget _buildTabContent(List<Joke> requests, String status) {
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
                valueColor: AlwaysStoppedAnimation<Color>(
                  const Color(0xFF6A11CB),
                ),
                backgroundColor: Colors.purple.shade100,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Loading $status Requests...",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF6A11CB).withOpacity(0.9),
              ),
            ),
          ],
        ),
      );
    }

    if (requests.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getStatusIcon(status),
              size: 90,
              color: Colors.blue.shade300,
            ),
            const SizedBox(height: 20),
            Text(
              "No $status Requests",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.purple.shade700,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "You don't have any $status requests",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadRequests,
      color: const Color(0xFF6A11CB),
      backgroundColor: Colors.white,
      child: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: requests.length,
        itemBuilder: (BuildContext context, int index) {
          return _buildRequestCard(requests[index]);
        },
      ),
    );
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case "accepted":
      case "approved":
        return Icons.check_circle_outline_rounded;
      case "rejected":
        return Icons.cancel_outlined;
      case "pending":
        return Icons.pending_actions_rounded;
      default:
        return Icons.inbox_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Request Status",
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
            Navigator.push(context, MaterialPageRoute(builder: (context) => userhome()));
          },
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
        ),
        elevation: 10,
        shadowColor: Colors.purple.withOpacity(0.4),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          indicatorSize: TabBarIndicatorSize.label,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.normal,
          ),
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white.withOpacity(0.7),
          tabs: [
            Tab(
              icon: Icon(Icons.check_circle_outline_rounded, size: 20),
              text: "Approved (${_approvedRequests.length})",
            ),
            Tab(
              icon: Icon(Icons.cancel_outlined, size: 20),
              text: "Rejected (${_rejectedRequests.length})",
            ),
            Tab(
              icon: Icon(Icons.pending_actions_rounded, size: 20),
              text: "Pending (${_pendingRequests.length})",
            ),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF8F7FF),
              Color(0xFFF0F4FF),
              Color(0xFFF5F0FF),
            ],
          ),
        ),
        child: TabBarView(
          controller: _tabController,
          children: [
            _buildTabContent(_approvedRequests, "Approved"),
            _buildTabContent(_rejectedRequests, "Rejected"),
            _buildTabContent(_pendingRequests, "Pending"),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => view_advocate()));
        },
        backgroundColor: const Color(0xFF6A11CB),
        foregroundColor: Colors.white,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Colors.white, width: 2),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [const Color(0xFF6A11CB), Colors.pink.shade400],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.send_rounded, size: 28),
        ),
      ),
    );
  }
}

class Joke {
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

  Joke(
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



