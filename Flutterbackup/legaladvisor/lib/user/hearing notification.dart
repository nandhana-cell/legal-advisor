import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;


void main(){
  runApp(hearingnotification());
}

class hearingnotification extends StatelessWidget {
const hearingnotification({Key? key}) : super(key: key);

@override
Widget build(BuildContext context) {
return MaterialApp(home: hearingnotificationsub(),);
}
}

class hearingnotificationsub extends StatefulWidget {
const hearingnotificationsub({Key? key}) : super(key: key);

@override
State<hearingnotificationsub> createState() => _State();
}

class _State extends State<hearingnotificationsub> {
@override
Widget build(BuildContext context) {
return const Placeholder();
}
}
