import 'package:flutter/material.dart';


import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

void main(){
  runApp(addadvocate());
}
class addadvocate extends StatelessWidget {
  const addadvocate({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: addadvocatesub(),);
  }
}

class addadvocatesub extends StatefulWidget {
  const addadvocatesub({Key? key}) : super(key: key);

  @override
  State<addadvocatesub> createState() => _State();
}

class _State extends State<addadvocatesub> {
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
