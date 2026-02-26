// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'advhome.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// void main(){
//   runApp(viewprofile());
// }
//
// class viewprofile extends StatelessWidget {
//   const viewprofile({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: viewprofilesub(),);
//   }
// }
//
// class viewprofilesub extends StatefulWidget {
//   const viewprofilesub({Key? key}) : super(key: key);
//
//   @override
//   State<viewprofilesub> createState() => _State();
// }
//
// class _State extends State<viewprofilesub> {
//   Future<List<Joke>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? ip = prefs.getString("ip");
//
//     if (ip == null) {
//       print("IP address not set in SharedPreferences");
//       return [];
//     }
//
//     try {
//       var response = await http.post(Uri.parse(ip + "/view_profileadvocate"),
//           body: {"aid":prefs.getString("aid")}
//
//       );
//       print(ip + "/view_profileadvocate");
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//
//         List<Joke> jokes = [];
//         for (var joke in jsonData["data"]) {
//           Joke newJoke = Joke(
//             joke["id"].toString(),
//             joke["name"].toString(),
//             joke["email"].toString(),
//             joke["phone"].toString(),
//             joke["qualification"].toString(),
//             joke["experience"].toString(),
//             joke["status"].toString(),
//           );
//           jokes.add(newJoke);
//         }
//         return jokes;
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
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor:Colors.brown,
//         title: Text("LOGIN"),
//         leading: IconButton(onPressed: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>advhome()));
//         }, icon: Icon(Icons.arrow_back)),
//       ),
//       body:
//
//
//       Container(
//
//         child:
//         FutureBuilder(
//           future: _getJokes(),
//           builder: (BuildContext context, AsyncSnapshot snapshot) {
// //              print("snapshot"+snapshot.toString());
//             if (snapshot.data == null) {
//               return Container(
//                 child: Center(
//                   child: Text("Loading..."),
//                 ),
//               );
//             } else {
//               return ListView.builder(
//                 itemCount: snapshot.data.length,
//                 itemBuilder: (BuildContext context, int index) {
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
//
//                             SizedBox(height: 10),
//                             _buildRow("id:", snapshot.data[index].id.toString()),
//                             _buildRow("name:", snapshot.data[index].name.toString()),
//                             _buildRow("email:", snapshot.data[index].email.toString()),
//                             _buildRow("phone:", snapshot.data[index].phone.toString()),
//                             _buildRow("qualification:", snapshot.data[index].qualification.toString()),
//                             _buildRow("experience:", snapshot.data[index].experience.toString()),
//                             _buildRow("status:", snapshot.data[index].status.toString()),
//
//
//
//
//
//
//                           ],
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               );
//
//
//             }
//           },
//
//
//         ),
//
//
//
//
//
//       ),
//
//     );
//   }
//   Widget _buildRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         children: [
//           SizedBox(
//             width: 100,
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           SizedBox(width: 5),
//           Flexible(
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
// }
//
//
//
//
// class Joke {
//   final String id;
//   final String name;
//   final String email;
//   final String phone;
//   final String qualification;
//   final String experience;
//   final String status;
//
//   Joke( this.id, this.name, this.email, this.phone, this.qualification, this.experience, this.status );
// //  print("hiiiii");
// }
//
//
//
//
//
//




// import 'dart:convert';
// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/advocate/update.dart';
// import 'advhome.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// void main(){
//   runApp(viewprofile());
// }
//
// class viewprofile extends StatelessWidget {
//   const viewprofile({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: viewprofilesub(),
//       theme: ThemeData(
//         fontFamily: 'Inter',
//       ),
//     );
//   }
// }
//
// class viewprofilesub extends StatefulWidget {
//   const viewprofilesub({Key? key}) : super(key: key);
//
//   @override
//   State<viewprofilesub> createState() => _State();
// }
//
// class _State extends State<viewprofilesub> {
//   Future<List<Joke>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? ip = prefs.getString("ip");
//
//     if (ip == null) {
//       print("IP address not set in SharedPreferences");
//       return [];
//     }
//
//     try {
//       var response = await http.post(Uri.parse(ip + "/view_profileadvocate"),
//           body: {"aid":prefs.getString("aid")}
//       );
//       print(ip + "/view_profileadvocate");
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//
//         List<Joke> jokes = [];
//         for (var joke in jsonData["data"]) {
//           Joke newJoke = Joke(
//             joke["id"].toString(),
//             joke["name"].toString(),
//             joke["email"].toString(),
//             joke["phone"].toString(),
//             joke["qualification"].toString(),
//             joke["experience"].toString(),
//             joke["status"].toString(),
//             ip+joke["photo"].toString(),
//             joke["gender"].toString(),
//             ip+joke["proof"].toString(),
//             joke["category"].toString(),
//           );
//           jokes.add(newJoke);
//         }
//         return jokes;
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
//   final Random _random = Random();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           // Background with gradient theme
//           Container(
//             width: double.infinity,
//             height: double.infinity,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [
//                   Colors.blue.shade800,
//                   Colors.purple.shade800,
//                   Colors.deepPurple.shade900,
//                 ],
//               ),
//             ),
//           ),
//
//           // Background Pattern
//           Positioned(
//             top: -50,
//             right: -50,
//             child: Container(
//               width: 200,
//               height: 200,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.white.withOpacity(0.05),
//               ),
//             ),
//           ),
//           Positioned(
//             bottom: -80,
//             left: -80,
//             child: Container(
//               width: 250,
//               height: 250,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.white.withOpacity(0.05),
//               ),
//             ),
//           ),
//
//           // Floating Particles
//           ..._buildFloatingParticles(),
//
//           SafeArea(
//             child: Column(
//               children: [
//                 // Header
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//                   child: Row(
//                     children: [
//                       Container(
//                         width: 48,
//                         height: 48,
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.2),
//                           borderRadius: BorderRadius.circular(12),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               blurRadius: 10,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: IconButton(
//                           onPressed: () {
//                             Navigator.push(context, MaterialPageRoute(builder: (context)=>advhome()));
//                           },
//                           icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
//                           padding: EdgeInsets.zero,
//                         ),
//                       ),
//                       const SizedBox(width: 16),
//                       const Expanded(
//                         child: Text(
//                           'My Profile',
//                           style: TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                             letterSpacing: 0.5,
//                           ),
//                         ),
//                       ),
//                       Container(
//                         width: 48,
//                         height: 48,
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [Colors.blue.shade400, Colors.purple.shade400],
//                           ),
//                           borderRadius: BorderRadius.circular(12),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.blue.shade300.withOpacity(0.4),
//                               blurRadius: 10,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: const Icon(Icons.person_rounded, color: Colors.white, size: 24),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 // Content
//                 Expanded(
//                   child: Container(
//                     margin: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(25),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.3),
//                           blurRadius: 30,
//                           offset: const Offset(0, 10),
//                         ),
//                       ],
//                     ),
//                     child: FutureBuilder(
//                       future: _getJokes(),
//                       builder: (BuildContext context, AsyncSnapshot snapshot) {
//                         if (snapshot.data == null) {
//                           return Center(
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 CircularProgressIndicator(
//                                   valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade600),
//                                   strokeWidth: 3,
//                                 ),
//                                 const SizedBox(height: 20),
//                                 Text(
//                                   "Loading Profile...",
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     color: Colors.blue.shade700,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           );
//                         } else if (snapshot.data.isEmpty) {
//                           return Center(
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(
//                                   Icons.person_off_outlined,
//                                   size: 80,
//                                   color: Colors.blue.shade300,
//                                 ),
//                                 const SizedBox(height: 16),
//                                 Text(
//                                   "No Profile Found",
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     color: Colors.blue.shade600,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Text(
//                                   "Profile information is not available",
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.grey.shade600,
//                                   ),
//                                   textAlign: TextAlign.center,
//                                 ),
//                               ],
//                             ),
//                           );
//                         } else {
//                           return ListView.builder(
//                             padding: const EdgeInsets.all(16),
//                             itemCount: snapshot.data.length,
//                             itemBuilder: (BuildContext context, int index) {
//                               return Container(
//                                 margin: const EdgeInsets.only(bottom: 16),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(20),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Colors.blue.withOpacity(0.15),
//                                       blurRadius: 20,
//                                       offset: const Offset(0, 8),
//                                       spreadRadius: 1,
//                                     ),
//                                   ],
//                                 ),
//                                 child: Card(
//                                   elevation: 0,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(20),
//                                   ),
//                                   child: Container(
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(20),
//                                       gradient: LinearGradient(
//                                         begin: Alignment.topLeft,
//                                         end: Alignment.bottomRight,
//                                         colors: [
//                                           Colors.white,
//                                           Colors.blue.shade50,
//                                         ],
//                                       ),
//                                       border: Border.all(
//                                         color: Colors.blue.withOpacity(0.1),
//                                         width: 1,
//                                       ),
//                                     ),
//                                     child: Padding(
//                                       padding: const EdgeInsets.all(24.0),
//                                       child: Column(
//                                         children: [
//                                           // Profile Header
//                                           Container(
//                                             padding: const EdgeInsets.all(16),
//                                             decoration: BoxDecoration(
//                                               color: Colors.white,
//                                               borderRadius: BorderRadius.circular(15),
//                                               boxShadow: [
//                                                 BoxShadow(
//                                                   color: Colors.blue.withOpacity(0.1),
//                                                   blurRadius: 10,
//                                                   offset: const Offset(0, 4),
//                                                 ),
//                                               ],
//                                             ),
//                                             child: Row(
//                                               children: [
//                                                 Container(
//                                                   width: 70,
//                                                   height: 70,
//                                                   decoration: BoxDecoration(
//                                                     gradient: LinearGradient(
//                                                       colors: [Colors.blue.shade400, Colors.purple.shade400],
//                                                     ),
//                                                     shape: BoxShape.circle,
//                                                     boxShadow: [
//                                                       BoxShadow(
//                                                         color: Colors.blue.withOpacity(0.3),
//                                                         blurRadius: 10,
//                                                         offset: const Offset(0, 4),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   child: const Icon(
//                                                     Icons.person,
//                                                     size: 35,
//                                                     color: Colors.white,
//                                                   ),
//                                                 ),
//                                                 const SizedBox(width: 16),
//                                                 Expanded(
//                                                   child: Column(
//                                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                                     children: [
//                                                       Text(
//                                                         snapshot.data[index].name,
//                                                         style: TextStyle(
//                                                           fontSize: 20,
//                                                           fontWeight: FontWeight.w700,
//                                                           color: Colors.blue.shade900,
//                                                         ),
//                                                       ),
//                                                       const SizedBox(height: 4),
//                                                       Container(
//                                                         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//                                                         decoration: BoxDecoration(
//                                                           color: _getStatusColor(snapshot.data[index].status.toString()).withOpacity(0.1),
//                                                           borderRadius: BorderRadius.circular(15),
//                                                           border: Border.all(
//                                                             color: _getStatusColor(snapshot.data[index].status.toString()).withOpacity(0.3),
//                                                             width: 1.5,
//                                                           ),
//                                                         ),
//                                                         child: Row(
//                                                           mainAxisSize: MainAxisSize.min,
//                                                           children: [
//                                                             Container(
//                                                               width: 8,
//                                                               height: 8,
//                                                               decoration: BoxDecoration(
//                                                                 color: _getStatusColor(snapshot.data[index].status.toString()),
//                                                                 shape: BoxShape.circle,
//                                                               ),
//                                                             ),
//                                                             const SizedBox(width: 6),
//                                                             Text(
//                                                               snapshot.data[index].status.toString().toUpperCase(),
//                                                               style: TextStyle(
//                                                                 color: _getStatusColor(snapshot.data[index].status.toString()),
//                                                                 fontWeight: FontWeight.w700,
//                                                                 fontSize: 10,
//                                                                 letterSpacing: 0.5,
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                           const SizedBox(height: 20),
//
//                                           // Profile Details Section
//                                           Container(
//                                             padding: const EdgeInsets.all(16),
//                                             decoration: BoxDecoration(
//                                               color: Colors.white,
//                                               borderRadius: BorderRadius.circular(15),
//                                               border: Border.all(color: Colors.grey.shade100),
//                                             ),
//                                             child: Column(
//                                               children: [
//                                                 _buildEnhancedRow("ID", Icons.confirmation_number_outlined, snapshot.data[index].id.toString()),
//                                                 _buildDivider(),
//                                                 _buildEnhancedRow("Email", Icons.email_outlined, snapshot.data[index].email.toString()),
//                                                 _buildDivider(),
//                                                 _buildEnhancedRow("Phone", Icons.phone_iphone_outlined, snapshot.data[index].phone.toString()),
//                                                 _buildDivider(),
//                                                 _buildEnhancedRow("Qualification", Icons.school_outlined, snapshot.data[index].qualification.toString()),
//                                                 _buildDivider(),
//                                                 _buildEnhancedRow("Experience", Icons.work_history_outlined, "${snapshot.data[index].experience.toString()} years"),
//                                                 _buildDivider(),
//                                                 _buildEnhancedRow("category", Icons.local_police_outlined, "${snapshot.data[index].category.toString()} "),
//                                                 ElevatedButton(onPressed: (){
//                                                   Navigator.push(context, MaterialPageRoute(builder: (context)=>updatesub(
//                                                     id:snapshot.data[index].id.toString(),
//                                                     email:snapshot.data[index].email.toString(),
//                                                     phone:snapshot.data[index].phone.toString(),
//                                                     qualification:snapshot.data[index].qualification.toString(),
//                                                     experience:snapshot.data[index].experience.toString(),
//                                                     category:snapshot.data[index].category.toString(),
//                                                     name:snapshot.data[index].name.toString(),
//                                                     gender:snapshot.data[index].gender.toString(),
//
//                                                   )));
//
//                                                 }, child: Text("Update"))
//                                               ],
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             },
//                           );
//                         }
//                       },
//                     ),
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
//   Widget _buildEnhancedRow(String label, IconData icon, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: 36,
//             height: 36,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Colors.blue.shade100,
//                   Colors.blue.shade200,
//                 ],
//               ),
//               borderRadius: BorderRadius.circular(10),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.blue.withOpacity(0.1),
//                   blurRadius: 4,
//                   offset: const Offset(0, 2),
//                 ),
//               ],
//             ),
//             child: Icon(icon, size: 18, color: Colors.blue.shade800),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   label.toUpperCase(),
//                   style: TextStyle(
//                     fontSize: 10,
//                     color: Colors.grey.shade600,
//                     fontWeight: FontWeight.w600,
//                     letterSpacing: 0.5,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   value.isNotEmpty ? value : "Not provided",
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.grey.shade900,
//                     fontWeight: FontWeight.w600,
//                     height: 1.4,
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
//   Widget _buildDivider() {
//     return Divider(
//       height: 1,
//       thickness: 1,
//       color: Colors.grey.shade100,
//     );
//   }
//
//   Widget _buildRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         children: [
//           SizedBox(
//             width: 100,
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           SizedBox(width: 5),
//           Flexible(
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
//       case 'active':
//       case 'accepted':
//       case 'verified':
//         return Colors.green;
//       case 'pending':
//         return Colors.orange;
//       case 'rejected':
//       case 'inactive':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }
//
//   List<Widget> _buildFloatingParticles() {
//     return List.generate(15, (index) {
//       return Positioned(
//         left: MediaQuery.of(context).size.width * (0.02 + _random.nextDouble() * 0.9),
//         top: 40 + _random.nextDouble() * MediaQuery.of(context).size.height * 0.7,
//         child: Container(
//           width: 2 + _random.nextDouble() * 4,
//           height: 2 + _random.nextDouble() * 4,
//           decoration: BoxDecoration(
//             color: Colors.white.withOpacity(0.05 + _random.nextDouble() * 0.1),
//             shape: BoxShape.circle,
//           ),
//         ),
//       );
//     });
//   }
// }
//
// class Joke {
//   final String id;
//   final String name;
//   final String email;
//   final String phone;
//   final String qualification;
//   final String experience;
//   final String status;
//   final String photo;
//   final String gender;
//   final String proof;
//   final String category;
//
//   Joke(this.id, this.name, this.email, this.phone, this.qualification, this.experience, this.status, this.photo, this.gender, this.proof, this.category);
// }














import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:legaladvisor/advocate/update.dart';
import 'advhome.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

void main(){
  runApp(viewprofile());
}

class viewprofile extends StatelessWidget {
  const viewprofile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: viewprofilesub(),
      theme: ThemeData(
        fontFamily: 'Inter',
      ),
    );
  }
}

class viewprofilesub extends StatefulWidget {
  const viewprofilesub({Key? key}) : super(key: key);

  @override
  State<viewprofilesub> createState() => _State();
}

class _State extends State<viewprofilesub> {
  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");

    if (ip == null) {
      print("IP address not set in SharedPreferences");
      return [];
    }

    try {
      var response = await http.post(Uri.parse(ip + "/view_profileadvocate"),
          body: {"aid":prefs.getString("aid")}
      );
      print(ip + "/view_profileadvocate");

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);

        List<Joke> jokes = [];
        for (var joke in jsonData["data"]) {
          Joke newJoke = Joke(
            joke["id"].toString(),
            joke["name"].toString(),
            joke["email"].toString(),
            joke["phone"].toString(),
            joke["qualification"].toString(),
            joke["experience"].toString(),
            joke["status"].toString(),
            ip+joke["photo"].toString(),
            joke["gender"].toString(),
            ip+joke["proof"].toString(),
            joke["category"].toString(),
          );
          jokes.add(newJoke);
        }
        return jokes;
      } else {
        print("Server error: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      print("Error fetching data: $e");
      return [];
    }
  }

  final Random _random = Random();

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
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.blue.shade900,
                  Colors.blue.shade800,
                  Colors.purple.shade800,
                  Colors.deepPurple.shade900,
                ],
                stops: [0.0, 0.4, 0.7, 1.0],
              ),
            ),
          ),

          // Background Pattern
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.08),
                    Colors.transparent,
                  ],
                  stops: [0.0, 0.7],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -120,
            left: -120,
            child: Container(
              width: 350,
              height: 350,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.purple.withOpacity(0.07),
                    Colors.transparent,
                  ],
                  stops: [0.0, 0.7],
                ),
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
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue.shade800.withOpacity(0.9),
                        Colors.purple.shade800.withOpacity(0.8),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 20,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.white.withOpacity(0.25),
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
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 15,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>advhome()));
                          },
                          icon: const Icon(Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                      const SizedBox(width: 18),
                      const Expanded(
                        child: Text(
                          'Advocate Profile',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 0.6,
                            shadows: [
                              Shadow(
                                blurRadius: 4,
                                color: Colors.black26,
                                offset: Offset(1, 1),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.blue.shade500,
                              Colors.purple.shade500,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.shade400.withOpacity(0.5),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                            width: 1.5,
                          ),
                        ),
                        child: const Icon(
                          Icons.account_circle_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                    ],
                  ),
                ),

                // Content
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 35,
                          spreadRadius: -5,
                          offset: const Offset(0, 15),
                        ),
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.15),
                          blurRadius: 25,
                          spreadRadius: -3,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: FutureBuilder(
                        future: _getJokes(),
                        builder: (BuildContext context, AsyncSnapshot snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 80,
                                    height: 80,
                                    padding: const EdgeInsets.all(18),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.blue.shade100,
                                          Colors.blue.shade300,
                                        ],
                                      ),
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.blue.withOpacity(0.3),
                                          blurRadius: 20,
                                          offset: const Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade800),
                                      strokeWidth: 3.5,
                                    ),
                                  ),
                                  const SizedBox(height: 25),
                                  Text(
                                    "Loading Profile Information",
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.blue.shade800,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "Please wait while we fetch your details",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.blue.shade600,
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
                                  Container(
                                    width: 120,
                                    height: 120,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.blue.shade100,
                                          Colors.blue.shade300,
                                        ],
                                      ),
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.blue.withOpacity(0.3),
                                          blurRadius: 20,
                                          offset: const Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    child: Icon(
                                      Icons.person_search_rounded,
                                      size: 55,
                                      color: Colors.blue.shade700,
                                    ),
                                  ),
                                  const SizedBox(height: 25),
                                  Text(
                                    "Profile Not Found",
                                    style: TextStyle(
                                      fontSize: 22,
                                      color: Colors.blue.shade800,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 40),
                                    child: Text(
                                      "Profile information is not available. Please contact support.",
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.grey.shade600,
                                        height: 1.5,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          } else {
                            return ListView.builder(
                              padding: const EdgeInsets.all(20),
                              itemCount: snapshot.data.length,
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 20),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.blue.withOpacity(0.2),
                                        blurRadius: 25,
                                        offset: const Offset(0, 10),
                                        spreadRadius: 1,
                                      ),
                                    ],
                                  ),
                                  child: Card(
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25),
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            Colors.white,
                                            Colors.blue.shade50,
                                            Colors.purple.shade50,
                                          ],
                                        ),
                                        border: Border.all(
                                          color: Colors.blue.withOpacity(0.15),
                                          width: 1.5,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(24.0),
                                        child: Column(
                                          children: [
                                            // Profile Header with Photo
                                            Container(
                                              padding: const EdgeInsets.all(18),
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    Colors.white,
                                                    Colors.blue.shade50,
                                                  ],
                                                ),
                                                borderRadius: BorderRadius.circular(20),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.blue.withOpacity(0.15),
                                                    blurRadius: 15,
                                                    offset: const Offset(0, 6),
                                                  ),
                                                ],
                                                border: Border.all(
                                                  color: Colors.blue.withOpacity(0.2),
                                                  width: 1.5,
                                                ),
                                              ),
                                              child: Row(
                                                children: [
                                                  // Profile Photo Container
                                                  Container(
                                                    width: 85,
                                                    height: 85,
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(20),
                                                      border: Border.all(
                                                        color: Colors.white,
                                                        width: 3,
                                                      ),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.blue.withOpacity(0.3),
                                                          blurRadius: 15,
                                                          offset: const Offset(0, 6),
                                                        ),
                                                      ],
                                                    ),
                                                    child: ClipRRect(
                                                      borderRadius: BorderRadius.circular(17),
                                                      child: snapshot.data[index].photo.contains("null") ||
                                                          snapshot.data[index].photo.isEmpty
                                                          ? Container(
                                                        decoration: BoxDecoration(
                                                          gradient: LinearGradient(
                                                            colors: [
                                                              Colors.blue.shade600,
                                                              Colors.purple.shade600,
                                                            ],
                                                            begin: Alignment.topLeft,
                                                            end: Alignment.bottomRight,
                                                          ),
                                                        ),
                                                        child: Icon(
                                                          Icons.person_rounded,
                                                          size: 40,
                                                          color: Colors.white,
                                                        ),
                                                      )
                                                          : Image.network(
                                                        snapshot.data[index].photo,
                                                        fit: BoxFit.cover,
                                                        errorBuilder: (context, error, stackTrace) {
                                                          return Container(
                                                            decoration: BoxDecoration(
                                                              gradient: LinearGradient(
                                                                colors: [
                                                                  Colors.blue.shade600,
                                                                  Colors.purple.shade600,
                                                                ],
                                                              ),
                                                            ),
                                                            child: Icon(
                                                              Icons.person_rounded,
                                                              size: 40,
                                                              color: Colors.white,
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 20),
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          snapshot.data[index].name,
                                                          style: TextStyle(
                                                            fontSize: 22,
                                                            fontWeight: FontWeight.bold,
                                                            color: Colors.blue.shade900,
                                                            letterSpacing: 0.3,
                                                          ),
                                                        ),
                                                        const SizedBox(height: 6),
                                                        Text(
                                                          snapshot.data[index].email,
                                                          style: TextStyle(
                                                            fontSize: 14,
                                                            color: Colors.grey.shade700,
                                                            fontWeight: FontWeight.w500,
                                                          ),
                                                        ),
                                                        const SizedBox(height: 8),
                                                        Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                                          decoration: BoxDecoration(
                                                            gradient: LinearGradient(
                                                              colors: [
                                                                _getStatusColor(snapshot.data[index].status.toString()).withOpacity(0.1),
                                                                _getStatusColor(snapshot.data[index].status.toString()).withOpacity(0.2),
                                                              ],
                                                            ),
                                                            borderRadius: BorderRadius.circular(20),
                                                            border: Border.all(
                                                              color: _getStatusColor(snapshot.data[index].status.toString()).withOpacity(0.4),
                                                              width: 2,
                                                            ),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize: MainAxisSize.min,
                                                            children: [
                                                              Container(
                                                                width: 10,
                                                                height: 10,
                                                                decoration: BoxDecoration(
                                                                  color: _getStatusColor(snapshot.data[index].status.toString()),
                                                                  shape: BoxShape.circle,
                                                                  boxShadow: [
                                                                    BoxShadow(
                                                                      color: _getStatusColor(snapshot.data[index].status.toString()).withOpacity(0.5),
                                                                      blurRadius: 4,
                                                                      offset: const Offset(0, 2),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              const SizedBox(width: 8),
                                                              Text(
                                                                snapshot.data[index].status.toString().toUpperCase(),
                                                                style: TextStyle(
                                                                  color: _getStatusColor(snapshot.data[index].status.toString()),
                                                                  fontWeight: FontWeight.bold,
                                                                  fontSize: 11,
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
                                            ),
                                            const SizedBox(height: 25),

                                            // Profile Details Section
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
                                                  _buildEnhancedRow("Advocate ID", Icons.badge_rounded, snapshot.data[index].id.toString()),
                                                  _buildDivider(),
                                                  _buildEnhancedRow("Phone Number", Icons.phone_android_rounded, snapshot.data[index].phone.toString()),
                                                  _buildDivider(),
                                                  _buildEnhancedRow("Qualification", Icons.school_rounded, snapshot.data[index].qualification.toString()),
                                                  _buildDivider(),
                                                  _buildEnhancedRow("Experience", Icons.work_history_rounded, "${snapshot.data[index].experience.toString()} years"),
                                                  _buildDivider(),
                                                  _buildEnhancedRow("Specialization", Icons.category_rounded, "${snapshot.data[index].category.toString()}"),
                                                  _buildDivider(),
                                                  _buildEnhancedRow("Gender", Icons.person_outline_rounded, "${snapshot.data[index].gender.toString()}"),

                                                  // Proof Document Section
                                                  const SizedBox(height: 20),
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
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              Icons.verified_user_rounded,
                                                              color: Colors.blue.shade700,
                                                              size: 22,
                                                            ),
                                                            const SizedBox(width: 10),
                                                            Text(
                                                              "Verification Document",
                                                              style: TextStyle(
                                                                fontSize: 16,
                                                                fontWeight: FontWeight.bold,
                                                                color: Colors.blue.shade800,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        const SizedBox(height: 12),
                                                        InkWell(
                                                          onTap: () {
                                                            if (snapshot.data[index].proof.isNotEmpty &&
                                                                !snapshot.data[index].proof.contains("null")) {
                                                              _showImageDialog(context, snapshot.data[index].proof);
                                                            }
                                                          },
                                                          child: Container(
                                                            padding: const EdgeInsets.all(12),
                                                            decoration: BoxDecoration(
                                                              color: Colors.white,
                                                              borderRadius: BorderRadius.circular(12),
                                                              border: Border.all(
                                                                color: Colors.blue.shade200,
                                                              ),
                                                              boxShadow: [
                                                                BoxShadow(
                                                                  color: Colors.blue.withOpacity(0.1),
                                                                  blurRadius: 8,
                                                                  offset: const Offset(0, 4),
                                                                ),
                                                              ],
                                                            ),
                                                            child: Row(
                                                              children: [
                                                                Icon(
                                                                  Icons.document_scanner_rounded,
                                                                  color: Colors.blue.shade600,
                                                                  size: 28,
                                                                ),
                                                                const SizedBox(width: 12),
                                                                Expanded(
                                                                  child: Column(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    children: [
                                                                      Text(
                                                                        "View Proof Document",
                                                                        style: TextStyle(
                                                                          fontSize: 14,
                                                                          fontWeight: FontWeight.w600,
                                                                          color: Colors.blue.shade800,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        snapshot.data[index].proof.isNotEmpty &&
                                                                            !snapshot.data[index].proof.contains("null")
                                                                            ? "Click to view"
                                                                            : "No document uploaded",
                                                                        style: TextStyle(
                                                                          fontSize: 12,
                                                                          color: Colors.grey.shade600,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                Icon(
                                                                  Icons.arrow_forward_ios_rounded,
                                                                  color: Colors.blue.shade600,
                                                                  size: 18,
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),

                                                  const SizedBox(height: 30),

                                                  // Update Button
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(15),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.blue.withOpacity(0.3),
                                                          blurRadius: 15,
                                                          offset: const Offset(0, 6),
                                                        ),
                                                      ],
                                                    ),
                                                    child: ElevatedButton(
                                                      onPressed: () {
                                                        Navigator.push(
                                                            context,
                                                            MaterialPageRoute(builder: (context)=> updatesub(
                                                              id: snapshot.data[index].id.toString(),
                                                              email: snapshot.data[index].email.toString(),
                                                              phone: snapshot.data[index].phone.toString(),
                                                              qualification: snapshot.data[index].qualification.toString(),
                                                              experience: snapshot.data[index].experience.toString(),
                                                              category: snapshot.data[index].category.toString(),
                                                              name: snapshot.data[index].name.toString(),
                                                              gender: snapshot.data[index].gender.toString(),
                                                            ))
                                                        );
                                                      },
                                                      style: ElevatedButton.styleFrom(
                                                        backgroundColor: Colors.blue.shade700,
                                                        foregroundColor: Colors.white,
                                                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius: BorderRadius.circular(15),
                                                        ),
                                                        elevation: 0,
                                                        shadowColor: Colors.transparent,
                                                      ),
                                                      child: const Row(
                                                        mainAxisSize: MainAxisSize.min,
                                                        children: [
                                                          Icon(Icons.edit_rounded, size: 20),
                                                          SizedBox(width: 10),
                                                          Text(
                                                            "UPDATE PROFILE",
                                                            style: TextStyle(
                                                              fontSize: 16,
                                                              fontWeight: FontWeight.w700,
                                                              letterSpacing: 0.5,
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showImageDialog(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 25,
                      spreadRadius: 2,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: double.infinity,
                        height: 400,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.blue.shade100,
                              Colors.purple.shade100,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline_rounded,
                              size: 60,
                              color: Colors.blue.shade700,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              "Unable to load image",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.blue.shade800,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withOpacity(0.5),
                  ),
                  child: IconButton(
                    icon: Icon(Icons.close, color: Colors.white, size: 24),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEnhancedRow(String label, IconData icon, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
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
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.15),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
              border: Border.all(
                color: Colors.blue.shade300.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Icon(icon, size: 20, color: Colors.blue.shade800),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value.isNotEmpty ? value : "Not provided",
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

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Divider(
        height: 1,
        thickness: 1,
        color: Colors.grey.shade200,
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            SizedBox(
              width: 100,
              child: Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(width: 5),
            Flexible(
              child: Text(
                value,
                style: TextStyle(
                  color: Colors.grey.shade800,
                ),
              ),
            ),
          ],
        )
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'active':
      case 'accepted':
      case 'verified':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'rejected':
      case 'inactive':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  List<Widget> _buildFloatingParticles() {
    return List.generate(25, (index) {
      final size = 2 + _random.nextDouble() * 5;
      return Positioned(
        left: MediaQuery.of(context).size.width * (0.02 + _random.nextDouble() * 0.92),
        top: 60 + _random.nextDouble() * MediaQuery.of(context).size.height * 0.8,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: [
                Colors.white.withOpacity(0.06 + _random.nextDouble() * 0.1),
                Colors.transparent,
              ],
            ),
            shape: BoxShape.circle,
          ),
        ),
      );
    });
  }
}

class Joke {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String qualification;
  final String experience;
  final String status;
  final String photo;
  final String gender;
  final String proof;
  final String category;

  Joke(this.id, this.name, this.email, this.phone, this.qualification, this.experience, this.status, this.photo, this.gender, this.proof, this.category);
}