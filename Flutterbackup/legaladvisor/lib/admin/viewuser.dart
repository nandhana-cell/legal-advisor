// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/admin/adminhome.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
//
// void main(){
//   runApp(viewuser());
// }
// class viewuser extends StatelessWidget {
//   const viewuser({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: viewusersub(),);
//   }
// }
// class viewusersub extends StatefulWidget {
//   const viewusersub({Key? key}) : super(key: key);
//
//   @override
//   State<viewusersub> createState() => _viewusersubState();
// }
//
// class _viewusersubState extends State<viewusersub> {
//   Future<List<Joke>> _getJokes() async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   String? ip = prefs.getString("ip");
//
//   if (ip == null) {
//     print("IP address not set in SharedPreferences");
//     return [];
//   }
//
//   try {
//     var response = await http.post(Uri.parse(ip + "/view_user"), body: {});
//     print(ip + "/view_user");
//
//     if (response.statusCode == 200) {
//       var jsonData = json.decode(response.body);
//
//       List<Joke> jokes = [];
//       for (var joke in jsonData["data"]) {
//         Joke newJoke = Joke(
//           joke["id"].toString(),
//           joke["name"].toString(),
//           joke["email"].toString(),
//           joke["phone"].toString(),
//           joke["pin"].toString(),
//           joke["post"].toString(),
//           joke["place"].toString(),
//         );
//         jokes.add(newJoke);
//       }
//       return jokes;
//     } else {
//       print("Server error: ${response.statusCode}");
//       return [];
//     }
//   } catch (e) {
//     print("Error fetching data: $e");
//     return [];
//   }
// }
//
//
// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     appBar: AppBar(
//       backgroundColor:Colors.brown,
//       title: Text("View users"),
//       leading: IconButton(onPressed: (){
//         Navigator.push(
//             context, MaterialPageRoute(
//             builder: (context) => adminhome()));
//       }, icon: Icon(Icons.arrow_back)),
//     ),
//     body:
//
//
//     Container(
//
//       child:
//       FutureBuilder(
//         future: _getJokes(),
//         builder: (BuildContext context, AsyncSnapshot snapshot) {
// //              print("snapshot"+snapshot.toString());
//           if (snapshot.data == null) {
//             return Container(
//               child: Center(
//                 child: Text("Loading..."),
//               ),
//             );
//           } else {
//             return ListView.builder(
//               itemCount: snapshot.data.length,
//               itemBuilder: (BuildContext context, int index) {
//                 return Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Card(
//                     elevation: 3,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                       side: BorderSide(color: Colors.grey.shade300),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//
//                           SizedBox(height: 10),
//                           _buildRow("id:", snapshot.data[index].id.toString()),
//                           _buildRow("name:", snapshot.data[index].name.toString()),
//                           _buildRow("email:", snapshot.data[index].email.toString()),
//                           _buildRow("phone:", snapshot.data[index].phone.toString()),
//                           _buildRow("pin:", snapshot.data[index].pin.toString()),
//                           _buildRow("post:", snapshot.data[index].post.toString()),
//                           _buildRow("place:", snapshot.data[index].place.toString()),
//
//
//
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             );
//
//
//           }
//         },
//
//
//       ),
//
//
//
//
//
//     ),
//
//   );
// }
// Widget _buildRow(String label, String value) {
//   return Padding(
//     padding: const EdgeInsets.symmetric(vertical: 4),
//     child: Row(
//       children: [
//         SizedBox(
//           width: 100,
//           child: Text(
//             label,
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//         SizedBox(width: 5),
//         Flexible(
//           child: Text(
//             value,
//             style: TextStyle(
//               color: Colors.grey.shade800,
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }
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
//   final String pin;
//   final String post;
//   final String place;
//   Joke(this.id, this.name, this.email, this.phone, this.pin, this.post, this.place);
// //  print("hiiiii");
// }
//
//










// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/admin/adminhome.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// void main() {
//   runApp(viewuser());
// }
//
// class viewuser extends StatelessWidget {
//   const viewuser({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: viewusersub(),
//     );
//   }
// }
//
// class viewusersub extends StatefulWidget {
//   const viewusersub({Key? key}) : super(key: key);
//
//   @override
//   State<viewusersub> createState() => _viewusersubState();
// }
//
// class _viewusersubState extends State<viewusersub> {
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
//       var response = await http.post(Uri.parse(ip + "/view_user"), body: {});
//       print(ip + "/view_user");
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         List<Joke> jokes = [];
//         for (var joke in jsonData["data"]) {
//           jokes.add(Joke(
//             joke["id"].toString(),
//             joke["name"].toString(),
//             joke["email"].toString(),
//             joke["phone"].toString(),
//             joke["pin"].toString(),
//             joke["post"].toString(),
//             joke["place"].toString(),
//           ));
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
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.brown,
//         title: const Text(
//           "View Users",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         leading: IconButton(
//           onPressed: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => adminhome()),
//             );
//           },
//           icon: const Icon(Icons.arrow_back),
//         ),
//       ),
//       body: Container(
//         color: Colors.grey.shade100,
//         child: FutureBuilder<List<Joke>>(
//           future: _getJokes(),
//           builder: (BuildContext context, AsyncSnapshot snapshot) {
//             if (!snapshot.hasData) {
//               return const Center(
//                 child: CircularProgressIndicator(color: Colors.brown),
//               );
//             } else if (snapshot.data.isEmpty) {
//               return const Center(
//                 child: Text(
//                   "No Users Found",
//                   style: TextStyle(fontSize: 18, color: Colors.grey),
//                 ),
//               );
//             } else {
//               return ListView.builder(
//                 padding: const EdgeInsets.all(12),
//                 itemCount: snapshot.data.length,
//                 itemBuilder: (BuildContext context, int index) {
//                   var user = snapshot.data[index];
//                   return Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 6),
//                     child: Card(
//                       elevation: 4,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(15),
//                         side: BorderSide(color: Colors.brown.shade100),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Header with Avatar and Name
//                             Row(
//                               children: [
//                                 CircleAvatar(
//                                   backgroundColor: Colors.brown.shade300,
//                                   child: Text(
//                                     user.name[0].toUpperCase(),
//                                     style: const TextStyle(
//                                         color: Colors.white,
//                                         fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 const SizedBox(width: 12),
//                                 Text(
//                                   user.name,
//                                   style: const TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 12),
//                             const Divider(),
//                             // User details rows with symbols
//                             _buildRow(Icons.badge, "ID", user.id),
//                             _buildRow(Icons.email, "Email", user.email),
//                             _buildRow(Icons.phone, "Phone", user.phone),
//                             _buildRow(Icons.pin, "PIN", user.pin),
//                             _buildRow(Icons.location_city, "Post", user.post),
//                             _buildRow(Icons.place, "Place", user.place),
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
//   Widget _buildRow(IconData icon, String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         children: [
//           Icon(icon, size: 18, color: Colors.brown),
//           const SizedBox(width: 8),
//           SizedBox(
//             width: 80,
//             child: Text(
//               "$label:",
//               style: const TextStyle(
//                   fontWeight: FontWeight.bold, fontSize: 14, color: Colors.brown),
//             ),
//           ),
//           Flexible(
//             child: Text(
//               value,
//               style: const TextStyle(fontSize: 14, color: Colors.black87),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class Joke {
//   final String id;
//   final String name;
//   final String email;
//   final String phone;
//   final String pin;
//   final String post;
//   final String place;
//
//   Joke(this.id, this.name, this.email, this.phone, this.pin, this.post, this.place);
// }











// import 'dart:convert';
// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/admin/adminhome.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// void main(){
//   runApp(viewuser());
// }
//
// class viewuser extends StatelessWidget {
//   const viewuser({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: viewusersub(),);
//   }
// }
//
// class viewusersub extends StatefulWidget {
//   const viewusersub({Key? key}) : super(key: key);
//
//   @override
//   State<viewusersub> createState() => _viewusersubState();
// }
//
// class _viewusersubState extends State<viewusersub> {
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
//       var response = await http.post(Uri.parse(ip + "/view_user"), body: {});
//       print(ip + "/view_user");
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
//             joke["pin"].toString(),
//             joke["post"].toString(),
//             joke["place"].toString(),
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
//   // Boy images
//   final List<String> boyImages = [
//     "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80",
//     "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80",
//     "https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80",
//   ];
//
//   // Girl images
//   final List<String> girlImages = [
//     "https://images.unsplash.com/photo-1494790108755-2616b612b786?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80",
//     "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80",
//     "https://images.unsplash.com/photo-1544005313-94ddf0286df2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80",
//   ];
//
//   final Random _random = Random();
//
//   String _getImageUrl(int index) {
//     if (index % 2 == 0) {
//       return boyImages[index % boyImages.length];
//     } else {
//       return girlImages[index % girlImages.length];
//     }
//   }
//
//   Color _getUserColor(int index) {
//     List<Color> userColors = [
//       Colors.blue.shade400,
//       Colors.purple.shade400,
//       Colors.green.shade400,
//       Colors.orange.shade400,
//       Colors.teal.shade400,
//       Colors.pink.shade400,
//     ];
//     return userColors[index % userColors.length];
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           // Background with gradient theme
//           Container(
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
//                   padding: const EdgeInsets.all(20),
//                   child: Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(8),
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
//                             Navigator.push(
//                                 context,
//                                 MaterialPageRoute(builder: (context) => adminhome())
//                             );
//                           },
//                           icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
//                         ),
//                       ),
//                       const SizedBox(width: 16),
//                       const Expanded(
//                         child: Text(
//                           'Registered Users',
//                           style: TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                       Container(
//                         padding: const EdgeInsets.all(12),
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
//                         child: const Icon(Icons.people, color: Colors.white, size: 28),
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
//                       color: Colors.white.withOpacity(0.95),
//                       borderRadius: BorderRadius.circular(25),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.3),
//                           blurRadius: 30,
//                           offset: const Offset(0, 10),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       children: [
//                         // Header Section with Image
//                         Container(
//                           height: 120,
//                           decoration: BoxDecoration(
//                             borderRadius: const BorderRadius.only(
//                               topLeft: Radius.circular(25),
//                               topRight: Radius.circular(25),
//                             ),
//                             image: const DecorationImage(
//                               image: NetworkImage(
//                                 "https://images.unsplash.com/photo-1551288049-bebda4e38f71?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80",
//                               ),
//                               fit: BoxFit.cover,
//                               colorFilter: ColorFilter.mode(
//                                 Colors.black,
//                                 BlendMode.darken,
//                               ),
//                             ),
//                           ),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               gradient: LinearGradient(
//                                 begin: Alignment.topCenter,
//                                 end: Alignment.bottomCenter,
//                                 colors: [
//                                   Colors.transparent,
//                                   Colors.blue.shade800.withOpacity(0.7),
//                                 ],
//                               ),
//                               borderRadius: const BorderRadius.only(
//                                 topLeft: Radius.circular(25),
//                                 topRight: Radius.circular(25),
//                               ),
//                             ),
//                             child: Center(
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   const Icon(
//                                     Icons.supervised_user_circle,
//                                     color: Colors.white,
//                                     size: 32,
//                                   ),
//                                   const SizedBox(height: 8),
//                                   const Text(
//                                     'User Management',
//                                     style: TextStyle(
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold,
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     'All registered users of the platform',
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       color: Colors.white.withOpacity(0.9),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//
//                         // Stats Bar
//                         Container(
//                           padding: const EdgeInsets.all(16),
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               colors: [Colors.blue.shade50, Colors.purple.shade50],
//                             ),
//                           ),
//                           child: FutureBuilder(
//                             future: _getJokes(),
//                             builder: (context, snapshot) {
//                               int total = snapshot.hasData ? snapshot.data!.length : 0;
//                               int male = snapshot.hasData ? (total / 2).ceil() : 0;
//                               int female = snapshot.hasData ? (total / 2).floor() : 0;
//
//                               return Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                                 children: [
//                                   _buildStatItem(Icons.people, 'Total', '$total'),
//                                   _buildStatItem(Icons.man, 'Male', '$male'),
//                                   _buildStatItem(Icons.woman, 'Female', '$female'),
//                                 ],
//                               );
//                             },
//                           ),
//                         ),
//
//                         // List Section
//                         Expanded(
//                           child: FutureBuilder(
//                             future: _getJokes(),
//                             builder: (BuildContext context, AsyncSnapshot snapshot) {
//                               if (snapshot.connectionState == ConnectionState.waiting) {
//                                 return _buildLoadingState();
//                               } else if (snapshot.hasError || snapshot.data == null || snapshot.data.isEmpty) {
//                                 return _buildEmptyState();
//                               } else {
//                                 return ListView.builder(
//                                   itemCount: snapshot.data.length,
//                                   padding: const EdgeInsets.all(16),
//                                   itemBuilder: (BuildContext context, int index) {
//                                     return _buildUserCard(snapshot.data[index], index);
//                                   },
//                                 );
//                               }
//                             },
//                           ),
//                         ),
//                       ],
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
//   Widget _buildStatItem(IconData icon, String title, String value) {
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
//           title,
//           style: TextStyle(
//             fontSize: 10,
//             color: Colors.grey.shade600,
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildUserCard(Joke user, int index) {
//     bool isBoy = index % 2 == 0;
//     Color userColor = _getUserColor(index);
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.shade300,
//             blurRadius: 15,
//             offset: const Offset(0, 6),
//           ),
//         ],
//         border: Border.all(
//           color: userColor.withOpacity(0.3),
//           width: 2,
//         ),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             // User Header with Image
//             Row(
//               children: [
//                 // Profile Image
//                 Container(
//                   width: 70,
//                   height: 70,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(15),
//                     image: DecorationImage(
//                       image: NetworkImage(_getImageUrl(index)),
//                       fit: BoxFit.cover,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: (isBoy ? Colors.blue : Colors.pink).shade300.withOpacity(0.4),
//                         blurRadius: 10,
//                         offset: const Offset(0, 4),
//                       ),
//                     ],
//                     border: Border.all(
//                       color: isBoy ? Colors.blue.shade400 : Colors.pink.shade400,
//                       width: 3,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         user.name.toString(),
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black87,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         'ID: ${user.id.toString()}',
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey.shade600,
//                         ),
//                       ),
//                       const SizedBox(height: 6),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 4,
//                         ),
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: isBoy
//                                 ? [Colors.blue.shade400, Colors.blue.shade600]
//                                 : [Colors.pink.shade400, Colors.pink.shade600],
//                           ),
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             Icon(
//                               isBoy ? Icons.man : Icons.woman,
//                               color: Colors.white,
//                               size: 12,
//                             ),
//                             const SizedBox(width: 4),
//                             Text(
//                               isBoy ? 'Male User' : 'Female User',
//                               style: const TextStyle(
//                                 fontSize: 10,
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//
//             // User Details Grid
//             Row(
//               children: [
//                 Expanded(
//                   child: _buildDetailItem(
//                     Icons.email,
//                     'Email',
//                     user.email.toString(),
//                     Colors.blue,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: _buildDetailItem(
//                     Icons.phone,
//                     'Phone',
//                     user.phone.toString(),
//                     Colors.green,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 12),
//             Row(
//               children: [
//                 Expanded(
//                   child: _buildDetailItem(
//                     Icons.location_on,
//                     'PIN Code',
//                     user.pin.toString(),
//                     Colors.orange,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: _buildDetailItem(
//                     Icons.location_city,
//                     'Post Office',
//                     user.post.toString(),
//                     Colors.purple,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 12),
//             _buildDetailItem(
//               Icons.place,
//               'Place',
//               user.place.toString(),
//               Colors.teal,
//             ),
//           ],
//         ),
//       ),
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
//       child: Row(
//         children: [
//           Icon(icon, color: color, size: 16),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.w600,
//                     color: color,
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   value,
//                   style: const TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.w500,
//                     color: Colors.black87,
//                   ),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   List<Widget> _buildFloatingParticles() {
//     return List.generate(15, (index) {
//       return Positioned(
//         left: MediaQuery.of(context).size.width * (0.02 + _random.nextDouble() * 0.9),
//         top: 40 + _random.nextDouble() * MediaQuery.of(context).size.height * 0.7,
//         child: Container(
//           width: 2 + _random.nextDouble() * 6,
//           height: 2 + _random.nextDouble() * 6,
//           decoration: BoxDecoration(
//             color: Colors.white.withOpacity(0.05 + _random.nextDouble() * 0.1),
//             shape: BoxShape.circle,
//           ),
//         ),
//       );
//     });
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
//             'Loading Users...',
//             style: TextStyle(
//               color: Colors.grey.shade600,
//               fontSize: 16,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             'Please wait while we fetch user data',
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
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Image.network(
//             "https://images.unsplash.com/photo-1551288049-bebda4e38f71?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=400&q=80",
//             width: 150,
//             height: 150,
//             fit: BoxFit.cover,
//           ),
//           const SizedBox(height: 20),
//           Text(
//             'No Users Found',
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Colors.grey.shade600,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             'There are no registered users yet',
//             style: TextStyle(
//               color: Colors.grey.shade500,
//               fontSize: 14,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class Joke {
//   final String id;
//   final String name;
//   final String email;
//   final String phone;
//   final String pin;
//   final String post;
//   final String place;
//   Joke(this.id, this.name, this.email, this.phone, this.pin, this.post, this.place);
// }






import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:legaladvisor/admin/adminhome.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

void main(){
  runApp(viewuser());
}

class viewuser extends StatelessWidget {
  const viewuser({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: viewusersub(),);
  }
}

class viewusersub extends StatefulWidget {
  const viewusersub({Key? key}) : super(key: key);

  @override
  State<viewusersub> createState() => _viewusersubState();
}

class _viewusersubState extends State<viewusersub> {
  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");

    if (ip == null) {
      print("IP address not set in SharedPreferences");
      return [];
    }

    try {
      var response = await http.post(Uri.parse(ip + "/view_user"), body: {});
      print(ip + "/view_user");

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);

        List<Joke> jokes = [];
        for (var joke in jsonData["data"]) {
          Joke newJoke = Joke(
            joke["id"].toString(),
            joke["name"].toString(),
            joke["email"].toString(),
            joke["phone"].toString(),
            joke["pin"].toString(),
            joke["post"].toString(),
            joke["place"].toString(),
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

  Color _getUserColor(int index) {
    List<Color> userColors = [
      Colors.blue.shade400,
      Colors.purple.shade400,
      Colors.green.shade400,
      Colors.orange.shade400,
      Colors.teal.shade400,
      Colors.pink.shade400,
    ];
    return userColors[index % userColors.length];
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
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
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
                                MaterialPageRoute(builder: (context) => adminhome())
                            );
                          },
                          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Text(
                          'Registered Users',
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
                        child: const Icon(Icons.people, color: Colors.white, size: 28),
                      ),
                    ],
                  ),
                ),

                // Content
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 30,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Header Section
                        Container(
                          height: 120,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(25),
                              topRight: Radius.circular(25),
                            ),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.blue.shade700,
                                Colors.purple.shade700,
                              ],
                            ),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.supervised_user_circle,
                                  color: Colors.white,
                                  size: 32,
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'User Management',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'All registered users of the platform',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white.withOpacity(0.9),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Stats Bar
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.blue.shade50, Colors.purple.shade50],
                            ),
                          ),
                          child: FutureBuilder(
                            future: _getJokes(),
                            builder: (context, snapshot) {
                              int total = snapshot.hasData ? snapshot.data!.length : 0;
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  _buildStatItem(Icons.people, 'Total Users', '$total'),
                                  _buildStatItem(Icons.verified_user, 'Active', '$total'),
                                  _buildStatItem(Icons.app_registration, 'Registered', '$total'),
                                ],
                              );
                            },
                          ),
                        ),

                        // List Section
                        Expanded(
                          child: FutureBuilder(
                            future: _getJokes(),
                            builder: (BuildContext context, AsyncSnapshot snapshot) {
                              if (snapshot.connectionState == ConnectionState.waiting) {
                                return _buildLoadingState();
                              } else if (snapshot.hasError || snapshot.data == null || snapshot.data.isEmpty) {
                                return _buildEmptyState();
                              } else {
                                return ListView.builder(
                                  itemCount: snapshot.data.length,
                                  padding: const EdgeInsets.all(16),
                                  itemBuilder: (BuildContext context, int index) {
                                    return _buildUserCard(snapshot.data[index], index);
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

  Widget _buildStatItem(IconData icon, String title, String value) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.blue.shade200.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.blue.shade700, size: 20),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.blue.shade800,
          ),
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildUserCard(Joke user, int index) {
    Color userColor = _getUserColor(index);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(
          color: userColor.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // User Header without Image
            Row(
              children: [
                // Icon instead of Image
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: userColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: userColor,
                      width: 3,
                    ),
                  ),
                  child: Icon(
                    Icons.person,
                    size: 36,
                    color: userColor,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.name.toString(),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'ID: ${user.id.toString()}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [userColor, userColor.withOpacity(0.8)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 12,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'User',
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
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
            const SizedBox(height: 20),

            // User Details Grid
            Row(
              children: [
                Expanded(
                  child: _buildDetailItem(
                    Icons.email,
                    'Email',
                    user.email.toString(),
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildDetailItem(
                    Icons.phone,
                    'Phone',
                    user.phone.toString(),
                    Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildDetailItem(
                    Icons.location_on,
                    'PIN Code',
                    user.pin.toString(),
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildDetailItem(
                    Icons.location_city,
                    'Post Office',
                    user.post.toString(),
                    Colors.purple,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildDetailItem(
              Icons.place,
              'Place',
              user.place.toString(),
              Colors.teal,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildFloatingParticles() {
    return List.generate(15, (index) {
      return Positioned(
        left: MediaQuery.of(context).size.width * (0.02 + _random.nextDouble() * 0.9),
        top: 40 + _random.nextDouble() * MediaQuery.of(context).size.height * 0.7,
        child: Container(
          width: 2 + _random.nextDouble() * 6,
          height: 2 + _random.nextDouble() * 6,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05 + _random.nextDouble() * 0.1),
            shape: BoxShape.circle,
          ),
        ),
      );
    });
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade700),
            strokeWidth: 3,
          ),
          const SizedBox(height: 20),
          Text(
            'Loading Users...',
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Please wait while we fetch user data',
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.people_outline,
            size: 80,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 20),
          Text(
            'No Users Found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'There are no registered users yet',
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class Joke {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String pin;
  final String post;
  final String place;
  Joke(this.id, this.name, this.email, this.phone, this.pin, this.post, this.place);
}