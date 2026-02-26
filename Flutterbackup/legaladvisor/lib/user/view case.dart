// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:legaladvisor/user/add%20case.dart';
// import 'package:legaladvisor/user/userhome.dart';
// import 'package:legaladvisor/user/view%20advocate.dart';
// import 'package:legaladvisor/user/view%20status.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'case manage report.dart';
// import 'choosenadvocate.dart';
//
// void main(){
//   runApp(viewcase());
// }
//
// class viewcase extends StatelessWidget {
//   const viewcase({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: viewcasesub(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }
//
// class viewcasesub extends StatefulWidget {
//   const viewcasesub({Key? key}) : super(key: key);
//
//   @override
//   State<viewcasesub> createState() => _State();
// }
//
// class _State extends State<viewcasesub> {
//   List<Case> _cases = [];
//   bool _isLoading = true;
//   bool _hasError = false;
//   String _errorMessage = '';
//   final _formKey = GlobalKey<FormState>();
//   final _caseTypeController = TextEditingController();
//   final _descriptionController = TextEditingController();
//   String? _editingCaseId;
//   bool _isEditing = false;
//
//   Future<List<Case>> _getCases() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? ip = prefs.getString("ip");
//     String? uid = prefs.getString("uid");
//
//     if (ip == null || uid == null) {
//       throw Exception("IP address or user ID not set");
//     }
//
//     try {
//       var response = await http.post(
//           Uri.parse('$ip/view_casesuser'),
//           body: {'uid': uid}
//       );
//
//       print("API URL: $ip/view_casesuser");
//       print("Response status: ${response.statusCode}");
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         print("Full response: $jsonData");
//
//         // Check if response has the expected structure
//         if (jsonData is! Map<String, dynamic>) {
//           throw Exception("Invalid response format");
//         }
//
//         if (jsonData['status'] != 'ok') {
//           throw Exception("Server returned error: ${jsonData['status']}");
//         }
//
//         // Safely handle the data field
//         var dataField = jsonData['data'];
//         if (dataField == null) {
//           print("No data field in response");
//           return [];
//         }
//
//         if (dataField is! List) {
//           throw Exception("Data field is not a list");
//         }
//
//         List<Case> cases = [];
//         for (var caseData in dataField) {
//           if (caseData is Map<String, dynamic>) {
//             Case newCase = Case(
//               caseData["id"]?.toString() ?? 'N/A',
//               caseData["case_type"]?.toString() ?? 'Not specified',
//               caseData["description"]?.toString() ?? 'No description',
//               caseData["date"]?.toString() ?? 'No date',
//               caseData["status"]?.toString() ?? 'Unknown',
//             );
//             cases.add(newCase);
//           }
//         }
//         print("Loaded ${cases.length} cases");
//         return cases;
//       } else {
//         throw Exception("HTTP ${response.statusCode}: ${response.body}");
//       }
//     } catch (e) {
//       print("Error in _getCases: $e");
//       throw e;
//     }
//   }
//
//   Future<void> _loadCases() async {
//     if (mounted) {
//       setState(() {
//         _isLoading = true;
//         _hasError = false;
//         _errorMessage = '';
//       });
//     }
//
//     try {
//       List<Case> loadedCases = await _getCases();
//       if (mounted) {
//         setState(() {
//           _cases = loadedCases;
//           _isLoading = false;
//         });
//       }
//     } catch (e) {
//       print("Error in _loadCases: $e");
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//           _hasError = true;
//           _errorMessage = e.toString().replaceAll('Exception: ', '');
//           _cases = [];
//         });
//       }
//     }
//   }
//
//   Future<void> _updateCase() async {
//     if (_formKey.currentState!.validate()) {
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       String? ip = prefs.getString("ip");
//
//       if (ip == null || _editingCaseId == null) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text("Missing required information"),
//             backgroundColor: Colors.red,
//           ),
//         );
//         return;
//       }
//
//       try {
//         var response = await http.post(
//           Uri.parse('$ip/update_case'),
//           body: {
//             'id': _editingCaseId!,
//             'case_type': _caseTypeController.text,
//             'description': _descriptionController.text,
//           },
//         );
//
//         if (response.statusCode == 200) {
//           var jsonResponse = json.decode(response.body);
//           if (jsonResponse['status'] == 'ok') {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text("Case updated successfully"),
//                 backgroundColor: Colors.green,
//               ),
//             );
//             _cancelEdit();
//             await _loadCases();
//           } else {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text("Failed to update case"),
//                 backgroundColor: Colors.red,
//               ),
//             );
//           }
//         } else {
//           throw Exception("HTTP ${response.statusCode}");
//         }
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text("Error: ${e.toString()}"),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     }
//   }
//
//   Future<void> _deleteCase(String caseId) async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String? ip = sh.getString("ip");
//
//     if (ip == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text("IP address not set"),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }
//
//     try {
//       var response = await http.post(
//         Uri.parse('$ip/deletecases'),
//         body: {'id': caseId},
//       );
//
//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text("Case deleted successfully"),
//             backgroundColor: Colors.green,
//           ),
//         );
//         await _loadCases();
//       } else {
//         throw Exception("Delete failed: ${response.statusCode}");
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text("Delete error: ${e.toString()}"),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//   Future<void> _closeCase(String caseId) async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String? ip = sh.getString("ip");
//
//     if (ip == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text("IP address not set"),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }
//
//     try {
//       var response = await http.post(
//         Uri.parse('$ip/closecases'),
//         body: {'id': caseId},
//       );
//
//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text("Case closed successfully"),
//             backgroundColor: Colors.green,
//           ),
//         );
//         await _loadCases();
//       } else {
//         throw Exception("Case closing failed: ${response.statusCode}");
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text("Case closing error: ${e.toString()}"),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//   void _startEdit(Case caseItem) {
//     setState(() {
//       _isEditing = true;
//       _editingCaseId = caseItem.id;
//       _caseTypeController.text = caseItem.case_type;
//       _descriptionController.text = caseItem.description;
//     });
//   }
//
//   void _cancelEdit() {
//     setState(() {
//       _isEditing = false;
//       _editingCaseId = null;
//       _caseTypeController.clear();
//       _descriptionController.clear();
//     });
//   }
//
//   // Helper method to check if case is closed
//   bool _isCaseClosed(Case caseItem) {
//     return caseItem.status.toLowerCase() == 'closed';
//   }
//
//   // Helper method to check if case is ongoing
//   bool _isCaseOngoing(Case caseItem) {
//     return caseItem.status.toLowerCase() == 'ongoing';
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _loadCases();
//     });
//   }
//
//   @override
//   void dispose() {
//     _caseTypeController.dispose();
//     _descriptionController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.brown,
//         title: Text(_isEditing ? "EDIT CASE" : "VIEW CASES"),
//         leading: IconButton(
//           onPressed: () {
//             if (_isEditing) {
//               _cancelEdit();
//             } else {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => userhome()));
//             }
//           },
//           icon: Icon(Icons.arrow_back),
//         ),
//         actions: _isEditing ? null : [
//           IconButton(
//             icon: Icon(Icons.refresh),
//             onPressed: _loadCases,
//           ),
//         ],
//       ),
//       floatingActionButton: _isEditing ? null : FloatingActionButton(
//         backgroundColor: Colors.brown,
//         child: Icon(Icons.add, color: Colors.white),
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => addcase()));
//         },
//       ),
//       body: _isEditing ? _buildEditForm() : _buildCaseList(),
//     );
//   }
//
//   Widget _buildEditForm() {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Form(
//         key: _formKey,
//         child: Column(
//           children: [
//             TextFormField(
//               controller: _caseTypeController,
//               decoration: InputDecoration(
//                 labelText: 'Case Type',
//                 border: OutlineInputBorder(),
//               ),
//               validator: (value) {
//                 if (value == null || value.trim().isEmpty) {
//                   return 'Please enter case type';
//                 }
//                 return null;
//               },
//             ),
//             SizedBox(height: 16),
//             TextFormField(
//               controller: _descriptionController,
//               decoration: InputDecoration(
//                 labelText: 'Description',
//                 border: OutlineInputBorder(),
//               ),
//               maxLines: 4,
//               validator: (value) {
//                 if (value == null || value.trim().isEmpty) {
//                   return 'Please enter description';
//                 }
//                 return null;
//               },
//             ),
//             SizedBox(height: 20),
//             Row(
//               children: [
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: _updateCase,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green,
//                       foregroundColor: Colors.white,
//                       padding: EdgeInsets.symmetric(vertical: 15),
//                     ),
//                     child: Text('UPDATE CASE'),
//                   ),
//                 ),
//                 SizedBox(width: 10),
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: _cancelEdit,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.grey,
//                       foregroundColor: Colors.white,
//                       padding: EdgeInsets.symmetric(vertical: 15),
//                     ),
//                     child: Text('CANCEL'),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCaseList() {
//     // Safe check for loading state
//     if (_isLoading) {
//       return const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CircularProgressIndicator(color: Colors.brown),
//             SizedBox(height: 16),
//             Text("Loading cases..."),
//           ],
//         ),
//       );
//     }
//
//     // Safe check for error state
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
//                 "Unable to Load Cases",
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
//                 onPressed: _loadCases,
//                 child: Text("Try Again"),
//               ),
//             ],
//           ),
//         ),
//       );
//     }
//
//     // Safe check for empty list
//     if (_cases.isEmpty) {
//       return const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.folder_open, size: 64, color: Colors.grey),
//             SizedBox(height: 16),
//             Text(
//               "No Cases Found",
//               style: TextStyle(fontSize: 18, color: Colors.grey),
//             ),
//             SizedBox(height: 8),
//             Text(
//               "Add a new case using the + button",
//               style: TextStyle(color: Colors.grey),
//             ),
//           ],
//         ),
//       );
//     }
//
//     // Build the list safely
//     return RefreshIndicator(
//       onRefresh: _loadCases,
//       child: ListView.builder(
//         itemCount: _cases.length,
//         itemBuilder: (BuildContext context, int index) {
//           final caseItem = _cases[index];
//           return _buildCaseCard(caseItem);
//         },
//       ),
//     );
//   }
//
//   Widget _buildCaseCard(Case caseItem) {
//     bool isClosed = _isCaseClosed(caseItem);
//     bool isOngoing = _isCaseOngoing(caseItem);
//
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Card(
//         elevation: 3,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(10),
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
//                   color: _getStatusColor(caseItem.status),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Text(
//                   caseItem.status.toUpperCase(),
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 12,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//               SizedBox(height: 10),
//               _buildInfoRow("ID:", caseItem.id),
//               _buildInfoRow("Case Type:", caseItem.case_type),
//               _buildInfoRow("Description:", caseItem.description),
//               _buildInfoRow("Date:", caseItem.date),
//
//               SizedBox(height: 15),
//
//               // Action Buttons - Conditionally show based on case status
//               if (isClosed)
//                 _buildClosedCaseActions(caseItem)
//               else if (isOngoing)
//                 _buildOngoingCaseActions(caseItem)
//               else
//                 _buildActiveCaseActions(caseItem),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // Widget for actions when case is closed
//   Widget _buildClosedCaseActions(Case caseItem) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           "This case is closed",
//           style: TextStyle(
//             color: Colors.grey.shade600,
//             fontStyle: FontStyle.italic,
//           ),
//         ),
//         SizedBox(height: 10),
//         Wrap(
//           spacing: 8,
//           runSpacing: 8,
//           children: [
//             ElevatedButton(
//               onPressed: () async {
//                 final sh = await SharedPreferences.getInstance();
//                 await sh.setString("cid", caseItem.id);
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => casemanagereport())
//                 );
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.orange,
//                 foregroundColor: Colors.white,
//               ),
//               child: Text("Case Report"),
//             ),
//             ElevatedButton(
//               onPressed: () async {
//                 final sh = await SharedPreferences.getInstance();
//                 await sh.setString("cid", caseItem.id);
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ChoosenAdvocateApp()),
//                 );
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.purple,
//                 foregroundColor: Colors.white,
//               ),
//               child: Text("Chosen advocate"),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   // Widget for actions when case is ongoing
//   Widget _buildOngoingCaseActions(Case caseItem) {
//     return Wrap(
//       spacing: 8,
//       runSpacing: 8,
//       children: [
//         ElevatedButton(
//           onPressed: () => _startEdit(caseItem),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.blue,
//             foregroundColor: Colors.white,
//           ),
//           child: Text("Edit"),
//         ),
//         ElevatedButton(
//           onPressed: () => _showDeleteConfirmation(caseItem),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.red,
//             foregroundColor: Colors.white,
//           ),
//           child: Text("Delete"),
//         ),
//         ElevatedButton(
//           onPressed: () => _showcloseConfirmation(caseItem),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.green,
//             foregroundColor: Colors.white,
//           ),
//           child: Text("Set case closed"),
//         ),
//         ElevatedButton(
//           onPressed: () async {
//             final sh = await SharedPreferences.getInstance();
//             await sh.setString("cid", caseItem.id);
//             Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => casemanagereport())
//             );
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.orange,
//             foregroundColor: Colors.white,
//           ),
//           child: Text("Case Report"),
//         ),
//         ElevatedButton(
//           onPressed: () async {
//             final sh = await SharedPreferences.getInstance();
//             await sh.setString("cid", caseItem.id);
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => ChoosenAdvocateApp()),
//             );
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.purple,
//             foregroundColor: Colors.white,
//           ),
//           child: Text("Chosen advocate"),
//         ),
//       ],
//     );
//   }
//
//   // Widget for actions when case is active (default state)
//   Widget _buildActiveCaseActions(Case caseItem) {
//     return Wrap(
//       spacing: 8,
//       runSpacing: 8,
//       children: [
//         ElevatedButton(
//           onPressed: () => _startEdit(caseItem),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.blue,
//             foregroundColor: Colors.white,
//           ),
//           child: Text("Edit"),
//         ),
//         ElevatedButton(
//           onPressed: () => _showDeleteConfirmation(caseItem),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.red,
//             foregroundColor: Colors.white,
//           ),
//           child: Text("Delete"),
//         ),
//         ElevatedButton(
//           onPressed: () => _showcloseConfirmation(caseItem),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.green,
//             foregroundColor: Colors.white,
//           ),
//           child: Text("Set case closed"),
//         ),
//         ElevatedButton(
//           onPressed: () async {
//             final sh = await SharedPreferences.getInstance();
//             await sh.setString("cid", caseItem.id);
//             Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => casemanagereport())
//             );
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.orange,
//             foregroundColor: Colors.white,
//           ),
//           child: Text("Case Report"),
//         ),
//         ElevatedButton(
//           onPressed: () async {
//             final sh = await SharedPreferences.getInstance();
//             await sh.setString("cid", caseItem.id);
//             await sh.setString("casetype", caseItem.case_type);
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => viewrequestfromadvocate()),
//             );
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.purple,
//             foregroundColor: Colors.white,
//           ),
//           child: Text("Send request to advocate"),
//         ),
//         ElevatedButton(
//           onPressed: () async {
//             final sh = await SharedPreferences.getInstance();
//             await sh.setString("cid", caseItem.id);
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => ChoosenAdvocateApp()),
//             );
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.purple,
//             foregroundColor: Colors.white,
//           ),
//           child: Text("Chosen advocate"),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildInfoRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: 100,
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
//               style: TextStyle(color: Colors.grey.shade800),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _showDeleteConfirmation(Case caseItem) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text("Confirm Delete"),
//           content: Text("Are you sure you want to delete this case?"),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: Text("Cancel"),
//             ),
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//                 _deleteCase(caseItem.id);
//               },
//               child: Text(
//                 "Delete",
//                 style: TextStyle(color: Colors.red),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   void _showcloseConfirmation(Case caseItem) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text("Confirm Closing the Case"),
//           content: Text("Are you sure you want to close this case?"),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: Text("Cancel"),
//             ),
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//                 _closeCase(caseItem.id);
//               },
//               child: Text(
//                 "Close",
//                 style: TextStyle(color: Colors.indigo),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case "active":
//         return Colors.green;
//       case "pending":
//         return Colors.orange;
//       case "closed":
//         return Colors.red;
//       case "ongoing":
//         return Colors.blue;
//       case "completed":
//         return Colors.teal;
//       default:
//         return Colors.grey;
//     }
//   }
// }
//
// class Case {
//   final String id;
//   final String case_type;
//   final String description;
//   final String date;
//   final String status;
//
//   Case(this.id, this.case_type, this.description, this.date, this.status);
// }
//
//
//
//
//


















import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:legaladvisor/user/add%20case.dart';
import 'package:legaladvisor/user/userhome.dart';
import 'package:legaladvisor/user/view%20advocate.dart';
import 'package:legaladvisor/user/view%20status.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'case manage report.dart';
import 'choosenadvocate.dart';

void main(){
  runApp(viewcase());
}

class viewcase extends StatelessWidget {
  const viewcase({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: viewcasesub(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter',
        primarySwatch: Colors.purple,
      ),
    );
  }
}

class viewcasesub extends StatefulWidget {
  const viewcasesub({Key? key}) : super(key: key);

  @override
  State<viewcasesub> createState() => _State();
}

class _State extends State<viewcasesub> {
  List<Case> _cases = [];
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';
  final _formKey = GlobalKey<FormState>();
  final _caseTypeController = TextEditingController();
  final _descriptionController = TextEditingController();
  String? _editingCaseId;
  bool _isEditing = false;

  Future<List<Case>> _getCases() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");
    String? uid = prefs.getString("uid");

    if (ip == null || uid == null) {
      throw Exception("IP address or user ID not set");
    }

    try {
      var response = await http.post(
          Uri.parse('$ip/view_casesuser'),
          body: {'uid': uid}
      );

      print("API URL: $ip/view_casesuser");
      print("Response status: ${response.statusCode}");

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        print("Full response: $jsonData");

        // Check if response has the expected structure
        if (jsonData is! Map<String, dynamic>) {
          throw Exception("Invalid response format");
        }

        if (jsonData['status'] != 'ok') {
          throw Exception("Server returned error: ${jsonData['status']}");
        }

        // Safely handle the data field
        var dataField = jsonData['data'];
        if (dataField == null) {
          print("No data field in response");
          return [];
        }

        if (dataField is! List) {
          throw Exception("Data field is not a list");
        }

        List<Case> cases = [];
        for (var caseData in dataField) {
          if (caseData is Map<String, dynamic>) {
            Case newCase = Case(
              caseData["id"]?.toString() ?? 'N/A',
              caseData["case_type"]?.toString() ?? 'Not specified',
              caseData["description"]?.toString() ?? 'No description',
              caseData["date"]?.toString() ?? 'No date',
              caseData["status"]?.toString() ?? 'Unknown',
            );
            cases.add(newCase);
          }
        }
        print("Loaded ${cases.length} cases");
        return cases;
      } else {
        throw Exception("HTTP ${response.statusCode}: ${response.body}");
      }
    } catch (e) {
      print("Error in _getCases: $e");
      throw e;
    }
  }

  Future<void> _loadCases() async {
    if (mounted) {
      setState(() {
        _isLoading = true;
        _hasError = false;
        _errorMessage = '';
      });
    }

    try {
      List<Case> loadedCases = await _getCases();
      if (mounted) {
        setState(() {
          _cases = loadedCases;
          _isLoading = false;
        });
      }
    } catch (e) {
      print("Error in _loadCases: $e");
      if (mounted) {
        setState(() {
          _isLoading = false;
          _hasError = true;
          _errorMessage = e.toString().replaceAll('Exception: ', '');
          _cases = [];
        });
      }
    }
  }

  Future<void> _updateCase() async {
    if (_formKey.currentState!.validate()) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? ip = prefs.getString("ip");

      if (ip == null || _editingCaseId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Missing required information"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      try {
        var response = await http.post(
          Uri.parse('$ip/update_case'),
          body: {
            'id': _editingCaseId!,
            'case_type': _caseTypeController.text,
            'description': _descriptionController.text,
          },
        );

        if (response.statusCode == 200) {
          var jsonResponse = json.decode(response.body);
          if (jsonResponse['status'] == 'ok') {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Case updated successfully"),
                backgroundColor: Colors.green,
              ),
            );
            _cancelEdit();
            await _loadCases();
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Failed to update case"),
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
            content: Text("Error: ${e.toString()}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _deleteCase(String caseId) async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String? ip = sh.getString("ip");

    if (ip == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("IP address not set"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      var response = await http.post(
        Uri.parse('$ip/deletecases'),
        body: {'id': caseId},
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Case deleted successfully"),
            backgroundColor: Colors.green,
          ),
        );
        await _loadCases();
      } else {
        throw Exception("Delete failed: ${response.statusCode}");
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Delete error: ${e.toString()}"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _closeCase(String caseId) async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String? ip = sh.getString("ip");

    if (ip == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("IP address not set"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      var response = await http.post(
        Uri.parse('$ip/closecases'),
        body: {'id': caseId},
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Case closed successfully"),
            backgroundColor: Colors.green,
          ),
        );
        await _loadCases();
      } else {
        throw Exception("Case closing failed: ${response.statusCode}");
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Case closing error: ${e.toString()}"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _startEdit(Case caseItem) {
    setState(() {
      _isEditing = true;
      _editingCaseId = caseItem.id;
      _caseTypeController.text = caseItem.case_type;
      _descriptionController.text = caseItem.description;
    });
  }

  void _cancelEdit() {
    setState(() {
      _isEditing = false;
      _editingCaseId = null;
      _caseTypeController.clear();
      _descriptionController.clear();
    });
  }

  // Helper method to check if case is closed
  bool _isCaseClosed(Case caseItem) {
    return caseItem.status.toLowerCase() == 'closed';
  }

  // Helper method to check if case is ongoing
  bool _isCaseOngoing(Case caseItem) {
    return caseItem.status.toLowerCase() == 'ongoing';
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCases();
    });
  }

  @override
  void dispose() {
    _caseTypeController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Premium Glass Morphism Background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.blue.shade900.withOpacity(0.95),
                  Colors.purple.shade800.withOpacity(0.95),
                  Colors.deepPurple.shade900.withOpacity(0.95),
                ],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),

          // Animated Gradient Overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.white.withOpacity(0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Floating Gradient Orbs
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.purpleAccent.withOpacity(0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            right: -100,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.blueAccent.withOpacity(0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Ultra Premium App Bar
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue.shade800.withOpacity(0.95),
                        Colors.purple.shade700.withOpacity(0.95),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 25,
                        spreadRadius: -5,
                        offset: const Offset(0, 10),
                      ),
                    ],
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.white.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      // Glass Back Button
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.white.withOpacity(0.2),
                              Colors.white.withOpacity(0.1),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 15,
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: () {
                            if (_isEditing) {
                              _cancelEdit();
                            } else {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => userhome()));
                            }
                          },
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),

                      // Dynamic Title with Glow Effect
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ShaderMask(
                              shaderCallback: (bounds) => LinearGradient(
                                colors: [
                                  Colors.white,
                                  Colors.purpleAccent.shade100,
                                ],
                              ).createShader(bounds),
                              child: Text(
                                _isEditing ? "EDIT CASE" : "MY LEGAL CASES",
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                  letterSpacing: 0.8,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black54,
                                      blurRadius: 10,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              _isEditing ? "Refine case details" : "Manage your legal portfolio",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.white.withOpacity(0.9),
                                letterSpacing: 0.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 20),

                      // Premium Action Icons
                      if (!_isEditing)
                        Row(
                          children: [
                            // Refresh Button with Glow
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.white.withOpacity(0.2),
                                    Colors.white.withOpacity(0.1),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 1.5,
                                ),
                              ),
                              child: IconButton(
                                onPressed: _loadCases,
                                icon: const Icon(
                                  Icons.refresh_rounded,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),

                            // Premium Badge with Neon Glow
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.blueAccent.shade400,
                                    Colors.purpleAccent.shade400,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.blueAccent.withOpacity(0.6),
                                    blurRadius: 20,
                                    spreadRadius: 3,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.4),
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                Icons.gavel_rounded,
                                color: Colors.white,
                                size: 30,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),

                // Main Content Area with Glass Effect
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.98),
                      borderRadius: BorderRadius.circular(35),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 50,
                          spreadRadius: -15,
                          offset: const Offset(0, 25),
                        ),
                        BoxShadow(
                          color: Colors.white.withOpacity(0.1),
                          blurRadius: 30,
                          spreadRadius: 5,
                          offset: const Offset(0, -10),
                        ),
                      ],
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 2,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(35),
                      child: _isEditing ? _buildEditForm() : _buildCaseList(),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Premium Floating Action Button with Animation
          if (!_isEditing)
            Positioned(
              bottom: 30,
              right: 30,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.blueAccent,
                      Colors.purpleAccent,
                      Colors.pinkAccent,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withOpacity(0.6),
                      blurRadius: 25,
                      spreadRadius: 3,
                      offset: const Offset(0, 8),
                    ),
                  ],
                  border: Border.all(
                    color: Colors.white.withOpacity(0.4),
                    width: 2,
                  ),
                ),
                child: FloatingActionButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => addcase()));
                  },
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  child: const Icon(
                    Icons.add_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEditForm() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white,
            Colors.purple.shade50,
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            // Premium Edit Header
            Container(
              padding: const EdgeInsets.all(24),
              margin: const EdgeInsets.only(bottom: 30),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.blue.shade100.withOpacity(0.8),
                    Colors.purple.shade100.withOpacity(0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.blue.shade200, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.2),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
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
                      Icons.edit,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Edit Case Details',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: Colors.blue.shade900,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Update and refine your case information',
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Form with Premium Styling
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Case Type Field with Premium Design
                      Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.15),
                              blurRadius: 15,
                              spreadRadius: 2,
                              offset: const Offset(0, 5),
                            ),
                          ],
                          border: Border.all(color: Colors.blue.shade200, width: 2),
                        ),
                        child: TextFormField(
                          controller: _caseTypeController,
                          decoration: InputDecoration(
                            labelText: 'Case Type',
                            labelStyle: TextStyle(
                              color: Colors.blue.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                            border: InputBorder.none,
                            prefixIcon: Container(
                              margin: const EdgeInsets.only(right: 10),
                              child: Icon(Icons.category_rounded, color: Colors.blue),
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                          ),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter case type';
                            }
                            return null;
                          },
                        ),
                      ),

                      // Description Field with Premium Design
                      Container(
                        margin: const EdgeInsets.only(bottom: 30),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.purple.withOpacity(0.15),
                              blurRadius: 15,
                              spreadRadius: 2,
                              offset: const Offset(0, 5),
                            ),
                          ],
                          border: Border.all(color: Colors.purple.shade200, width: 2),
                        ),
                        child: TextFormField(
                          controller: _descriptionController,
                          decoration: InputDecoration(
                            labelText: 'Description',
                            labelStyle: TextStyle(
                              color: Colors.purple.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                            border: InputBorder.none,
                            prefixIcon: Container(
                              margin: const EdgeInsets.only(right: 10),
                              child: Icon(Icons.description_rounded, color: Colors.purple),
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                          ),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 4,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter description';
                            }
                            return null;
                          },
                        ),
                      ),

                      // Premium Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.green.shade600,
                                    Colors.green.shade800,
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.green.withOpacity(0.4),
                                    blurRadius: 15,
                                    spreadRadius: 2,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: ElevatedButton.icon(
                                onPressed: _updateCase,
                                icon: const Icon(Icons.check_circle_rounded, size: 22),
                                label: const Text(
                                  'UPDATE CASE',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 18),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.grey.shade600,
                                    Colors.grey.shade800,
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.4),
                                    blurRadius: 15,
                                    spreadRadius: 2,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: ElevatedButton.icon(
                                onPressed: _cancelEdit,
                                icon: const Icon(Icons.cancel_rounded, size: 22),
                                label: const Text(
                                  'CANCEL',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 18),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCaseList() {
    // Premium Loading State
    if (_isLoading) {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Colors.purple.shade50,
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Colors.blueAccent,
                      Colors.purpleAccent,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withOpacity(0.4),
                      blurRadius: 25,
                      spreadRadius: 3,
                    ),
                  ],
                ),
                child: const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  strokeWidth: 5,
                ),
              ),
              const SizedBox(height: 25),
              Text(
                "Loading Cases",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Colors.blue.shade800,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Fetching your legal cases...",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Premium Error State
    if (_hasError) {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Colors.red.shade50,
            ],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.red.shade100,
                        Colors.red.shade200,
                      ],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.error_outline_rounded,
                    size: 60,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  "Unable to Load Cases",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.red.shade800,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  _errorMessage,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 35),
                Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Colors.blueAccent,
                        Colors.purpleAccent,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blueAccent.withOpacity(0.4),
                        blurRadius: 15,
                        spreadRadius: 2,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ElevatedButton.icon(
                    onPressed: _loadCases,
                    icon: const Icon(Icons.refresh_rounded, size: 22),
                    label: const Text(
                      "TRY AGAIN",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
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

    // Premium Empty State
    if (_cases.isEmpty) {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Colors.purple.shade50,
            ],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue.shade100,
                        Colors.purple.shade100,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.2),
                        blurRadius: 25,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.folder_open_rounded,
                    size: 70,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  "No Cases Found",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: Colors.blue.shade800,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  "Start building your legal portfolio\nby adding your first case",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Premium Cases List
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white,
            Colors.purple.shade50,
          ],
        ),
      ),
      child: RefreshIndicator(
        onRefresh: _loadCases,
        color: Colors.purpleAccent,
        backgroundColor: Colors.white,
        child: ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: _cases.length,
          itemBuilder: (BuildContext context, int index) {
            final caseItem = _cases[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: _buildCaseCard(caseItem),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCaseCard(Case caseItem) {
    bool isClosed = _isCaseClosed(caseItem);
    bool isOngoing = _isCaseOngoing(caseItem);

    return Material(
      elevation: 10,
      borderRadius: BorderRadius.circular(25),
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              _getStatusColor(caseItem.status).withOpacity(0.1),
              Colors.white,
            ],
          ),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: _getStatusColor(caseItem.status).withOpacity(0.25),
              blurRadius: 25,
              spreadRadius: 3,
              offset: const Offset(0, 10),
            ),
          ],
          border: Border.all(
            color: _getStatusColor(caseItem.status).withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Stack(
          children: [
            // Status Ribbon
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      _getStatusColor(caseItem.status),
                      _getStatusColor(caseItem.status).withOpacity(0.8),
                    ],
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(15),
                    topRight: Radius.circular(23),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _getStatusColor(caseItem.status).withOpacity(0.5),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(
                      _getStatusIcon(caseItem.status),
                      color: Colors.white,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      caseItem.status.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),

                  // Case Details
                  _buildInfoRow(Icons.numbers_rounded, "Case ID:", caseItem.id),
                  _buildInfoRow(Icons.category_rounded, "Case Type:", caseItem.case_type),
                  _buildInfoRow(Icons.description_rounded, "Description:", caseItem.description),
                  _buildInfoRow(Icons.date_range_rounded, "Date Filed:", caseItem.date),

                  const SizedBox(height: 25),

                  // Action Buttons
                  if (isClosed)
                    _buildClosedCaseActions(caseItem)
                  else if (isOngoing)
                    _buildOngoingCaseActions(caseItem)
                  else
                    _buildActiveCaseActions(caseItem),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget for actions when case is closed
  Widget _buildClosedCaseActions(Case caseItem) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.red.shade50,
                Colors.red.shade100,
              ],
            ),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.red.shade200, width: 2),
          ),
          child: const Row(
            children: [
              Icon(Icons.lock_clock_rounded, color: Colors.red, size: 20),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  "This case has been officially closed and archived",
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildActionButton(
              "View Report",
              Icons.assessment_rounded,
              Colors.orange,
                  () async {
                final sh = await SharedPreferences.getInstance();
                await sh.setString("cid", caseItem.id);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => casemanagereport()),
                );
              },
            ),
            _buildActionButton(
              "Assigned Advocate",
              Icons.verified_user_rounded,
              Colors.purple,
                  () async {
                final sh = await SharedPreferences.getInstance();
                await sh.setString("cid", caseItem.id);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChoosenAdvocateApp()),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  // Widget for actions when case is ongoing
  Widget _buildOngoingCaseActions(Case caseItem) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _buildActionButton(
          "Edit Details",
          Icons.edit_note_rounded,
          Colors.blue,
              () => _startEdit(caseItem),
        ),
        _buildActionButton(
          "Delete Case",
          Icons.delete_forever_rounded,
          Colors.red,
              () => _showDeleteConfirmation(caseItem),
        ),
        _buildActionButton(
          "Mark Closed",
          Icons.lock_rounded,
          Colors.green,
              () => _showcloseConfirmation(caseItem),
        ),
        _buildActionButton(
          "View Report",
          Icons.bar_chart_rounded,
          Colors.orange,
              () async {
            final sh = await SharedPreferences.getInstance();
            await sh.setString("cid", caseItem.id);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => casemanagereport()),
            );
          },
        ),
        _buildActionButton(
          "Assigned Advocate",
          Icons.groups_rounded,
          Colors.purple,
              () async {
            final sh = await SharedPreferences.getInstance();
            await sh.setString("cid", caseItem.id);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ChoosenAdvocateApp()),
            );
          },
        ),
      ],
    );
  }

  // Widget for actions when case is active (default state)
  Widget _buildActiveCaseActions(Case caseItem) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _buildActionButton(
          "Edit Details",
          Icons.edit,
          Colors.blue,
              () => _startEdit(caseItem),
        ),
        _buildActionButton(
          "Delete Case",
          Icons.delete_sweep_rounded,
          Colors.red,
              () => _showDeleteConfirmation(caseItem),
        ),
        _buildActionButton(
          "Mark Closed",
          Icons.task_alt_rounded,
          Colors.green,
              () => _showcloseConfirmation(caseItem),
        ),
        _buildActionButton(
          "View Report",
          Icons.analytics_rounded,
          Colors.orange,
              () async {
            final sh = await SharedPreferences.getInstance();
            await sh.setString("cid", caseItem.id);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => casemanagereport()),
            );
          },
        ),
        _buildActionButton(
          "Send Request",
          Icons.send_and_archive_rounded,
          Colors.teal,
              () async {
            final sh = await SharedPreferences.getInstance();
            await sh.setString("cid", caseItem.id);
            await sh.setString("casetype", caseItem.case_type);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => viewrequestfromadvocate()),
            );
          },
        ),
        _buildActionButton(
          "Assigned Advocate",
          Icons.handshake_rounded,
          Colors.purple,
              () async {
            final sh = await SharedPreferences.getInstance();
            await sh.setString("cid", caseItem.id);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ChoosenAdvocateApp()),
            );
          },
        ),
      ],
    );
  }

  Widget _buildActionButton(String text, IconData icon, Color color, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 20, color: Colors.white),
        label: Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.3,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.blue.shade100,
                  Colors.purple.shade100,
                ],
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 20,
              color: Colors.blue.shade800,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey.shade700,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(Case caseItem) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white,
                  Colors.red.shade50,
                ],
              ),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 40,
                  spreadRadius: -10,
                  offset: const Offset(0, 20),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.red.shade100,
                          Colors.red.shade300,
                        ],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.withOpacity(0.4),
                          blurRadius: 20,
                          spreadRadius: 3,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.warning_amber_rounded,
                      size: 50,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Text(
                    "Confirm Deletion",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      color: Colors.red.shade800,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "This action cannot be undone.\nAre you sure you want to permanently delete this case?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.grey.shade500,
                                Colors.grey.shade700,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: ElevatedButton(
                            onPressed: () => Navigator.of(context).pop(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text(
                              "CANCEL",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.red.shade600,
                                Colors.red.shade800,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.red.withOpacity(0.4),
                                blurRadius: 15,
                                spreadRadius: 2,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                              _deleteCase(caseItem.id);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text(
                              "DELETE",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showcloseConfirmation(Case caseItem) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white,
                  Colors.indigo.shade50,
                ],
              ),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 40,
                  spreadRadius: -10,
                  offset: const Offset(0, 20),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.indigo.shade100,
                          Colors.indigo.shade300,
                        ],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.indigo.withOpacity(0.4),
                          blurRadius: 20,
                          spreadRadius: 3,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.lock_clock_rounded,
                      size: 50,
                      color: Colors.indigo,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Text(
                    "Close Case",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      color: Colors.indigo.shade800,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "Mark this case as officially closed.\nThis will archive the case and restrict further edits.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.grey.shade500,
                                Colors.grey.shade700,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: ElevatedButton(
                            onPressed: () => Navigator.of(context).pop(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text(
                              "CANCEL",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.indigo.shade600,
                                Colors.indigo.shade800,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.indigo.withOpacity(0.4),
                                blurRadius: 15,
                                spreadRadius: 2,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                              _closeCase(caseItem.id);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text(
                              "CLOSE CASE",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "active":
        return Colors.green;
      case "pending":
        return Colors.orange;
      case "closed":
        return Colors.red;
      case "ongoing":
        return Colors.blue;
      case "completed":
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case "active":
        return Icons.bolt_rounded;
      case "pending":
        return Icons.pending_actions_rounded;
      case "closed":
        return Icons.lock_rounded;
      case "ongoing":
        return Icons.timelapse_rounded;
      case "completed":
        return Icons.verified_rounded;
      default:
        return Icons.info_outline_rounded;
    }
  }
}

class Case {
  final String id;
  final String case_type;
  final String description;
  final String date;
  final String status;

  Case(this.id, this.case_type, this.description, this.date, this.status);
}