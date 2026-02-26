import 'package:flutter/material.dart';


import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'advhome.dart';
void main(){
  runApp(casepriorityprediction());
}

class casepriorityprediction extends StatelessWidget {
  const casepriorityprediction({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: caseprioritypredictionsub(),);
  }
}

class caseprioritypredictionsub extends StatefulWidget {
  const caseprioritypredictionsub({Key? key}) : super(key: key);

  @override
  State<caseprioritypredictionsub> createState() => _State();
}

class _State extends State<caseprioritypredictionsub> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
