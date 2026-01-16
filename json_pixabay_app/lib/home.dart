import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  //property
  late List data; // 뭐가 들어올지 몰라서 generic 안 씀 = dynamic

  @override
  void initState() {
    super.initState();
    data = []; // floating btn 을 눌렀을때 데이터를 받아 올거니까 데이터 안넣음.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('KaKao Rest API Exercise'),
        backgroundColor: const Color.fromARGB(213, 255, 236, 154),
        centerTitle: true,
      ),
      body: Center(
        child: data.isEmpty
            ? Text(
                '데이터가 없습니다.',
                style: TextStyle(fontSize: 20, color: Colors.black54),
                textAlign: TextAlign.center,
              )
            : ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 0, 0, 12),
                      child: Row(
                        children: [
                          data[index]['thumbnail'].isEmpty
                              ? Icon(Icons.exit_to_app)
                              : Image.network(
                                  data[index]['thumbnail'],
                                  height: 120,
                                  width: 100,
                                ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                data[index]['title'].toString().length < 26
                                    ? Text(
                                        data[index]['title'],
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      )
                                    : Text(
                                        data[index]['title']
                                            .toString()
                                            .replaceRange(
                                              26,
                                              data[index]['title']
                                                  .toString()
                                                  .length,
                                              '...',
                                            ),
                                      ),
                                Text(data[index]['publisher']),
                                Text(
                                  data[index]['authors'].toString().substring(
                                    1,
                                    data[index]['authors'].toString().length -
                                        1,
                                  ),
                                ),
                                Text(
                                  data[index]['sale_price'] == -1
                                      ? "구매 불가"
                                      : data[index]['sale_price'].toString(),
                                ),
                                Text(
                                  data[index]['contents'],
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => getJSONData(),
        backgroundColor: Colors.lightGreen,
        foregroundColor: Colors.white,
        child: Icon(Icons.file_download),
      ),
    );
  } // build

  // ====functions====
  // request to server
  Future<void> getJSONData() async {
    var url = Uri.parse(
      'https://dapi.kakao.com/v3/search/book?target=title&query=Flutter',
    );
    var response = await http.get(
      url,
      headers: {"Authorization": "KakaoAK a459f361dbdf3f0ef2768e78b5feb114"},
    );
    print(response.body); // 데이터 확인
    var dataConvertedJSON = json.decode(
      utf8.decode(response.bodyBytes),
    ); //  utf-8로 되어있어서 // body는 8비트 한글은 두자가 하나 그래서 bodyBytes사용

    List result =
        dataConvertedJSON['documents']; // 시작이 List가 아닌 map key식이기 때문에 documents작성
    data.addAll(result); // list to list = addAll
    for (var i in result) {
      print(i);
    }

    setState(() {});
  }
} // class
