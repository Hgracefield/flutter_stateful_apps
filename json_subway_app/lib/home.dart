import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Property
  late List data;
  late TextEditingController textEditingController;
  late String stationName;

  @override
  void initState() {
    super.initState();
    data = [];
    textEditingController = TextEditingController();
    stationName = '강남'; // 기본값으로 사용.
    textEditingController.text = stationName;

    getJSONData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        title: Center(
          child: Column(
            children: [
              Text('Seoul Subway'),
              TextField(
                controller: textEditingController,
                decoration: InputDecoration(hintText: '지하철 역명을 입력하세요'),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              stationName = textEditingController.text.trim();
              // getJSONData();
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Center(
        child: data.isEmpty
            ? CircularProgressIndicator()
            : ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: Column(
                      children: [
                        Text('열차 구분 : ${data[index]['updownLine']}'),
                        Text('열차 방면 : ${data[index]['trainLineNm']}'),
                        Text('현재 위치 : ${data[index]['arvlMsg3']}'),
                        Text('도착 시간 : ${data[index]['arvlMsg2']}'),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  } // build

  // ==========functions============

  Future getJSONData() async {
    var url = Uri.parse(
      'http://swopenAPI.seoul.go.kr/api/subway/716b49524b68757337336e62447474/json/realtimeStationArrival/1/5/$stationName',
    );

    var response = await http.get(url);
    print(response.body);
    var dataConvertedData = json.decode(utf8.decode(response.bodyBytes));
    List result = dataConvertedData['realtimeArrivalList'];

    data.clear();
    data.addAll(result);
    print(data);
    setState(() {});
  }
} // class
