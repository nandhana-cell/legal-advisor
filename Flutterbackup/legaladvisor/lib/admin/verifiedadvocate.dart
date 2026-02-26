// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'adminhome.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// void main() {
//   runApp(const VerifiedAdvocateApp());
// }
//
// class VerifiedAdvocateApp extends StatelessWidget {
//   const VerifiedAdvocateApp({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Verified Advocates',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         scaffoldBackgroundColor: Colors.white,
//       ),
//       home: const VerifiedAdvocatesPage(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }
//
// class VerifiedAdvocatesPage extends StatefulWidget {
//   const VerifiedAdvocatesPage({Key? key}) : super(key: key);
//
//   @override
//   State<VerifiedAdvocatesPage> createState() => _VerifiedAdvocatesPageState();
// }
//
// class _VerifiedAdvocatesPageState extends State<VerifiedAdvocatesPage> {
//   // Constants
//   static const _appBarTitle = 'Verified Advocates';
//   static const _appBarSubtitle = 'Our trusted legal professionals';
//   static const _legalExcellenceTeam = 'Legal Excellence Team';
//   static const _professionalAdvocates = 'Professional Male & Female Advocates';
//   static const _loadingMessage = 'Loading Verified Advocates...';
//   static const _pleaseWaitMessage = 'Please wait while we fetch the data';
//   static const _noAdvocatesFound = 'No Advocates Found';
//   static const _noAdvocatesMessage = 'There are no verified advocates at the moment';
//
//   // API Endpoint
//   static const _apiEndpoint = "/view_accepted_advocate";
//
//   // Demo images for placeholders
//   static const List<String> _maleImages = [
//     "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80",
//     "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80",
//     "https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80",
//   ];
//
//   static const List<String> _femaleImages = [
//     "https://images.unsplash.com/photo-1494790108755-2616b612b786?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80",
//     "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80",
//     "https://images.unsplash.com/photo-1544005313-94ddf0286df2?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80",
//   ];
//
//   static const _headerImage = "https://images.unsplash.com/photo-1589829545856-d10d557cf95f?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80";
//   static const _emptyStateImage = "https://images.unsplash.com/photo-1579389083078-4e7018379f7e?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80";
//
//   String malecount = "0";
//   String femalecount = "0";
//   late Future<List<Advocate>> _advocatesFuture;
//
//   @override
//   void initState() {
//     super.initState();
//     _advocatesFuture = _fetchAdvocates();
//   }
//
//
//
//
//   // Fetch advocates from API
//   Future<List<Advocate>> _fetchAdvocates() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final ip = prefs.getString("ip");
//
//       if (ip == null || ip.isEmpty) {
//         print("IP address not set in SharedPreferences");
//         return [];
//       }
//
//       final response = await http.post(
//         Uri.parse("$ip$_apiEndpoint"),
//         body: {},
//         headers: {'Content-Type': 'application/x-www-form-urlencoded'},
//       );
//
//       if (response.statusCode == 200) {
//         final jsonData = json.decode(response.body);
//         print(jsonData);
//         final List<dynamic> data = jsonData["data"] ?? [];
//
//         setState(() {
//           malecount = jsonData["malecount"]?.toString() ?? "0";
//           femalecount = jsonData["femalecount"]?.toString() ?? "0";
//         });
//
//         return data.map<Advocate>((item) {
//           return Advocate(
//             id: item["id"]?.toString() ?? "",
//             name: item["name"]?.toString() ?? "",
//             email: item["email"]?.toString() ?? "",
//             phone: item["phone"]?.toString() ?? "",
//             qualification: item["qualification"]?.toString() ?? "",
//             experience: item["experience"]?.toString() ?? "",
//             photo: "$ip${item["photo"]?.toString() ?? ""}",
//             gender: item["gender"]?.toString() ?? "Male",
//             proof: "$ip${item["proof"]?.toString() ?? ""}",
//           );
//         }).toList();
//       } else {
//         print("Server error: ${response.statusCode}");
//         return [];
//       }
//     } catch (e) {
//       print("Error fetching advocates: $e");
//       return [];
//     }
//   }
//
//   // Get card color based on gender
//   Color _getCardColor(bool isMale) {
//     return isMale
//         ? Colors.blue.shade50
//         : Colors.pink.shade50;
//   }
//
//   // Get border color based on gender
//   Color _getBorderColor(bool isMale) {
//     return isMale
//         ? Colors.blue.shade200
//         : Colors.pink.shade200;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _buildBody(),
//     );
//   }
//
//   Widget _buildBody() {
//     return Stack(
//       children: [
//         // Background
//         _buildBackground(),
//
//         // Main Content
//         SafeArea(
//           child: Column(
//             children: [
//               // App Bar
//               _buildAppBar(),
//
//               // Content Container
//               Expanded(
//                 child: Container(
//                   margin: const EdgeInsets.all(16),
//                   decoration: _contentContainerDecoration(),
//                   child: Column(
//                     children: [
//                       // Header Section
//                       _buildHeaderSection(),
//
//                       // Stats Section
//                       _buildStatsSection(),
//
//                       // Advocates List
//                       Expanded(
//                         child: FutureBuilder<List<Advocate>>(
//                           future: _advocatesFuture,
//                           builder: (context, snapshot) {
//                             return _buildAdvocatesList(snapshot);
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
//
//   // Background Widget
//   Widget _buildBackground() {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [
//             Colors.blue,
//             Colors.purple,
//             Colors.deepPurple,
//           ],
//         ),
//       ),
//     );
//   }
//
//   // App Bar Widget
//   Widget _buildAppBar() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       child: Row(
//         children: [
//           // Back Button
//           _buildBackButton(),
//
//           const SizedBox(width: 16),
//
//           // Title Section
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   _appBarTitle,
//                   style: const TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   _appBarSubtitle,
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.white.withOpacity(0.8),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // Verified Icon
//           _buildVerifiedIcon(),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBackButton() {
//     return Container(
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.2),
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: IconButton(
//         onPressed: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => const adminhome()),
//           );
//         },
//         icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
//       ),
//     );
//   }
//
//   Widget _buildVerifiedIcon() {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Colors.blue, Colors.purple],
//         ),
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.blue.withOpacity(0.4),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: const Icon(Icons.verified_user, color: Colors.white, size: 28),
//     );
//   }
//
//   // Content Container Decoration
//   BoxDecoration _contentContainerDecoration() {
//     return BoxDecoration(
//       color: Colors.white.withOpacity(0.95),
//       borderRadius: BorderRadius.circular(25),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.3),
//           blurRadius: 30,
//           offset: const Offset(0, 10),
//         ),
//       ],
//     );
//   }
//
//   // Header Section Widget
//   Widget _buildHeaderSection() {
//     return Container(
//       height: 120,
//       decoration: BoxDecoration(
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(25),
//           topRight: Radius.circular(25),
//         ),
//         image: DecorationImage(
//           image: NetworkImage(_headerImage),
//           fit: BoxFit.cover,
//           colorFilter: ColorFilter.mode(
//             Colors.black.withOpacity(0.6),
//             BlendMode.darken,
//           ),
//         ),
//       ),
//       child: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               Colors.transparent,
//               Colors.blue.withOpacity(0.7),
//             ],
//           ),
//           borderRadius: const BorderRadius.only(
//             topLeft: Radius.circular(25),
//             topRight: Radius.circular(25),
//           ),
//         ),
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(Icons.gavel, color: Colors.white, size: 32),
//               const SizedBox(height: 8),
//               const Text(
//                 _legalExcellenceTeam,
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 _professionalAdvocates,
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: Colors.white.withOpacity(0.9),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // Stats Section Widget
//   Widget _buildStatsSection() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.blue.shade50, Colors.purple.shade50],
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           FutureBuilder<List<Advocate>>(
//             future: _advocatesFuture,
//             builder: (context, snapshot) {
//               final count = snapshot.hasData ? snapshot.data!.length : 0;
//               return _buildStatItem(Icons.people, 'Total', count.toString());
//             },
//           ),
//           _buildStatItem(Icons.man, 'Male', malecount),
//           _buildStatItem(Icons.woman, 'Female', femalecount),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildStatItem(IconData icon, String label, String value) {
//     return Column(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             shape: BoxShape.circle,
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.blue.shade200.withOpacity(0.3),
//                 blurRadius: 8,
//                 offset: const Offset(0, 2),
//               ),
//             ],
//           ),
//           child: Icon(icon, color: Colors.blue.shade700, size: 20),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           value,
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: Colors.blue.shade800,
//           ),
//         ),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 10,
//             color: Colors.grey.shade600,
//           ),
//         ),
//       ],
//     );
//   }
//
//   // Advocates List Widget
//   Widget _buildAdvocatesList(AsyncSnapshot<List<Advocate>> snapshot) {
//     if (snapshot.connectionState == ConnectionState.waiting) {
//       return _buildLoadingState();
//     } else if (snapshot.hasError || snapshot.data == null || snapshot.data!.isEmpty) {
//       return _buildEmptyState();
//     } else {
//       return ListView.builder(
//         itemCount: snapshot.data!.length,
//         padding: const EdgeInsets.all(16),
//         itemBuilder: (context, index) {
//           return _buildAdvocateCard(snapshot.data![index], index);
//         },
//       );
//     }
//   }
//
//   Widget _buildAdvocateCard(Advocate advocate, int index) {
//     final isMale = advocate.gender.toLowerCase() == "male";
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       decoration: BoxDecoration(
//         color: _getCardColor(isMale),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.shade300,
//             blurRadius: 15,
//             offset: const Offset(0, 6),
//           ),
//         ],
//         border: Border.all(
//           color: _getBorderColor(isMale),
//           width: 2,
//         ),
//       ),
//       child: Stack(
//         children: [
//           // Gender Badge
//           Positioned(
//             top: 12,
//             right: 12,
//             child: _buildGenderBadge(isMale),
//           ),
//
//           // Card Content
//           Padding(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               children: [
//                 // Profile Header
//                 _buildProfileHeader(advocate, isMale),
//                 const SizedBox(height: 20),
//
//                 // Contact Details
//                 _buildContactDetails(advocate, isMale),
//                 const SizedBox(height: 12),
//
//                 // Professional Details
//                 _buildProfessionalDetails(advocate, isMale),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildGenderBadge(bool isMale) {
//     return Container(
//       padding: const EdgeInsets.all(6),
//       decoration: BoxDecoration(
//         color: isMale ? Colors.blue.shade100 : Colors.pink.shade100,
//         shape: BoxShape.circle,
//         border: Border.all(
//           color: isMale ? Colors.blue.shade300 : Colors.pink.shade300,
//           width: 2,
//         ),
//       ),
//       child: Icon(
//         isMale ? Icons.man : Icons.woman,
//         color: isMale ? Colors.blue.shade700 : Colors.pink.shade700,
//         size: 16,
//       ),
//     );
//   }
//
//   Widget _buildProfileHeader(Advocate advocate, bool isMale) {
//     return Row(
//       children: [
//         // Profile Image
//         Container(
//           width: 70,
//           height: 70,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(15),
//             image: DecorationImage(
//               image: NetworkImage(advocate.photo),
//               fit: BoxFit.cover,
//
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: (isMale ? Colors.blue : Colors.pink).withOpacity(0.4),
//                 blurRadius: 10,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//             border: Border.all(
//               color: isMale ? Colors.blue.shade400 : Colors.pink.shade400,
//               width: 3,
//             ),
//           ),
//         ),
//
//         const SizedBox(width: 16),
//
//         // Profile Info
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 advocate.name,
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: isMale ? Colors.blue.shade800 : Colors.pink.shade800,
//                 ),
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 'ID: ${advocate.id}',
//                 style: TextStyle(
//                   fontSize: 12,
//                   color: Colors.grey.shade600,
//                 ),
//               ),
//               const SizedBox(height: 6),
//               _buildGenderTag(isMale),
//               const SizedBox(height: 6),
//               GestureDetector(onTap: () async {
//                 final Uri uri = Uri.parse(advocate.proof);
//                 if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
//                 throw Exception('Could not launch ${advocate.proof}');
//                 }
//
//               },child: Text("Proof"),)
//
//             ],
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildGenderTag(bool isMale) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: isMale
//               ? [Colors.blue.shade400, Colors.blue.shade600]
//               : [Colors.pink.shade400, Colors.pink.shade600],
//         ),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Icon(Icons.verified, color: Colors.white, size: 12),
//           const SizedBox(width: 4),
//           Text(
//             isMale ? 'Male Advocate' : 'Female Advocate',
//             style: const TextStyle(
//               fontSize: 10,
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildContactDetails(Advocate advocate, bool isMale) {
//     return Row(
//       children: [
//         Expanded(
//           child: _buildDetailItem(
//             Icons.phone,
//             'Contact',
//             advocate.phone,
//             isMale ? Colors.blue : Colors.purple,
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: _buildDetailItem(
//             Icons.email,
//             'Email',
//             advocate.email,
//             isMale ? Colors.blue : Colors.purple,
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildProfessionalDetails(Advocate advocate, bool isMale) {
//     return Row(
//       children: [
//         Expanded(
//           child: _buildDetailItem(
//             Icons.school,
//             'Qualification',
//             advocate.qualification,
//             Colors.orange,
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: _buildDetailItem(
//             Icons.work,
//             'Experience',
//             '${advocate.experience} years',
//             Colors.green,
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildDetailItem(IconData icon, String title, String value, Color color) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: color.withOpacity(0.2)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(icon, color: color, size: 16),
//               const SizedBox(width: 6),
//               Text(
//                 title,
//                 style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                   color: color,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 4),
//           Text(
//             _truncateText(value, 20),
//             style: const TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w500,
//               color: Colors.black87,
//             ),
//             maxLines: 2,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ],
//       ),
//     );
//   }
//
//   String _truncateText(String text, int maxLength) {
//     return text.length > maxLength
//         ? '${text.substring(0, maxLength)}...'
//         : text;
//   }
//
//   Widget _buildLoadingState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           CircularProgressIndicator(
//             valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade700),
//             strokeWidth: 3,
//           ),
//           const SizedBox(height: 20),
//           Text(
//             _loadingMessage,
//             style: TextStyle(
//               color: Colors.grey.shade600,
//               fontSize: 16,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             _pleaseWaitMessage,
//             style: TextStyle(
//               color: Colors.grey.shade500,
//               fontSize: 12,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildEmptyState() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.network(
//               _emptyStateImage,
//               width: 150,
//               height: 150,
//               fit: BoxFit.cover,
//               errorBuilder: (context, error, stackTrace) {
//                 return const Icon(Icons.person_search, size: 100, color: Colors.grey);
//               },
//             ),
//             const SizedBox(height: 20),
//             Text(
//               _noAdvocatesFound,
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.grey.shade600,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               _noAdvocatesMessage,
//               style: TextStyle(
//                 color: Colors.grey.shade500,
//                 fontSize: 14,
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // Data Model
// class Advocate {
//   final String id;
//   final String name;
//   final String email;
//   final String phone;
//   final String qualification;
//   final String experience;
//   final String photo;
//   final String gender;
//   final String proof;
//
//   const Advocate({
//     required this.id,
//     required this.name,
//     required this.email,
//     required this.phone,
//     required this.qualification,
//     required this.experience,
//     required this.photo,
//     required this.gender,
//     required this.proof,
//   });
// }










import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'adminhome.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const VerifiedAdvocateApp());
}

class VerifiedAdvocateApp extends StatelessWidget {
  const VerifiedAdvocateApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Verified Advocates',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const VerifiedAdvocatesPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class VerifiedAdvocatesPage extends StatefulWidget {
  const VerifiedAdvocatesPage({Key? key}) : super(key: key);

  @override
  State<VerifiedAdvocatesPage> createState() => _VerifiedAdvocatesPageState();
}

class _VerifiedAdvocatesPageState extends State<VerifiedAdvocatesPage> {
  // Constants
  static const _appBarTitle = 'Verified Advocates';
  static const _appBarSubtitle = 'Our trusted legal professionals';
  static const _legalExcellenceTeam = 'Legal Excellence Team';
  static const _professionalAdvocates = 'Professional Male & Female Advocates';
  static const _loadingMessage = 'Loading Verified Advocates...';
  static const _pleaseWaitMessage = 'Please wait while we fetch the data';
  static const _noAdvocatesFound = 'No Advocates Found';
  static const _noAdvocatesMessage = 'There are no verified advocates at the moment';

  // API Endpoint
  static const _apiEndpoint = "/view_accepted_advocate";

  // Demo images for placeholders
  static const List<String> _maleImages = [
    "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80",
    "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80",
    "https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80",
  ];

  static const List<String> _femaleImages = [
    "https://images.unsplash.com/photo-1494790108755-2616b612b786?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80",
    "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80",
    "https://images.unsplash.com/photo-1544005313-94ddf0286df2?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80",
  ];

  static const _headerImage = "https://images.unsplash.com/photo-1589829545856-d10d557cf95f?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80";
  static const _emptyStateImage = "https://images.unsplash.com/photo-1579389083078-4e7018379f7e?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80";

  String malecount = "0";
  String femalecount = "0";
  late Future<List<Advocate>> _advocatesFuture;

  @override
  void initState() {
    super.initState();
    _advocatesFuture = _fetchAdvocates();
  }

  // Fetch advocates from API
  Future<List<Advocate>> _fetchAdvocates() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final ip = prefs.getString("ip");

      if (ip == null || ip.isEmpty) {
        print("IP address not set in SharedPreferences");
        return [];
      }

      final response = await http.post(
        Uri.parse("$ip$_apiEndpoint"),
        body: {},
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        print(jsonData);
        final List<dynamic> data = jsonData["data"] ?? [];

        setState(() {
          malecount = jsonData["malecount"]?.toString() ?? "0";
          femalecount = jsonData["femalecount"]?.toString() ?? "0";
        });

        return data.map<Advocate>((item) {
          return Advocate(
            id: item["id"]?.toString() ?? "",
            name: item["name"]?.toString() ?? "",
            email: item["email"]?.toString() ?? "",
            phone: item["phone"]?.toString() ?? "",
            qualification: item["qualification"]?.toString() ?? "",
            experience: item["experience"]?.toString() ?? "",
            photo: "$ip${item["photo"]?.toString() ?? ""}",
            gender: item["gender"]?.toString() ?? "Male",
            proof: "$ip${item["proof"]?.toString() ?? ""}",
            category: item["category"].toString(),

          );
        }).toList();
      } else {
        print("Server error: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      print("Error fetching advocates: $e");
      return [];
    }
  }

  // Get card color based on gender
  Color _getCardColor(bool isMale) {
    return isMale
        ? Colors.blue.shade50
        : Colors.pink.shade50;
  }

  // Get border color based on gender
  Color _getBorderColor(bool isMale) {
    return isMale
        ? Colors.blue.shade200
        : Colors.pink.shade200;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Premium Background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.blue.shade900,
                  Colors.purple.shade800,
                  Colors.deepPurple.shade900,
                ],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),

          // Subtle Pattern Overlay
          Opacity(
            opacity: 0.03,
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/legal_pattern.png'),
                  repeat: ImageRepeat.repeat,
                ),
              ),
            ),
          ),

          // Main Content with Glass Morphism Effect
          SafeArea(
            child: Column(
              children: [
                // Premium App Bar
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue.shade800.withOpacity(0.9),
                        Colors.purple.shade800.withOpacity(0.9),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Back Button with Glass Effect
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const adminhome()),
                            );
                          },
                          icon: const Icon(Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Title with Better Typography
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              _appBarTitle,
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _appBarSubtitle,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Colors.white.withOpacity(0.85),
                                letterSpacing: 0.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Verified Badge with Glow Effect
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.blueAccent.shade400,
                              Colors.purpleAccent.shade400,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blueAccent.withOpacity(0.5),
                              blurRadius: 15,
                              spreadRadius: 2,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                            width: 1.5,
                          ),
                        ),
                        child: const Icon(
                          Icons.verified_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ],
                  ),
                ),

                // Main Content Area
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.97),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 40,
                          spreadRadius: -10,
                          offset: const Offset(0, 20),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Premium Header Section
                        Container(
                          height: 140,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(30),
                              topRight: Radius.circular(30),
                            ),
                            image: const DecorationImage(
                              image: NetworkImage(_headerImage),
                              fit: BoxFit.cover,
                            ),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.blue.shade900.withOpacity(0.8),
                              ],
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(30),
                                topRight: Radius.circular(30),
                              ),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.black.withOpacity(0.4),
                                  Colors.blue.shade900.withOpacity(0.7),
                                ],
                              ),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.gavel_rounded,
                                    color: Colors.white,
                                    size: 36,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black54,
                                        blurRadius: 10,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  const Text(
                                    _legalExcellenceTeam,
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    _professionalAdvocates,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.white.withOpacity(0.9),
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        // Statistics Card
                        Container(
                          margin: const EdgeInsets.all(20),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.blue.shade50,
                                Colors.purple.shade50,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ],
                            border: Border.all(
                              color: Colors.blue.shade100,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              FutureBuilder<List<Advocate>>(
                                future: _advocatesFuture,
                                builder: (context, snapshot) {
                                  final count = snapshot.hasData ? snapshot.data!.length : 0;
                                  return _buildStatItem(
                                    Icons.people_alt_rounded,
                                    'Total',
                                    count.toString(),
                                    Colors.blue.shade700,
                                  );
                                },
                              ),
                              _buildStatItem(
                                Icons.man_rounded,
                                'Male',
                                malecount,
                                Colors.blue.shade600,
                              ),
                              _buildStatItem(
                                Icons.woman_rounded,
                                'Female',
                                femalecount,
                                Colors.pink.shade600,
                              ),
                            ],
                          ),
                        ),

                        // Advocates List
                        Expanded(
                          child: FutureBuilder<List<Advocate>>(
                            future: _advocatesFuture,
                            builder: (context, snapshot) {
                              if (snapshot.connectionState == ConnectionState.waiting) {
                                return _buildLoadingState();
                              } else if (snapshot.hasError || snapshot.data == null || snapshot.data!.isEmpty) {
                                return _buildEmptyState();
                              } else {
                                return ListView.builder(
                                  itemCount: snapshot.data!.length,
                                  padding: const EdgeInsets.symmetric(horizontal: 20),
                                  physics: const BouncingScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 16),
                                      child: _buildAdvocateCard(snapshot.data![index], index),
                                    );
                                  },
                                );
                              }
                            },
                          ),
                        ),
                      ],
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

  Widget _buildStatItem(IconData icon, String label, String value, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 3),
              ),
            ],
            border: Border.all(
              color: color.withOpacity(0.2),
              width: 1.5,
            ),
          ),
          child: Icon(
            icon,
            color: color,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: Colors.grey.shade600,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildAdvocateCard(Advocate advocate, int index) {
    final isMale = advocate.gender.toLowerCase() == "male";

    return Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(20),
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isMale
                ? [
              Colors.blue.shade50,
              Colors.blue.shade100,
            ]
                : [
              Colors.pink.shade50,
              Colors.pink.shade100,
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: (isMale ? Colors.blue : Colors.pink).withOpacity(0.2),
              blurRadius: 20,
              spreadRadius: 2,
              offset: const Offset(0, 8),
            ),
          ],
          border: Border.all(
            color: (isMale ? Colors.blue : Colors.pink).withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: Stack(
          children: [
            // Gender Indicator
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: (isMale ? Colors.blue : Colors.pink).withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Icon(
                  isMale ? Icons.man_rounded : Icons.woman_rounded,
                  color: isMale ? Colors.blue.shade700 : Colors.pink.shade700,
                  size: 18,
                ),
              ),
            ),

            // Card Content
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Header
                  Row(
                    children: [
                      // Profile Image with Premium Border
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: (isMale ? Colors.blue : Colors.pink).withOpacity(0.5),
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: (isMale ? Colors.blue : Colors.pink).withOpacity(0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.network(
                            advocate.photo,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: (isMale ? Colors.blue : Colors.pink).withOpacity(0.1),
                                child: Icon(
                                  Icons.person_rounded,
                                  size: 40,
                                  color: (isMale ? Colors.blue : Colors.pink).withOpacity(0.5),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),

                      // Profile Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              advocate.name,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: isMale ? Colors.blue.shade900 : Colors.pink.shade900,
                                letterSpacing: 0.3,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'ID: ${advocate.id}',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: isMale
                                      ? [
                                    Colors.blue.shade500,
                                    Colors.blue.shade700,
                                  ]
                                      : [
                                    Colors.pink.shade500,
                                    Colors.pink.shade700,
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: (isMale ? Colors.blue : Colors.pink).withOpacity(0.4),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.verified_rounded,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    advocate.category,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      letterSpacing: 0.5,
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
                  const SizedBox(height: 24),

                  // Contact Information
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildContactDetail(
                            Icons.phone_rounded,
                            'Contact',
                            advocate.phone,
                            Colors.green.shade600,
                          ),
                        ),
                        Container(
                          height: 40,
                          width: 1,
                          color: Colors.grey.shade200,
                        ),
                        Expanded(
                          child: _buildContactDetail(
                            Icons.email_rounded,
                            'Email',
                            advocate.email,
                            Colors.purple.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Professional Information
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildProfessionalDetail(
                            Icons.school_rounded,
                            'Qualification',
                            advocate.qualification,
                            Colors.orange.shade600,
                          ),
                        ),
                        Container(
                          height: 40,
                          width: 1,
                          color: Colors.grey.shade200,
                        ),
                        Expanded(
                          child: _buildProfessionalDetail(
                            Icons.work_history_rounded,
                            'Experience',
                            '${advocate.experience} years',
                            Colors.teal.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Proof Section
                  GestureDetector(
                    onTap: () async {
                      final Uri uri = Uri.parse(advocate.proof);
                      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
                        throw Exception('Could not launch ${advocate.proof}');
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.blue.shade200,
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.description_rounded,
                            color: Colors.blue,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'View Legal Proof Document',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.blue.shade800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactDetail(IconData icon, String title, String value, Color color) {
    return Column(
      children: [
        Icon(
          icon,
          color: color,
          size: 20,
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: color,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildProfessionalDetail(IconData icon, String title, String value, Color color) {
    return Column(
      children: [
        Icon(
          icon,
          color: color,
          size: 20,
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: color,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 60,
            height: 60,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade700),
              strokeWidth: 4,
              backgroundColor: Colors.blue.shade100,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            _loadingMessage,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            _pleaseWaitMessage,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.shade100,
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Icon(
                Icons.person_search_rounded,
                size: 60,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 30),
            Text(
              _noAdvocatesFound,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.grey.shade700,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              _noAdvocatesMessage,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: Colors.grey.shade500,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// Data Model
class Advocate {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String qualification;
  final String experience;
  final String photo;
  final String gender;
  final String proof;
  final String category;

  const Advocate({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.qualification,
    required this.experience,
    required this.photo,
    required this.gender,
    required this.proof,
    required this.category,
  });
}