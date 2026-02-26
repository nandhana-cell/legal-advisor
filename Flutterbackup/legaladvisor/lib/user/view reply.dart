// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/user/send%20complaints.dart';
// import 'package:legaladvisor/user/userhome.dart';
//
//
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
//
// void main(){
//   runApp(viewreply());
// }
//
// class viewreply extends StatelessWidget {
// const viewreply({Key? key}) : super(key: key);
//
// @override
// Widget build(BuildContext context) {
// return MaterialApp(home: viewreplysub(),);
// }
// }
//
// class viewreplysub extends StatefulWidget {
// const viewreplysub({Key? key}) : super(key: key);
//
// @override
// State<viewreplysub> createState() => _State();
// }
//
// class _State extends State<viewreplysub> {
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
//       var response = await http.post(Uri.parse(ip + "/view_reply"), body: {
//
//         "uid" : prefs.getString("uid")
//
//       });
//       print(ip + "/view_reply");
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//
//         List<Joke> jokes = [];
//         for (var joke in jsonData["data"]) {
//           Joke newJoke = Joke(
//             joke["id"].toString(),
//             joke["complaint"].toString(),
//             joke["date"].toString(),
//             joke["reply"].toString(),
//             joke["reply_date"].toString(),
//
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
// Widget build(BuildContext context) {
// return Scaffold(
//   appBar: AppBar(
//     backgroundColor:Colors.brown,
//     title: Text("VIEW REPLY"),
//     leading: IconButton(onPressed: (){
//       Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
//     }, icon: Icon(Icons.arrow_back)),
//   ),
// floatingActionButton: FloatingActionButton(child: Icon(Icons.add),onPressed: (){
//   Navigator.push(context, MaterialPageRoute(builder: (context)=>sendcomplaints()));
//
//
// },),
//   body: Container(
//
//     child:
//     FutureBuilder(
//       future: _getJokes(),
//       builder: (BuildContext context, AsyncSnapshot snapshot) {
// //              print("snapshot"+snapshot.toString());
//         if (snapshot.data == null) {
//           return Container(
//             child: Center(
//               child: Text("Loading..."),
//             ),
//           );
//         } else {
//           return ListView.builder(
//             itemCount: snapshot.data.length,
//             itemBuilder: (BuildContext context, int index) {
//               return Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Card(
//                   elevation: 3,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                     side: BorderSide(color: Colors.grey.shade300),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//
//                         SizedBox(height: 10),
//                         _buildRow("id:", snapshot.data[index].id.toString()),
//                         _buildRow("complaint:", snapshot.data[index].complaint.toString()),
//                         _buildRow("date:", snapshot.data[index].date.toString()),
//                         _buildRow("reply:", snapshot.data[index].reply.toString()),
//                         _buildRow("reply_date:", snapshot.data[index].reply_date.toString()),
//
//
//
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             },
//           );
//
//
//         }
//       },
//
//
//     ),
//
//
//
//
//
//   ),
//
//
// );
// }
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
// class Joke {
//   final String id;
//   final String complaint;
//   final String date;
//   final String reply;
//   final String reply_date;
//
//   Joke(this.id, this.complaint, this.date, this.reply, this.reply_date);
// //  print("hiiiii");
// }















import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:legaladvisor/user/send%20complaints.dart';
import 'package:legaladvisor/user/userhome.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(viewreply());
}

class viewreply extends StatelessWidget {
  const viewreply({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: viewreplysub(),
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F7FF),
        fontFamily: 'Inter',
      ),
    );
  }
}

class viewreplysub extends StatefulWidget {
  const viewreplysub({Key? key}) : super(key: key);

  @override
  State<viewreplysub> createState() => _State();
}

class _State extends State<viewreplysub> {
  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");

    if (ip == null) {
      print("IP address not set in SharedPreferences");
      return [];
    }

    try {
      var response = await http.post(Uri.parse(ip + "/view_reply"), body: {
        "uid": prefs.getString("uid")
      });
      print(ip + "/view_reply");

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        List<Joke> jokes = [];
        for (var joke in jsonData["data"]) {
          Joke newJoke = Joke(
            joke["id"].toString(),
            joke["complaint"].toString(),
            joke["date"].toString(),
            joke["reply"].toString(),
            joke["reply_date"].toString(),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "COMPLAINT REPLIES",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
            letterSpacing: 1.1,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF6A11CB),
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => userhome()),
            );
          },
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
        ),
        elevation: 8,
        shadowColor: Colors.purple.withOpacity(0.5),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => sendcomplaints()),
          );
        },
        backgroundColor: const Color(0xFF6A11CB),
        foregroundColor: Colors.white,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.white, width: 2),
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
          child: const Icon(Icons.add_comment_rounded, size: 28),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF5F7FF),
              Color(0xFFE8F4FD),
              Color(0xFFF3E5F5),
            ],
          ),
        ),
        child: FutureBuilder(
          future: _getJokes(),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 60,
                      height: 60,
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
                      "Loading Replies...",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF6A11CB).withOpacity(0.8),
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
                    Icon(
                      Icons.error_outline_rounded,
                      size: 70,
                      color: Colors.pink.shade400,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Error Loading Data",
                      style: TextStyle(
                        fontSize: 20,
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
                      Icons.chat_bubble_outline_rounded,
                      size: 80,
                      color: Colors.blue.shade300,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "No Replies Yet",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple.shade700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Your complaint replies will appear here",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => sendcomplaints()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6A11CB),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 32, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 4,
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add_comment_rounded),
                          SizedBox(width: 8),
                          Text("Send New Complaint"),
                        ],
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
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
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
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header with ID
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        const Color(0xFF6A11CB),
                                        Colors.pink.shade400,
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.tag,
                                        color: Colors.white.withOpacity(0.9),
                                        size: 16,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        "ID: ${snapshot.data[index].id}",
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.mark_chat_read_rounded,
                                  color: Colors.green.shade400,
                                  size: 24,
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            // Complaint Section
                            _buildSectionHeader("Complaint"),
                            _buildContentCard(
                              snapshot.data[index].complaint.toString(),
                              Icons.report_problem_rounded,
                              Colors.orange.shade100,
                            ),

                            const SizedBox(height: 16),

                            // Reply Section
                            _buildSectionHeader("Reply"),
                            _buildContentCard(
                              snapshot.data[index].reply.toString(),
                              Icons.reply_rounded,
                              Colors.green.shade100,
                            ),

                            const SizedBox(height: 16),

                            // Dates Row
                            Row(
                              children: [
                                Expanded(
                                  child: _buildDateCard(
                                    "Complaint Date",
                                    snapshot.data[index].date.toString(),
                                    Icons.calendar_today_rounded,
                                    Colors.blue.shade100,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _buildDateCard(
                                    "Reply Date",
                                    snapshot.data[index].reply_date.toString(),
                                    Icons.calendar_month_rounded,
                                    Colors.purple.shade100,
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
          },
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF6A11CB),
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildContentCard(String content, IconData icon, Color bgColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade300,
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: const Color(0xFF6A11CB),
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              content,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade800,
                height: 1.5,
              ),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateCard(String label, String date, IconData icon, Color bgColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade200,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: Colors.pink.shade400,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.blue.shade800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            date,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.purple.shade700,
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
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF6A11CB),
              ),
            ),
          ),
          const SizedBox(width: 5),
          Flexible(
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
}

class Joke {
  final String id;
  final String complaint;
  final String date;
  final String reply;
  final String reply_date;

  Joke(this.id, this.complaint, this.date, this.reply, this.reply_date);
}