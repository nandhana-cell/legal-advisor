import 'package:flutter/material.dart';


import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;


void main(){
  runApp(sentimentanalysisreport());
}

class sentimentanalysisreport extends StatelessWidget {
const sentimentanalysisreport({Key? key}) : super(key: key);

@override
Widget build(BuildContext context) {
return MaterialApp(home: sentimentanalysisreportsub(),);
}
}

class sentimentanalysisreportsub extends StatefulWidget {
const sentimentanalysisreportsub({Key? key}) : super(key: key);

@override
State<sentimentanalysisreportsub> createState() => _State();
}

class _State extends State<sentimentanalysisreportsub> {
@override
Widget build(BuildContext context) {
return const Placeholder();
}
}
