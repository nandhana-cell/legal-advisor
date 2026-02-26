import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:legaladvisor/advocate/view%20daily%20report.dart';
import 'package:legaladvisor/advocate/view%20hearing%20dates.dart';
import 'advhome.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'chat.dart';

void main() {
  runApp(viewrequestverify());
}

class viewrequestverify extends StatelessWidget {
  const viewrequestverify({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: viewrequestverifysub(),
      theme: ThemeData(
        fontFamily: 'Inter',
      ),
    );
  }
}

class viewrequestverifysub extends StatefulWidget {
  const viewrequestverifysub({Key? key}) : super(key: key);

  @override
  State<viewrequestverifysub> createState() => _State();
}

class _State extends State<viewrequestverifysub> {
  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");

    if (ip == null) return [];

    try {
      var response = await http.post(
        Uri.parse(ip + "/accepted_request"),
        body: {"aid": prefs.getString("aid")},
      );

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        List<Joke> jokes = [];
        for (var joke in jsonData["data"]) {
          jokes.add(Joke(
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
            joke["uid"].toString(),
          ));
        }
        return jokes;
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  final Random _random = Random();

  void _showSuccessDialog(BuildContext context, String message) {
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
                  child: const Icon(Icons.check_circle, color: Colors.white, size: 40),
                ),
                const SizedBox(height: 20),
                Text(
                  message,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                const Text(
                  "Successfully added",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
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
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => advhome()),
                            );
                          },
                          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Text(
                          'Accepted Requests',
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
                        child: const Icon(Icons.verified_user_rounded, color: Colors.white, size: 24),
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
                    child: FutureBuilder<List<Joke>>(
                      future: _getJokes(),
                      builder: (BuildContext context, AsyncSnapshot snapshot) {
                        if (snapshot.data == null) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade600),
                                  strokeWidth: 3,
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  "Loading Requests...",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.blue.shade700,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          );
                        } else if (snapshot.data.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.assignment_turned_in_outlined,
                                  size: 80,
                                  color: Colors.blue.shade300,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  "No Accepted Requests",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.blue.shade600,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "There are no accepted requests available",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey.shade600,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        } else {
                          return ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: snapshot.data.length,
                            itemBuilder: (BuildContext context, int index) {
                              final data = snapshot.data[index];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 16),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.blue.withOpacity(0.15),
                                      blurRadius: 20,
                                      offset: const Offset(0, 8),
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                                child: Card(
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Colors.white,
                                          Colors.blue.shade50,
                                        ],
                                      ),
                                      border: Border.all(
                                        color: Colors.blue.withOpacity(0.1),
                                        width: 1,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(24.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          // Request Header with Status Badges
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                                decoration: BoxDecoration(
                                                  gradient: LinearGradient(
                                                    colors: [Colors.blue.shade100, Colors.blue.shade200],
                                                  ),
                                                  borderRadius: BorderRadius.circular(15),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Icon(Icons.confirmation_number, size: 14, color: Colors.blue.shade800),
                                                    const SizedBox(width: 6),
                                                    Text(
                                                      "Request ID: ${data.id}",
                                                      style: TextStyle(
                                                        fontWeight: FontWeight.w700,
                                                        color: Colors.blue.shade900,
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.end,
                                                children: [
                                                  // // Request Status Badge
                                                  // Container(
                                                  //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                                  //   decoration: BoxDecoration(
                                                  //     color: _getStatusColor(data.status.toString()).withOpacity(0.1),
                                                  //     borderRadius: BorderRadius.circular(12),
                                                  //     border: Border.all(
                                                  //       color: _getStatusColor(data.status.toString()).withOpacity(0.3),
                                                  //       width: 1.5,
                                                  //     ),
                                                  //   ),
                                                  //   child: Row(
                                                  //     mainAxisSize: MainAxisSize.min,
                                                  //     children: [
                                                  //       Container(
                                                  //         width: 6,
                                                  //         height: 6,
                                                  //         decoration: BoxDecoration(
                                                  //           color: _getStatusColor(data.status.toString()),
                                                  //           shape: BoxShape.circle,
                                                  //         ),
                                                  //       ),
                                                  //       const SizedBox(width: 6),
                                                  //       Text(
                                                  //         data.status.toString().toUpperCase(),
                                                  //         style: TextStyle(
                                                  //           color: _getStatusColor(data.status.toString()),
                                                  //           fontWeight: FontWeight.w700,
                                                  //           fontSize: 8,
                                                  //           letterSpacing: 0.5,
                                                  //         ),
                                                  //       ),
                                                  //     ],
                                                  //   ),
                                                  // ),
                                                  // const SizedBox(height: 4),
                                                  // Case Status Badge
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                                    decoration: BoxDecoration(
                                                      color: _getCaseStatusColor(data.casestatus.toString()).withOpacity(0.1),
                                                      borderRadius: BorderRadius.circular(12),
                                                      border: Border.all(
                                                        color: _getCaseStatusColor(data.casestatus.toString()).withOpacity(0.3),
                                                        width: 1.5,
                                                      ),
                                                    ),
                                                    child: Row(
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        Container(
                                                          width: 6,
                                                          height: 6,
                                                          decoration: BoxDecoration(
                                                            color: _getCaseStatusColor(data.casestatus.toString()),
                                                            shape: BoxShape.circle,
                                                          ),
                                                        ),
                                                        const SizedBox(width: 6),
                                                        Text(
                                                          data.casestatus.toString().toUpperCase(),
                                                          style: TextStyle(
                                                            color: _getCaseStatusColor(data.casestatus.toString()),
                                                            fontWeight: FontWeight.w700,
                                                            fontSize: 8,
                                                            letterSpacing: 0.5,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),

                                          const SizedBox(height: 20),

                                          // Request Details Section
                                          Container(
                                            padding: const EdgeInsets.all(16),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(15),
                                              border: Border.all(color: Colors.grey.shade100),
                                            ),
                                            child: Column(
                                              children: [
                                                _buildEnhancedRow("Request Type", Icons.category_outlined, data.type.toString()),
                                                _buildDivider(),
                                                _buildEnhancedRow("Request Date", Icons.calendar_today_outlined, data.date.toString()),
                                                _buildDivider(),
                                                _buildEnhancedRow("Case Type", Icons.cases_outlined, data.casetype.toString()),
                                                _buildDivider(),
                                                _buildEnhancedRow("Case Date", Icons.event_outlined, data.casedate.toString()),
                                                _buildDivider(),
                                                _buildEnhancedRow("Case Status", Icons.flag_outlined, data.casestatus.toString()),
                                                _buildDivider(),
                                                _buildEnhancedRow("Description", Icons.description_outlined, data.description.toString()),
                                              ],
                                            ),
                                          ),

                                          const SizedBox(height: 20),

                                          // Client Details Section
                                          Container(
                                            padding: const EdgeInsets.all(16),
                                            decoration: BoxDecoration(
                                              color: Colors.purple.shade50,
                                              borderRadius: BorderRadius.circular(15),
                                              border: Border.all(color: Colors.purple.shade100),
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Icon(Icons.person_outline, color: Colors.purple.shade700, size: 16),
                                                    const SizedBox(width: 8),
                                                    Text(
                                                      "CLIENT DETAILS",
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        color: Colors.purple.shade700,
                                                        fontWeight: FontWeight.w700,
                                                        letterSpacing: 0.5,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 12),
                                                _buildClientRow("Name", Icons.person, data.name.toString()),
                                                _buildClientRow("Email", Icons.email_outlined, data.email.toString()),
                                                _buildClientRow("Phone", Icons.phone_iphone_outlined, data.phone.toString()),
                                              ],
                                            ),
                                          ),

                                          const SizedBox(height: 20),

                                          // Action Buttons
                                          Row(
                                            children: [
                                              Expanded(
                                                child: _buildActionButton(
                                                  "Daily Report",
                                                  Icons.note_add_rounded,
                                                  Colors.blue.shade600,
                                                      () async {
                                                    SharedPreferences prefs = await SharedPreferences.getInstance();
                                                    prefs.setString("advcaseid", data.id);
                                                    prefs.setString("status", data.casestatus);
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(builder: (context) => viewdailyreport()),
                                                    );
                                                  },
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: _buildActionButton(
                                                  "Hearing Dates",
                                                  Icons.calendar_today_rounded,
                                                  Colors.orange.shade600,
                                                      () async {
                                                    SharedPreferences prefs = await SharedPreferences.getInstance();
                                                    prefs.setString("advcaseid", data.id);
                                                    prefs.setString("status", data.casestatus);

                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(builder: (context) => viewhearingdates()),
                                                    );
                                                  },
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: _buildActionButton(
                                                  "Chat",
                                                  Icons.chat_rounded,
                                                  Colors.green.shade600,
                                                      () async {
                                                    SharedPreferences prefs = await SharedPreferences.getInstance();
                                                    prefs.setString("chat_uid", data.uid);
                                                    prefs.setString("chat_uname", data.name);
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(builder: (context) => MyChatApp()),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedRow(String label, IconData icon, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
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
                  color: Colors.blue.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, size: 18, color: Colors.blue.shade800),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value.isNotEmpty ? value : "Not provided",
                  style: TextStyle(
                    fontSize: 14,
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

  Widget _buildClientRow(String label, IconData icon, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: Colors.purple.shade600),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value.isNotEmpty ? value : "Not provided",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade800,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, Color color, VoidCallback onPressed) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, Color.lerp(color, Colors.black, 0.2)!],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: Colors.white),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: Colors.grey.shade100,
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
      case 'approved':
      case 'completed':
        return Colors.green;
      case 'pending':
      case 'in progress':
        return Colors.orange;
      case 'rejected':
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Color _getCaseStatusColor(String caseStatus) {
    switch (caseStatus.toLowerCase()) {
      case 'active':
      case 'open':
      case 'ongoing':
        return Colors.blue;
      case 'pending':
      case 'waiting':
        return Colors.orange;
      case 'completed':
      case 'closed':
      case 'resolved':
        return Colors.green;
      case 'rejected':
      case 'cancelled':
      case 'dismissed':
        return Colors.red;
      case 'settled':
        return Colors.purple;
      case 'appealed':
        return Colors.indigo;
      default:
        return Colors.grey;
    }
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
  final String uid;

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
      this.uid,
      );
}