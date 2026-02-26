// import 'dart:convert';
//
// import 'package:flutter/material.dart';
//
//
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
//
// void main(){
//   runApp(sendrequest());
// }
//
// class sendrequest extends StatelessWidget {
// const sendrequest({Key? key}) : super(key: key);
//
// @override
// Widget build(BuildContext context) {
// return MaterialApp(home: sendrequestsub(),);
// }
// }
//
// class sendrequestsub extends StatefulWidget {
// const sendrequestsub({Key? key}) : super(key: key);
//
// @override
// State<sendrequestsub> createState() => _State();
// }
//
// class _State extends State<sendrequestsub> {
//   TextEditingController type=TextEditingController();
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor:Colors.brown,
//         title: Text("request"),
//
//
//       ),
//
//       body: Center(child:
//       Column(
//         children: [
//           TextField(controller: type,decoration: InputDecoration(hintText: 'type',border: OutlineInputBorder()),),
//
//
//           ElevatedButton(onPressed: () async {
//
//
//             SharedPreferences prefs = await SharedPreferences.getInstance();
//             String? ip = prefs.getString("ip");
//
//             var response = await http.post(Uri.parse('${prefs.getString("ip")}/send_request'), body: {"type":type.text,"uid":prefs.getString("uid")});
//             var jsonData = json.decode(response.body);
//             print(jsonData);
//
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>sendrequest()));
//
//
//
//
//
//
//
//           },
//               child: Text("request")),
//
//         ],
//       )
//
//         ,),);
//   }
// }
//
//
//
//
//
//
//
//
//








import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(SendRequestApp());
}

class SendRequestApp extends StatelessWidget {
  const SendRequestApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      home: SendRequestPage(),
    );
  }
}

class SendRequestPage extends StatefulWidget {
  const SendRequestPage({Key? key}) : super(key: key);

  @override
  State<SendRequestPage> createState() => _SendRequestPageState();
}

class _SendRequestPageState extends State<SendRequestPage> {
  TextEditingController typeController = TextEditingController();
  bool _isLoading = false;

  Future<void> _sendRequest() async {
    if (typeController.text.isEmpty) {
      _showSnackBar('Please enter a request type');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? ip = prefs.getString("ip");
      String? uid = prefs.getString("uid");

      if (ip == null || uid == null) {
        _showSnackBar('Please check your connection settings');
        return;
      }

      var response = await http.post(
        Uri.parse('$ip/send_request'),
        body: {
          "type": typeController.text,
          "uid": uid
        },
      );

      var jsonData = json.decode(response.body);
      print(jsonData);

      _showSnackBar('Request sent successfully!');
      typeController.clear();

    } catch (e) {
      _showSnackBar('Error sending request: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.deepPurple,
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        title: Text(
          "Send Request",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Section
            Container(
              margin: EdgeInsets.only(bottom: 40, top: 20),
              child: Column(
                children: [
                  Icon(
                    Icons.send_to_mobile,
                    size: 80,
                    color: Colors.deepPurple,
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Submit Your Request",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Enter the type of request you would like to send to the administration",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Request Type Input Field
            Container(
              margin: EdgeInsets.only(bottom: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Text(
                      "Request Type *",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[800],
                      ),
                    ),
                  ),
                  TextField(
                    controller: typeController,
                    decoration: InputDecoration(
                      hintText: 'e.g., Maintenance, Complaint, Suggestion...',
                      hintStyle: TextStyle(color: Colors.grey[500]),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[400]!),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[400]!),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.deepPurple, width: 2),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      prefixIcon: Icon(
                        Icons.description_outlined,
                        color: Colors.deepPurple,
                      ),
                    ),
                    style: TextStyle(fontSize: 16, color: Colors.grey[800]),
                    maxLines: 1,
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Information Box
            Container(
              margin: EdgeInsets.only(bottom: 30),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.deepPurple[100]!),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Colors.deepPurple,
                    size: 24,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "Your request will be reviewed by the administration. You will receive a response soon.",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.deepPurple[800],
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Spacer(),

            // Send Request Button
            Container(
              margin: EdgeInsets.only(top: 20, bottom: 20),
              height: 56,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _sendRequest,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isLoading
                    ? SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
                    : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.send, size: 22),
                    SizedBox(width: 10),
                    Text(
                      "SEND REQUEST",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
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
    );
  }

  @override
  void dispose() {
    typeController.dispose();
    super.dispose();
  }
}