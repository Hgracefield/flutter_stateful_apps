import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // property
  late List data;
  late TextEditingController searchController;
  late ScrollController scrollController;
  late int page; // 카카오는 페이지로 이뤄져있음.

  @override
  void initState() {
    super.initState();
    data = [];
    searchController = TextEditingController();
    scrollController = ScrollController();
    page = 1;
    scrollController.addListener(() {
      // 리스트의 마지막일 경우
      // 스크롤을 마지막 까지 가져갔을때 다음페이지 열리는걸 감지
      if (scrollController.offset >=
              scrollController.position.maxScrollExtent &&
          !scrollController.position.outOfRange) {
        page++;
        getJSONData();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 30, 12, 0),
            child: TextField(
              controller: searchController,
              onSubmitted: (value) {
                data.clear();
                getJSONData();
              },
              decoration: InputDecoration(hintText: '검색어를 입력하세요.'),
            ),
          ),
          data.isEmpty
              ? Text('데이터가 없습니다.')
              : Expanded(
                  child: ListView.builder(
                    controller: scrollController,
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      return Card(
                        child: Row(
                          children: [
                            data[index]['thumbnail'].isEmpty
                                ? Icon(Icons.book_online, size: 120)
                                : Image.network(
                                    data[index]['thumbnail'],
                                    height: 120,
                                    width: 120,
                                  ),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    data[index]['title'].toString(),
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    data[index]['authors'] == null
                                        ? '저자 정보 없음'
                                        : data[index]['authors'].join(','),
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
                      );
                    },
                  ),
                ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (searchController.text.trim().isNotEmpty) {
            page = 1;
            data.clear();
            getJSONData();
          } else {
            errorSnackbar();
          }
        },

        backgroundColor: Colors.black54,
        foregroundColor: Colors.amber,
        child: Icon(Icons.file_download),
      ),
    );
  } // build

  // ======= functions ========
  Future<void> getJSONData() async {
    var url = Uri.parse(
      'https://dapi.kakao.com/v3/search/book?target=title&page=$page&query=${searchController.text.trim()}',
    );

    var response = await http.get(
      url,
      headers: {"Authorization": "KakaoAK a459f361dbdf3f0ef2768e78b5feb114"},
    );
    print(response.body);

    var dataConvertedJSON = json.decode(utf8.decode(response.bodyBytes));

    List result = dataConvertedJSON['documents'];
    data.addAll(result);
    setState(() {});
  }

  errorSnackbar() {
    Get.snackbar('경고', '검색어를 입력하세요.');
  }
} // class
