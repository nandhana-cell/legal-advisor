import 'package:flutter/material.dart';

void main(){
  runApp(smartlegalchatbot());
}
class smartlegalchatbot extends StatelessWidget {
  const smartlegalchatbot({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: smartlegalchatbotsub(),);
  }
}

class smartlegalchatbotsub extends StatefulWidget {
  const smartlegalchatbotsub({Key? key}) : super(key: key);

  @override
  State<smartlegalchatbotsub> createState() => _State();
}

class _State extends State<smartlegalchatbotsub> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
