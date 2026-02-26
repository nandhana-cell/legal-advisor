// import 'dart:async';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/user/userhome.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'view advocate.dart';
//
// void main() {
//   runApp(const MyChatboyApp());
// }
//
// class MyChatboyApp extends StatelessWidget {
//   const MyChatboyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Chatbot',
//       theme: ThemeData(
//
//         primarySwatch: Colors.blue,
//       ),
//       home: const MyChatPage(title: 'Chatbot'),
//     );
//   }
// }
//
// class MyChatPage extends StatefulWidget {
//   const MyChatPage({super.key, required this.title});
//
//
//
//   final String title;
//
//   @override
//   State<MyChatPage> createState() => _MyChatPageState();
// }
//
// class ChatMessage {
//   String messageContent;
//   String messageType;
//
//   ChatMessage({required this.messageContent, required this.messageType});
// }
//
// class _MyChatPageState extends State<MyChatPage> {
//   int _counter = 0;
//   String name = "";
//   bool _isD = false;
//
//   @override
//   void dispose() {
//     // TODO: implement dispose
//     _isD = true;
//     super.dispose();
//   }
//   _MyChatPageState() {
//       Timer.periodic(Duration(seconds: 2), (_) {
//         if(_isD==false){
//         view_message();
//     }
//       });
//   }
//
//   List<ChatMessage> messages = [];
//
//   void _incrementCounter() {
//     setState(() {
//
//       _counter++;
//     });
//   }
//
//   TextEditingController te_message = TextEditingController();
//
//   List<String> type_ = <String>[];
//   List<String> time_ = <String>[];
//   List<String> message_ = <String>[];
//   List<String> date_ = <String>[];
//
//   Future<void> view_message() async {
//     final pref = await SharedPreferences.getInstance();
//     name = "Hello" ;
//
//
//     List<String> type = <String>[];
//     List<String> time = <String>[];
//     List<String> message = <String>[];
//     List<String> date = <String>[];
//     // List<String> time = <String>[];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String urls = pref.getString('ip').toString();
//       String url = '$urls/view_chat';
//
//       var data = await http.post(Uri.parse(url), body: {
//         'user_id': pref.getString("lid").toString()
//       });
//       var jsondata = json.decode(data.body);
//       String status = jsondata['status'];
//       print(status);
//
//       var arr = jsondata["data"];
//       print(arr);
//
//
//       messages.clear();
//
//
//       for (int i = 0; i < arr.length; i++) {
//         type.add(arr[i]['type'].toString());
//         time.add(arr[i]['time'].toString());
//         message.add(arr[i]['msg']);
//         date.add(arr[i]['date'].toString());
//
//         if (arr[i]['type'].toString() == "user") {
//           messages.add(ChatMessage(
//               messageContent: arr[i]['msg'], messageType: "sender"));
//         } else {
//           messages.add(ChatMessage(
//               messageContent: arr[i]['msg'], messageType: "receiver"));
//         }
//       }
//
//
//       setState(() {
//         type_ = type;
//         time_ = time;
//         message_ = message;
//         date_ = date;
//
//         messages = messages;
//       });
//
//       print(status);
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return WillPopScope(
//       onWillPop: () async{
//         Navigator.push(context, MaterialPageRoute(builder: (context) => userhomesub(),));
//         return true;
//       },
//       child: Scaffold(
//         backgroundColor: Color.fromARGB(255, 228, 213, 231),
//
//         appBar: AppBar(
//             title: new Text(
//               name,
//               style: new TextStyle(color: Colors.white),
//             ),
//             leading: new IconButton(
//               icon: new Icon(Icons.arrow_back),
//               onPressed: () {
//                 Navigator.push(context, MaterialPageRoute(builder: (context)=> userhomesub()));
//                 // print("Hello");
//
//               },
//             )),
//         body: Stack(
//           children: <Widget>[
//             ListView.builder(
//               itemCount: messages.length,
//               shrinkWrap: true,
//               padding: EdgeInsets.only(top: 10, bottom: 50),
//               physics: ScrollPhysics(),
//               itemBuilder: (context, index) {
//                 return Container(
//                   padding:
//                       EdgeInsets.only(left: 14, right: 14, top: 10, bottom: 10),
//                   child: Align(
//                     alignment: (messages[index].messageType == "receiver"
//                         ? Alignment.topLeft
//                         : Alignment.topRight),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(20),
//                         color: (messages[index].messageType == "receiver"
//                             ? Colors.grey.shade200
//                             : Colors.blue[200]),
//                       ),
//                       padding: EdgeInsets.all(16),
//                       child: Text(
//                         messages[index].messageContent,
//                         style: TextStyle(fontSize: 15),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//             Align(
//               alignment: Alignment.bottomLeft,
//               child: Container(
//                 padding: EdgeInsets.only(left: 10, bottom: 10, top: 10),
//                 height: 60,
//                 width: double.infinity,
//                 color: Colors.white,
//                 child: Row(
//                   children: <Widget>[
//                     SizedBox(
//                       width: 15,
//                     ),
//                     Expanded(
//                       child: TextField(
//                         controller: te_message,
//                         decoration: InputDecoration(
//                             hintText: "Write message...",
//                             hintStyle: TextStyle(color: Colors.black54),
//                             border: InputBorder.none),
//                       ),
//                     ),
//                     SizedBox(
//                       width: 15,
//                     ),
//                     FloatingActionButton(
//                       onPressed: () async {
//                         String fid = "";
//                         String toid = "";
//                         String message = te_message.text.toString();
//
//                         /////
//                         try {
//                           final pref = await SharedPreferences.getInstance();
//                           String ip = pref.getString("ip").toString();
//                           String url = ip + "/add_chat";
//
//                           var data = await http.post(Uri.parse(url), body: {
//                             'message': message,
//                             'user_id': pref.getString("lid").toString()
//                           });
//                           var jsondata = json.decode(data.body);
//                           String status = jsondata['status'];
//
//                           te_message.text = "";
//
//                           var arr = jsondata["data"];
//
//                           setState(() {});
//
//                           print("");
//                         } catch (e) {
//                           print("Error ------------------- " + e.toString());
//                           //there is error during converting file image to base64 encoding.
//                         }
//                       },
//                       child: Icon(
//                         Icons.send,
//                         color: Colors.white,
//                         size: 18,
//                       ),
//                       backgroundColor: Colors.cyan,
//                       elevation: 0,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//
//         // This trailing comma makes auto-formatting nicer for build methods.
//       ),
//     );
//   }
// }












// import 'dart:async';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/user/userhome.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:speech_to_text/speech_to_text.dart' as stt;
// import 'package:speech_to_text/speech_recognition_result.dart';
//
// void main() {
//   runApp(const MyChatboyApp());
// }
//
// class MyChatboyApp extends StatelessWidget {
//   const MyChatboyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Chatbot',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: const MyChatPage(title: 'Chatbot'),
//     );
//   }
// }
//
// class MyChatPage extends StatefulWidget {
//   const MyChatPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<MyChatPage> createState() => _MyChatPageState();
// }
//
// class ChatMessage {
//   String messageContent;
//   String messageType;
//
//   ChatMessage({required this.messageContent, required this.messageType});
// }
//
// class _MyChatPageState extends State<MyChatPage> {
//   int _counter = 0;
//   String name = "";
//   bool _isD = false;
//
//   // Speech to Text variables
//   stt.SpeechToText _speech = stt.SpeechToText();
//   bool _isListening = false;
//   String _recognizedText = '';
//   bool _speechAvailable = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _initSpeech();
//   }
//
//   // Initialize speech to text
//   void _initSpeech() async {
//     _speechAvailable = await _speech.initialize(
//       onStatus: (status) {
//         print('Speech status: $status');
//         setState(() {
//           if (status == 'done' || status == 'notListening') {
//             _isListening = false;
//           }
//         });
//       },
//       onError: (error) {
//         print('Speech error: $error');
//         setState(() {
//           _isListening = false;
//         });
//       },
//     );
//
//     if (_speechAvailable) {
//       print('Speech to text is available');
//     } else {
//       print('Speech to text is not available');
//     }
//   }
//
//   // Start listening to speech
//   void _startListening() async {
//     if (!_speechAvailable) {
//       print('Speech not available');
//       return;
//     }
//
//     setState(() {
//       _isListening = true;
//       _recognizedText = '';
//     });
//
//     await _speech.listen(
//       onResult: _onSpeechResult,
//       listenFor: Duration(seconds: 30),
//       pauseFor: Duration(seconds: 5),
//       localeId: 'en_US', // Change locale as needed
//       cancelOnError: true,
//       partialResults: true,
//     );
//   }
//
//   // Stop listening to speech
//   void _stopListening() async {
//     await _speech.stop();
//     setState(() {
//       _isListening = false;
//       if (_recognizedText.isNotEmpty) {
//         te_message.text = _recognizedText;
//       }
//     });
//   }
//
//   // Handle speech recognition result
//   void _onSpeechResult(SpeechRecognitionResult result) {
//     setState(() {
//       _recognizedText = result.recognizedWords;
//       if (result.finalResult) {
//         // If final result, set it to text field
//         te_message.text = _recognizedText;
//         _stopListening();
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     _isD = true;
//     if (_isListening) {
//       _speech.stop();
//     }
//     super.dispose();
//   }
//
//   _MyChatPageState() {
//     Timer.periodic(Duration(seconds: 2), (_) {
//       if (_isD == false) {
//         view_message();
//       }
//     });
//   }
//
//   List<ChatMessage> messages = [];
//
//   void _incrementCounter() {
//     setState(() {
//       _counter++;
//     });
//   }
//
//   TextEditingController te_message = TextEditingController();
//
//   List<String> type_ = <String>[];
//   List<String> time_ = <String>[];
//   List<String> message_ = <String>[];
//   List<String> date_ = <String>[];
//
//   Future<void> view_message() async {
//     final pref = await SharedPreferences.getInstance();
//     name = "Hello";
//
//     List<String> type = <String>[];
//     List<String> time = <String>[];
//     List<String> message = <String>[];
//     List<String> date = <String>[];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String urls = pref.getString('ip').toString();
//       String url = '$urls/view_chat';
//
//       var data = await http.post(Uri.parse(url), body: {
//         'user_id': pref.getString("lid").toString()
//       });
//       var jsondata = json.decode(data.body);
//       String status = jsondata['status'];
//       print(status);
//
//       var arr = jsondata["data"];
//       print(arr);
//
//       messages.clear();
//
//       for (int i = 0; i < arr.length; i++) {
//         type.add(arr[i]['type'].toString());
//         time.add(arr[i]['time'].toString());
//         message.add(arr[i]['msg']);
//         date.add(arr[i]['date'].toString());
//
//         if (arr[i]['type'].toString() == "user") {
//           messages.add(ChatMessage(
//               messageContent: arr[i]['msg'], messageType: "sender"));
//         } else {
//           messages.add(ChatMessage(
//               messageContent: arr[i]['msg'], messageType: "receiver"));
//         }
//       }
//
//       setState(() {
//         type_ = type;
//         time_ = time;
//         message_ = message;
//         date_ = date;
//         messages = messages;
//       });
//
//       print(status);
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//     }
//   }
//
//   Future<void> sendMessage() async {
//     String message = te_message.text.toString();
//
//     if (message.isEmpty) return;
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("ip").toString();
//       String url = ip + "/add_chat";
//
//       var data = await http.post(Uri.parse(url), body: {
//         'message': message,
//         'user_id': pref.getString("lid").toString()
//       });
//       var jsondata = json.decode(data.body);
//       String status = jsondata['status'];
//
//       te_message.text = "";
//       setState(() {});
//
//       print("Message sent: $status");
//     } catch (e) {
//       print("Error sending message ------------------- " + e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.push(context, MaterialPageRoute(builder: (context) => userhomesub()));
//         return true;
//       },
//       child: Scaffold(
//         backgroundColor: Color.fromARGB(255, 228, 213, 231),
//         appBar: AppBar(
//           title: Row(
//             children: [
//               Text(
//                 name,
//                 style: TextStyle(color: Colors.white),
//               ),
//               if (_isListening)
//                 Padding(
//                   padding: const EdgeInsets.only(left: 8.0),
//                   child: Row(
//                     children: [
//                       Icon(Icons.mic, color: Colors.red, size: 20),
//                       SizedBox(width: 4),
//                       Text(
//                         'Listening...',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 12,
//                           fontStyle: FontStyle.italic,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//             ],
//           ),
//           leading: IconButton(
//             icon: Icon(Icons.arrow_back),
//             onPressed: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => userhomesub()));
//             },
//           ),
//         ),
//         body: Stack(
//           children: <Widget>[
//             ListView.builder(
//               itemCount: messages.length,
//               shrinkWrap: true,
//               padding: EdgeInsets.only(top: 10, bottom: 50),
//               physics: ScrollPhysics(),
//               itemBuilder: (context, index) {
//                 return Container(
//                   padding: EdgeInsets.only(left: 14, right: 14, top: 10, bottom: 10),
//                   child: Align(
//                     alignment: (messages[index].messageType == "receiver"
//                         ? Alignment.topLeft
//                         : Alignment.topRight),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(20),
//                         color: (messages[index].messageType == "receiver"
//                             ? Colors.grey.shade200
//                             : Colors.blue[200]),
//                       ),
//                       padding: EdgeInsets.all(16),
//                       child: Text(
//                         messages[index].messageContent,
//                         style: TextStyle(fontSize: 15),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//             Align(
//               alignment: Alignment.bottomLeft,
//               child: Container(
//                 padding: EdgeInsets.only(left: 10, bottom: 10, top: 10),
//                 height: 60,
//                 width: double.infinity,
//                 color: Colors.white,
//                 child: Row(
//                   children: <Widget>[
//                     // Mic Button
//                     GestureDetector(
//                       onTap: () {
//                         if (_isListening) {
//                           _stopListening();
//                         } else {
//                           _startListening();
//                         }
//                       },
//                       onLongPress: () {
//                         _startListening();
//                       },
//                       child: Container(
//                         height: 40,
//                         width: 40,
//                         decoration: BoxDecoration(
//                           color: _isListening ? Colors.red : Colors.blue,
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         child: Icon(
//                           _isListening ? Icons.mic_off : Icons.mic,
//                           color: Colors.white,
//                           size: 22,
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 10),
//                     Expanded(
//                       child: TextField(
//                         controller: te_message,
//                         decoration: InputDecoration(
//                           hintText: _isListening ? "Listening..." : "Write message...",
//                           hintStyle: TextStyle(color: Colors.black54),
//                           border: InputBorder.none,
//                         ),
//                         onSubmitted: (value) {
//                           if (value.isNotEmpty) {
//                             sendMessage();
//                           }
//                         },
//                       ),
//                     ),
//                     SizedBox(width: 15),
//                     FloatingActionButton(
//                       onPressed: sendMessage,
//                       child: Icon(
//                         Icons.send,
//                         color: Colors.white,
//                         size: 18,
//                       ),
//                       backgroundColor: Colors.cyan,
//                       elevation: 0,
//                       mini: true,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }














import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:legaladvisor/user/userhome.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:speech_to_text/speech_recognition_result.dart';

void main() {
  runApp(const MyChatboyApp());
}

class MyChatboyApp extends StatelessWidget {
  const MyChatboyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Legal Assistant',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        fontFamily: 'Inter',
      ),
      home: const MyChatPage(title: 'AI Legal Assistant'),
    );
  }
}

class MyChatPage extends StatefulWidget {
  const MyChatPage({super.key, required this.title});

  final String title;

  @override
  State<MyChatPage> createState() => _MyChatPageState();
}

class ChatMessage {
  String messageContent;
  String messageType;

  ChatMessage({required this.messageContent, required this.messageType});
}

class _MyChatPageState extends State<MyChatPage> {
  int _counter = 0;
  String name = "User";
  bool _isD = false;

  // Speech to Text variables
  stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;
  String _recognizedText = '';
  bool _speechAvailable = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _initSpeech();
  }

  // Initialize speech to text
  void _initSpeech() async {
    _speechAvailable = await _speech.initialize(
      onStatus: (status) {
        print('Speech status: $status');
        setState(() {
          if (status == 'done' || status == 'notListening') {
            _isListening = false;
          }
        });
      },
      onError: (error) {
        print('Speech error: $error');
        setState(() {
          _isListening = false;
        });
      },
    );

    if (_speechAvailable) {
      print('Speech to text is available');
    } else {
      print('Speech to text is not available');
    }
  }

  // Start listening to speech
  void _startListening() async {
    if (!_speechAvailable) {
      print('Speech not available');
      return;
    }

    setState(() {
      _isListening = true;
      _recognizedText = '';
    });

    await _speech.listen(
      onResult: _onSpeechResult,
      listenFor: Duration(seconds: 30),
      pauseFor: Duration(seconds: 5),
      localeId: 'en_US',
      cancelOnError: true,
      partialResults: true,
    );
  }

  // Stop listening to speech
  void _stopListening() async {
    await _speech.stop();
    setState(() {
      _isListening = false;
      if (_recognizedText.isNotEmpty) {
        te_message.text = _recognizedText;
      }
    });
  }

  // Handle speech recognition result
  void _onSpeechResult(SpeechRecognitionResult result) {
    setState(() {
      _recognizedText = result.recognizedWords;
      if (result.finalResult) {
        te_message.text = _recognizedText;
        _stopListening();
      }
    });
  }

  @override
  void dispose() {
    _isD = true;
    if (_isListening) {
      _speech.stop();
    }
    _scrollController.dispose();
    super.dispose();
  }

  _MyChatPageState() {
    Timer.periodic(Duration(seconds: 2), (_) {
      if (_isD == false) {
        view_message();
      }
    });
  }

  List<ChatMessage> messages = [];

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  TextEditingController te_message = TextEditingController();

  List<String> type_ = <String>[];
  List<String> time_ = <String>[];
  List<String> message_ = <String>[];
  List<String> date_ = <String>[];

  Future<void> view_message() async {
    final pref = await SharedPreferences.getInstance();
    name = "Legal Assistant";

    List<String> type = <String>[];
    List<String> time = <String>[];
    List<String> message = <String>[];
    List<String> date = <String>[];

    try {
      final pref = await SharedPreferences.getInstance();
      String urls = pref.getString('ip').toString();
      String url = '$urls/view_chat';

      var data = await http.post(Uri.parse(url), body: {
        'user_id': pref.getString("lid").toString()
      });
      var jsondata = json.decode(data.body);
      String status = jsondata['status'];
      print(status);

      var arr = jsondata["data"];
      print(arr);

      messages.clear();

      for (int i = 0; i < arr.length; i++) {
        type.add(arr[i]['type'].toString());
        time.add(arr[i]['time'].toString());
        message.add(arr[i]['msg']);
        date.add(arr[i]['date'].toString());

        if (arr[i]['type'].toString() == "user") {
          messages.add(ChatMessage(
              messageContent: arr[i]['msg'], messageType: "sender"));
        } else {
          messages.add(ChatMessage(
              messageContent: arr[i]['msg'], messageType: "receiver"));
        }
      }

      setState(() {
        type_ = type;
        time_ = time;
        message_ = message;
        date_ = date;
        messages = messages;
      });

      // Scroll to bottom when new messages arrive
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });

      print(status);
    } catch (e) {
      print("Error ------------------- " + e.toString());
    }
  }

  Future<void> sendMessage() async {
    String message = te_message.text.toString();

    if (message.isEmpty) return;

    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("ip").toString();
      String url = ip + "/add_chat";

      var data = await http.post(Uri.parse(url), body: {
        'message': message,
        'user_id': pref.getString("lid").toString()
      });
      var jsondata = json.decode(data.body);
      String status = jsondata['status'];

      te_message.text = "";
      setState(() {});

      print("Message sent: $status");
    } catch (e) {
      print("Error sending message ------------------- " + e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.push(context, MaterialPageRoute(builder: (context) => userhomesub()));
        return true;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFF),
        appBar: AppBar(
          backgroundColor: const Color(0xFF6A11CB),
          title: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Colors.white, Colors.blue.shade100],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Icon(
                  Icons.gavel_rounded,
                  color: const Color(0xFF6A11CB),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Legal Assistant',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (_isListening)
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.red,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Listening...',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => userhomesub()));
            },
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
          elevation: 8,
          shadowColor: Colors.purple.withOpacity(0.3),
        ),
        body: Column(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFFF8FAFF),
                      const Color(0xFFE8F4FD),
                      const Color(0xFFF3E5F5),
                    ],
                  ),
                ),
                child: messages.isEmpty
                    ? Center(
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
                        'Start a conversation',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple.shade700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Ask me anything about legal matters',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                )
                    : ListView.builder(
                  controller: _scrollController,
                  itemCount: messages.length,
                  shrinkWrap: true,
                  padding: const EdgeInsets.all(16),
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    bool isSender = messages[index].messageType == "sender";
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: isSender
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                        children: [
                          if (!isSender)
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    const Color(0xFF6A11CB),
                                    Colors.pink.shade400,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                              child: Icon(
                                Icons.gavel_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          if (!isSender) const SizedBox(width: 8),
                          Flexible(
                            child: Container(
                              constraints: BoxConstraints(
                                maxWidth: MediaQuery.of(context).size.width * 0.75,
                              ),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: isSender
                                      ? [
                                    const Color(0xFF6A11CB),
                                    Colors.blue.shade400,
                                  ]
                                      : [
                                    Colors.white,
                                    Colors.grey.shade50,
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: isSender
                                        ? Colors.blue.withOpacity(0.2)
                                        : Colors.grey.withOpacity(0.1),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Text(
                                messages[index].messageContent,
                                style: TextStyle(
                                  fontSize: 15,
                                  color: isSender
                                      ? Colors.white
                                      : Colors.grey.shade800,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ),
                          if (isSender) const SizedBox(width: 8),
                          if (isSender)
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.blue.shade400,
                                    Colors.cyan.shade400,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                              child: Icon(
                                Icons.person,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [
                  // Speech Button
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: _isListening
                          ? LinearGradient(
                        colors: [Colors.red.shade400, Colors.pink.shade400],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                          : LinearGradient(
                        colors: [const Color(0xFF6A11CB), Colors.blue.shade400],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: _isListening
                              ? Colors.red.withOpacity(0.3)
                              : Colors.blue.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: IconButton(
                      onPressed: () {
                        if (_isListening) {
                          _stopListening();
                        } else {
                          _startListening();
                        }
                      },
                      icon: Icon(
                        _isListening ? Icons.mic_off : Icons.mic,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: Colors.blue.shade100,
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        controller: te_message,
                        decoration: InputDecoration(
                          hintText: _isListening ? "Listening..." : "Type your legal question...",
                          hintStyle: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 15,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          suffixIcon: te_message.text.isNotEmpty
                              ? IconButton(
                            onPressed: () {
                              te_message.clear();
                              setState(() {});
                            },
                            icon: Icon(
                              Icons.clear,
                              color: Colors.grey.shade500,
                            ),
                          )
                              : null,
                        ),
                        style: TextStyle(
                          color: Colors.grey.shade800,
                          fontSize: 15,
                        ),
                        maxLines: 3,
                        minLines: 1,
                        onSubmitted: (value) {
                          if (value.isNotEmpty) {
                            sendMessage();
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [const Color(0xFF6A11CB), Colors.pink.shade400],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purple.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: IconButton(
                      onPressed: sendMessage,
                      icon: const Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 24,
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
}