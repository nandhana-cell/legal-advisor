import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'advhome.dart';
import 'package:legaladvisor/admin/viewcases.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

void main(){
  runApp(viewrequestsend());
}

class viewrequestsend extends StatelessWidget {
  const viewrequestsend({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: viewrequestsendsub(),
      theme: ThemeData(
        fontFamily: 'Inter',
      ),
    );
  }
}

class viewrequestsendsub extends StatefulWidget {
  const viewrequestsendsub({Key? key}) : super(key: key);

  @override
  State<viewrequestsendsub> createState() => _State();
}

class _State extends State<viewrequestsendsub> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Request> _allRequests = [];
  List<Request> _userTypeRequests = [];
  List<Request> _pendingRequests = [];
  List<Request> _acceptedRequests = [];
  List<Request> _rejectedRequests = [];
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadRequests();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<List<Request>> _getRequests() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");
    String? aid = prefs.getString("aid");

    if (ip == null || aid == null) {
      throw Exception("IP address or Advocate ID not set in SharedPreferences");
    }

    try {
      var response = await http.post(
          Uri.parse("$ip/view_requestsendadvocate"),
          body: {'aid': aid}
      );

      print("API URL: $ip/view_requestsendadvocate");
      print("Advocate ID: $aid");

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        print("Response data: $jsonData");

        if (jsonData['status'] == 'ok' && jsonData['data'] is List) {
          List<Request> requests = [];
          for (var requestData in jsonData["data"]) {
            print(requestData);
            Request newRequest = Request(
              id: requestData["id"]?.toString() ?? '',
              type: requestData["type"]?.toString() ?? 'user',
              date: requestData["date"]?.toString() ?? '',
              status: requestData["status"]?.toString() ?? 'pending',
              caseType: requestData["case_type"]?.toString() ?? '',
              description: requestData["description"]?.toString() ?? '',
              caseDate: requestData["casedate"]?.toString() ?? '',
              caseStatus: requestData["casestatus"]?.toString() ?? '',
              userName: requestData["name"]?.toString() ?? '',
              userEmail: requestData["email"]?.toString() ?? '',
              userPhone: requestData["phone"]?.toString() ?? '',
              userId: requestData["uid"]?.toString() ?? '',
            );
            requests.add(newRequest);
          }
          return requests;
        } else {
          throw Exception("Invalid data format from server");
        }
      } else {
        throw Exception("Server error: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching data: $e");
      throw e;
    }
  }

  Future<void> _loadRequests() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      List<Request> loadedRequests = await _getRequests();

      // Categorize requests by type and status
      _userTypeRequests = loadedRequests.where((request) =>
      request.type.toLowerCase() == 'user').toList();

      _pendingRequests = loadedRequests.where((request) =>
      request.type.toLowerCase() != 'user' &&
          request.status.toLowerCase() == 'pending').toList();

      _acceptedRequests = loadedRequests.where((request) =>
      request.type.toLowerCase() != 'user' &&
          (request.status.toLowerCase() == 'accepted' ||
              request.status.toLowerCase() == 'approved')).toList();

      _rejectedRequests = loadedRequests.where((request) =>
      request.type.toLowerCase() != 'user' &&
          (request.status.toLowerCase() == 'rejected' ||
              request.status.toLowerCase() == 'declined')).toList();

      setState(() {
        _allRequests = loadedRequests;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasError = true;
        _errorMessage = e.toString();
      });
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
      String endpoint = action == "accept" ? "/accept_request" : "/reject_request";
      var response = await http.post(
          Uri.parse("$ip$endpoint"),
          body: {"aid": requestId}
      );

      if (response.statusCode == 200) {
        _showActionDialog(
          action == "accept" ? "Request Accepted" : "Request Rejected",
          action == "accept"
              ? "The request has been successfully accepted"
              : "The request has been rejected",
          action == "accept" ? Icons.check_circle : Icons.cancel,
          action == "accept" ? Colors.green : Colors.red,
        );

        // Reload requests after action
        await _loadRequests();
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
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    "Continue",
                    style: TextStyle(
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

  void _showUserDetails(Request request) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.person, color: Colors.blue.shade700, size: 24),
                    const SizedBox(width: 12),
                    const Text(
                      "Client Details",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _buildUserDetailRow("Name", request.userName),
                _buildUserDetailRow("Email", request.userEmail),
                _buildUserDetailRow("Phone", request.userPhone),
                _buildUserDetailRow("User ID", request.userId),
                _buildUserDetailRow("Request Type", request.type),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade600,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text("Close"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildUserDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              "$label:",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value.isNotEmpty ? value : "Not provided",
              style: TextStyle(
                color: Colors.grey.shade800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  final Random _random = Random();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.blue.shade700, Colors.purple.shade700],
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>advhome()));
                        },
                        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Text(
                        'Client Requests',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.request_quote, color: Colors.white, size: 24),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Manage and respond to client requests',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),

          // Tabs
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: Colors.blue.shade700,
              unselectedLabelColor: Colors.grey.shade600,
              indicatorColor: Colors.blue.shade700,
              indicatorWeight: 3,
              labelStyle: const TextStyle(fontWeight: FontWeight.w600),
              unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
              tabs: [
                Tab(text: "From Clients (${_userTypeRequests.length})"),
                Tab(text: "Pending (${_pendingRequests.length})"),
                Tab(text: "Accepted (${_acceptedRequests.length})"),
                Tab(text: "Rejected (${_rejectedRequests.length})"),
              ],
            ),
          ),

          // Content
          Expanded(
            child: Container(
              color: Colors.grey.shade50,
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildRequestList(_userTypeRequests, "user"),
                  _buildRequestList(_pendingRequests, "pending"),
                  _buildRequestList(_acceptedRequests, "accepted"),
                  _buildRequestList(_rejectedRequests, "rejected"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequestList(List<Request> requests, String tabType) {
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade600),
            ),
            const SizedBox(height: 16),
            Text(
              "Loading requests...",
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      );
    }

    if (_hasError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.red.shade400),
              const SizedBox(height: 16),
              Text(
                "Unable to load requests",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.red.shade600,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _errorMessage,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _loadRequests,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade600,
                  foregroundColor: Colors.white,
                ),
                child: const Text("Try Again"),
              ),
            ],
          ),
        ),
      );
    }

    if (requests.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getTabIcon(tabType),
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              _getEmptyStateTitle(tabType),
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _getEmptyStateMessage(tabType),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: requests.length,
      itemBuilder: (BuildContext context, int index) {
        return _buildRequestCard(requests[index], tabType);
      },
    );
  }

  Widget _buildRequestCard(Request request, String tabType) {
    // Show actions only for user type requests that are NOT accepted
    bool showActions = tabType == "user" &&
        request.status.toLowerCase() != 'accepted' &&
        request.status.toLowerCase() != 'approved';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with client info and status
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.person,
                      color: Colors.blue.shade600,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          request.userName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          request.userEmail,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Text(
                          request.userPhone,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getStatusColor(request.status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      request.status.toUpperCase(),
                      style: TextStyle(
                        color: _getStatusColor(request.status),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              const Divider(height: 1),
              const SizedBox(height: 16),

              // Case Details
              _buildDetailItem("Case Type", request.caseType, Icons.category),
              _buildDetailItem("Case Date", request.caseDate, Icons.calendar_today),
              _buildDetailItem("Request Date", request.date, Icons.schedule),
              _buildDetailItem("Case Status", request.caseStatus, Icons.verified),

              const SizedBox(height: 12),

              // Description
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.description, size: 16, color: Colors.grey.shade600),
                        const SizedBox(width: 8),
                        Text(
                          "Description",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      request.description.isNotEmpty ? request.description : "No description provided",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ],
                ),
              ),

              if (showActions) ...[
                const SizedBox(height: 20),
                // Action Buttons (only for user type requests that are not accepted)
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _handleRequest("accept", request.id),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade600,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.check, size: 18),
                            SizedBox(width: 8),
                            Text(
                              "Accept",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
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
                          backgroundColor: Colors.red.shade600,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.close, size: 18),
                            SizedBox(width: 8),
                            Text(
                              "Reject",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ] else if (tabType == "user" && (request.status.toLowerCase() == 'accepted' || request.status.toLowerCase() == 'approved')) ...[
                const SizedBox(height: 20),
                // Show accepted message for user type requests that are accepted
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green.shade100),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle, color: Colors.green.shade600, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        "Request Accepted",
                        style: TextStyle(
                          color: Colors.green.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey.shade600),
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
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value.isNotEmpty ? value : "Not provided",
                  style: const TextStyle(
                    fontSize: 14,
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

  // Helper methods
  IconData _getTabIcon(String tabType) {
    switch (tabType) {
      case "user": return Icons.person;
      case "pending": return Icons.pending_actions;
      case "accepted": return Icons.check_circle;
      case "rejected": return Icons.cancel;
      default: return Icons.request_quote;
    }
  }

  String _getEmptyStateTitle(String tabType) {
    switch (tabType) {
      case "user": return "No Client Requests";
      case "pending": return "No Pending Requests";
      case "accepted": return "No Accepted Requests";
      case "rejected": return "No Rejected Requests";
      default: return "No Requests";
    }
  }

  String _getEmptyStateMessage(String tabType) {
    switch (tabType) {
      case "user": return "When clients send requests, they will appear here";
      case "pending": return "There are no pending requests at the moment";
      case "accepted": return "No requests have been accepted yet";
      case "rejected": return "No requests have been rejected";
      default: return "No requests available";
    }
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

class Request {
  final String id;
  final String type;
  final String date;
  final String status;
  final String caseType;
  final String description;
  final String caseDate;
  final String caseStatus;
  final String userName;
  final String userEmail;
  final String userPhone;
  final String userId;

  Request({
    required this.id,
    required this.type,
    required this.date,
    required this.status,
    required this.caseType,
    required this.description,
    required this.caseDate,
    required this.caseStatus,
    required this.userName,
    required this.userEmail,
    required this.userPhone,
    required this.userId,
  });
}