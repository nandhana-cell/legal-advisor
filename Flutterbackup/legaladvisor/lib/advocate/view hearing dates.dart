import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'add hearing dates.dart';
import 'advhome.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

void main(){
  runApp(viewhearingdates());
}

class viewhearingdates extends StatelessWidget {
  const viewhearingdates({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: viewhearingdatessub(),
      theme: ThemeData(
        fontFamily: 'Inter',
      ),
    );
  }
}

class viewhearingdatessub extends StatefulWidget {
  const viewhearingdatessub({Key? key}) : super(key: key);

  @override
  State<viewhearingdatessub> createState() => _State();
}

class _State extends State<viewhearingdatessub> {
  List<HearingDate> _hearingDates = [];
  bool _isLoading = true;

  Future<List<HearingDate>> _getHearingDates() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");

    if (ip == null) {
      print("IP address not set in SharedPreferences");
      return [];
    }

    try {
      var response = await http.post(Uri.parse(ip + "/view_hearing_dates"), body: {
        "advcaseid": prefs.getString("advcaseid")
      });
      print(ip + "/view_hearing_dates");

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);

        List<HearingDate> hearingDates = [];
        for (var hearing in jsonData["data"]) {
          HearingDate newHearing = HearingDate(
              hearing["id"].toString(),
              hearing["date"].toString(),
              hearing["description"].toString()
          );
          hearingDates.add(newHearing);
        }
        return hearingDates;
      } else {
        print("Server error: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      print("Error fetching data: $e");
      return [];
    }
  }

  Future<void> _loadHearingDates() async {
    setState(() {
      _isLoading = true;
    });

    try {
      List<HearingDate> hearingDates = await _getHearingDates();
      setState(() {
        _hearingDates = hearingDates;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      print("Error loading hearing dates: $e");
    }
  }

  Future<void> _deleteHearingDate(String hearingId, String hearingDate) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");

    if (ip == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: IP address not set"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      var response = await http.post(
        Uri.parse(ip + "/delete_hearing_date"),
        body: {'id': hearingId},
      );

      if (response.statusCode == 200) {
        var jsonResponse = json.decode(response.body);
        if (jsonResponse['status'] == 'ok') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Hearing date deleted successfully!"),
              backgroundColor: Colors.green,
            ),
          );
          // Reload hearing dates after deletion
          await _loadHearingDates();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Failed to delete hearing date: ${jsonResponse['status']}"),
              backgroundColor: Colors.red,
            ),
          );
        }
      } else {
        throw Exception("HTTP ${response.statusCode}");
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error deleting hearing date: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showDeleteConfirmation(String hearingId, String date) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Confirm Delete"),
          content: Text("Are you sure you want to delete the hearing date scheduled for $date?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Cancel", style: TextStyle(color: Colors.grey.shade700)),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _deleteHearingDate(hearingId, date);
              },
              child: Text(
                "Delete",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _loadHearingDates();
    loadstatus();
  }

  String status = "pending";

  Future<void> loadstatus() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    setState(() {
      status = sh.getString("status").toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Corrected FloatingActionButton conditional rendering
      floatingActionButton: status == "ongoing"
          ? FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => addhearingdates()));
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.blue.shade600,
      )
          : null,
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
                            Navigator.push(context, MaterialPageRoute(builder: (context) => advhome()));
                          },
                          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Text(
                          'Hearing Dates',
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
                        child: const Icon(Icons.calendar_today_rounded, color: Colors.white, size: 24),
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
                    child: _isLoading
                        ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade600),
                            strokeWidth: 3,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            "Loading Hearing Dates...",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.blue.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    )
                        : _hearingDates.isEmpty
                        ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            size: 80,
                            color: Colors.blue.shade300,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            "No Hearing Dates Found",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.blue.shade600,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "There are no hearing dates scheduled",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                        : RefreshIndicator(
                      onRefresh: _loadHearingDates,
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: _hearingDates.length,
                        itemBuilder: (BuildContext context, int index) {
                          HearingDate hearingDate = _hearingDates[index];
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
                                      // Hearing Header with Delete Button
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
                                                  "Hearing ID: ${hearingDate.id}",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w700,
                                                    color: Colors.blue.shade900,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 20),

                                      // Hearing Details Section
                                      Container(
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(15),
                                          border: Border.all(color: Colors.grey.shade100),
                                        ),
                                        child: Column(
                                          children: [
                                            _buildEnhancedRow("Hearing Date", Icons.event_outlined, hearingDate.date.toString()),
                                            _buildDivider(),
                                            _buildEnhancedRow("Hearing Description", Icons.description_outlined, hearingDate.description.toString()),
                                          ],
                                        ),
                                      ),

                                      const SizedBox(height: 16),

                                      // Delete Button
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: ElevatedButton.icon(
                                          onPressed: () => _showDeleteConfirmation(hearingDate.id, hearingDate.date),
                                          icon: Icon(Icons.delete_outline, size: 18),
                                          label: Text("Remove Hearing Date"),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.red.shade50,
                                            foregroundColor: Colors.red.shade700,
                                            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(10),
                                              side: BorderSide(color: Colors.red.shade200),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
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

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: Colors.grey.shade100,
    );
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

class HearingDate {
  final String id;
  final String date;
  final String description;

  HearingDate(this.id, this.date, this.description);
}