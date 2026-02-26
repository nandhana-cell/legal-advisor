import 'package:flutter/material.dart';


void main(){
  runApp(editcase());
}
class editcase extends StatelessWidget {
  const editcase({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: editcasesub(),);
  }
}

class editcasesub extends StatefulWidget {
  const editcasesub({Key? key}) : super(key: key);

  @override
  State<editcasesub> createState() => _State();
}

class _State extends State<editcasesub> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
