import 'package:flutter/material.dart';
import 'package:legaladvisor/admin/adminhome.dart';
import 'package:legaladvisor/admin/viewcaserequest.dart';
import 'package:legaladvisor/admin/viewcases.dart';
import 'package:legaladvisor/admin/viewcomplaint.dart';
import 'package:legaladvisor/admin/viewdailyreport.dart';
import 'package:legaladvisor/admin/viewfeedback.dart';
import 'package:legaladvisor/advocate/view%20profile.dart';
import 'package:legaladvisor/login.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'admin/viewadvocateandverify.dart';
import 'admin/viewuser.dart';

void main(){
  runApp(mains());
}


class mains extends StatelessWidget {
  const mains({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: mainssub(),);
  }
}

class mainssub extends StatefulWidget {
  const mainssub({Key? key}) : super(key: key);

  @override
  State<mainssub> createState() => _State();
}

class _State extends State<mainssub> {
  TextEditingController name=TextEditingController(text:"192.168.85.64");
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Legal advisor"),),
      body: Center(child:
    Column(
    children: [
    TextField(controller: name,decoration: InputDecoration(hintText: 'name',border: OutlineInputBorder()),),
    ElevatedButton(onPressed:()async{
      print("name,${name.text}");
      SharedPreferences sh= await SharedPreferences.getInstance();
      sh.setString("ip","http://${name.text}:7000");
      Navigator.push(context,MaterialPageRoute(builder:(context)=>LoginApp()));

    }, child: Text("submit"))
    ],
    ),
    ),
    );

  }
}
