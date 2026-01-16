import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:json_pixabay_pub_app/service/color_convert.dart';
import 'package:http/http.dart' as http;
import 'package:json_pixabay_pub_app/view/second.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // ===== property ==========

  // For publisher

  List title = []; // json 에서 받아올 title

  // 초기 로딩 여유
  bool _isInitLoading = true;

  // color convert
  ColorConvert colorConvert = ColorConvert();

  @override
  void initState() {
    super.initState();
    _initData(); // 비동기 초기화 함수
  }

  // 두개의 API를 모두 받은 뒤에만 화면을 그리게 하는 초기화 함수
  Future<void> _initData() async {
    // 픽사베이, 내 데이터 두개를 가져와야 함. = 둘 다 정상 작동을 해야 함.
    try {
      // 둘 다 이상이 없을 때 쓰는 방식.
      await getTitleData();
    } catch (e) {
      // 에러일 때
      debugPrint('init error: $e');
    } finally {
      // 무조건 실행
      if (mounted) {
        _isInitLoading = false;
        setState(() {});
      }
    }
  }

  /*  mounted : 개발자가 선언하는 변수가 아니고 
    statefulWidget의 state 클랙스가 기본으로 제공하는 property(변수)
    - 화면이 살아 있을 경우 true
    - dispose()가 호출되어 화면이 사라지면 false 
    를 판단.
*/

  Future<void> getTitleData() async {
    var url = Uri.parse('https://zeushahn.github.io/Test/movies.json');
    var response = await http.get(url);

    var dataConvertedJSON = json.decode(utf8.decode(response.bodyBytes));

    List results = dataConvertedJSON['results'];
    title.clear();
    title.addAll(results);
  }

  @override
  Widget build(BuildContext context) {
    // 'ko', 'en',...

    // 초기 로딩 중에 아예 다른 화면만 보이게 하겠음.
    if (_isInitLoading) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('JSON Test'),
        centerTitle: true,
        toolbarHeight: 80,
        backgroundColor: Color.fromARGB(104, 96, 125, 139),
        foregroundColor: const Color.fromARGB(199, 0, 34, 51),
      ),
      body: Center(
        child: title.isEmpty
            ? Text('데이터가 없습니다.')
            : ListView.builder(
                itemCount: title.length,
                itemBuilder: (context, index) {
                  return Slidable(
                    endActionPane: ActionPane(
                      motion: Drawer(),
                      children: [
                        SlidableAction(
                          onPressed: (context) async {
                            await title.removeAt(index);
                            setState(() {});
                          },
                          backgroundColor: Colors.redAccent,
                          foregroundColor: Colors.white,
                          icon: Icons.delete_forever,
                          label: '영.원.히.삭.제',
                        ),
                      ],
                    ),
                    child: GestureDetector(
                      onTap: () => Get.to(Second()),
                      child: SizedBox(
                        height: 160,
                        child: Card(
                          color: pingpong(index),
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4),
                                child: ClipRRect(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    12,
                                  ),
                                  child: Image.network(title[index]['image']),
                                ),
                              ),
                              Text("   ${title[index]['title']}"),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  } // build

  // ============functions===============
  errorSnackBar() {
    Get.snackbar('warning', 'search...');
  }

  pingpong(int index) {
    return index.isEven
        ? const Color.fromARGB(232, 255, 208, 147)
        : const Color.fromARGB(216, 107, 161, 255);
  }
} // class
