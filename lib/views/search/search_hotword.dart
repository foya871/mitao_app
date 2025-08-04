/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-19 17:08:20
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-23 16:57:35
 * @FilePath: /mitao_app/lib/src/modules/search/search_hotword.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:mitao_app/http/api/api.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/comics/comics_tag.dart';
import 'package:mitao_app/model/tag/classify_tags_model.dart';

import 'package:mitao_app/views/search/search_controller.dart';
import 'package:mitao_app/routes/routes.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchHotWord extends StatefulWidget {
  const SearchHotWord({
    super.key,
  });

  @override
  State<SearchHotWord> createState() => _SearchHotWord();
}

class _SearchHotWord extends State<SearchHotWord> {
  final List<ComicsTagModel> _tags = [];
  var searchType = 0;
  List<Tags> videotags = [];
  Future fetchAllTags(int mark) async {
    final r = await Api.fetchAllVideoTags(mark, true);
    if (r != null) {
      setState(() {
        videotags = r;
      });
    }
  }

  Future initComiclsTagdata() async {
    final comicstags = await httpInstance.get<ComicsTagModel>(
        url: '/comics/other/tagList',
        queryMap: {'isRecommend': true},
        complete: ComicsTagModel.fromJson);
    if (comicstags != null) {
      setState(() {
        _tags.addAll(comicstags);
      });
    }
  }

  @override
  void initState() {
    searchType = int.parse(Get.arguments);

    if (searchType == 3) {
      initComiclsTagdata();
    } else {
      if (searchType == 1 || searchType == 4) {
        fetchAllTags(1);
      } else {
        fetchAllTags(2);
      }
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final searchvc = Get.find<SearchPageController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.centerLeft,
          margin: EdgeInsets.only(top: 20.w, bottom: 10.w),
          child: Text(
            '热门标签',
            style: TextStyle(
              color: COLOR.hexColor('#333333'),
              fontSize: 16.w,
            ),
          ),
        ),
        searchType == 3
            ? Wrap(
                spacing: 8.w,
                runSpacing: 10.w,
                alignment: WrapAlignment.start,
                children: _tags
                    .map((e) => GestureDetector(
                          onTap: () {
                            searchvc.addHistory(e.title!);
                            Get.toNamed(Routes.searchresult, arguments: {
                              'word': e.title,
                              'searchType': searchType.toString()
                            });
                          },
                          child: Container(
                            height: 30.w,
                            padding: EdgeInsets.symmetric(
                                horizontal: 17.w, vertical: 6.w),
                            decoration: BoxDecoration(
                                color: COLOR.randomColor(),
                                borderRadius: BorderRadius.circular(4.w)),
                            child: Text(
                              e.title!,
                              style: TextStyle(
                                  color: Colors.white, fontSize: 12.w),
                            ),
                          ),
                        ))
                    .toList(),
              )
            : Wrap(
                spacing: 8.w,
                runSpacing: 10.w,
                alignment: WrapAlignment.start,
                children: videotags
                    .map((e) => GestureDetector(
                          onTap: () {
                            searchvc.addHistory(e.tagsTitle!);
                            Get.toNamed(Routes.searchresult, arguments: {
                              'word': e.tagsTitle,
                              'searchType': searchType.toString()
                            });
                          },
                          child: Container(
                            height: 30.w,
                            padding: EdgeInsets.symmetric(
                                horizontal: 17.w, vertical: 6.w),
                            decoration: BoxDecoration(
                                color: COLOR.randomColor(),
                                borderRadius: BorderRadius.circular(4.w)),
                            child: Text(
                              e.tagsTitle!,
                              style: TextStyle(
                                  color: Colors.white, fontSize: 12.w),
                            ),
                          ),
                        ))
                    .toList(),
              )
      ],
    );
  }
}
