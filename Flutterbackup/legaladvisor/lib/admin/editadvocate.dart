import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

void main(){
  runApp(editadvocate());
}
class editadvocate extends StatelessWidget {
  const editadvocate({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: editadvocatesub(),);
  }
}

class editadvocatesub extends StatefulWidget {
  const editadvocatesub({Key? key}) : super(key: key);

  @override
  State<editadvocatesub> createState() => _State();
}

class _State extends State<editadvocatesub> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
