import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // property
  late String result;

  @override
  void initState() {
    super.initState();
    result = "_______";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Flutter with Python")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(result),
            TextButton(onPressed: () => getJSONData(), child: Text('Connect')),
          ],
        ),
      ),
    );
  } // build

  // ====function====

  void getJSONData() async {
    var url = Uri.parse("http://172.16.0.6:8000/items/");
    var response = await http.get(url);
    var dataConvertedJSON = json.decode(utf8.decode(response.bodyBytes));
    result = dataConvertedJSON['message'];
    setState(() {});
  }
} // class
