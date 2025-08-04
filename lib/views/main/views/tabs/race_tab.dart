/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:37:13
 * @LastEditTime: 2024-10-22 20:24:27
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/main/views/tabs/race_tab.dart
 */
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mitao_app/assets/styles.dart';
import 'package:mitao_app/components/short_widget/search_entry_cell.dart';
import 'package:mitao_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/comics/comics_classify.dart';
import 'package:mitao_app/routes/routes.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/comics/comics_type1.dart';
import 'package:mitao_app/views/comics/comics_type2.dart';
import 'package:mitao_app/views/comics/comics_type3.dart';

class RaceTab extends StatefulWidget {
  const RaceTab({super.key});

  @override
  State createState() => _RaceTab();
}

class _RaceTab extends State<RaceTab> with SingleTickerProviderStateMixin {
  List<ComicsClassify> _tabs = [];
  late TabController tabController;
  Future initdata() async {
    final classifys = await httpInstance.get<ComicsClassify>(
        url: '/comics/other/classList', complete: ComicsClassify.fromJson);
    if (classifys != null) {
      setState(() {
        _tabs = classifys;
        tabController = TabController(length: _tabs.length, vsync: this);
      });
    }
  }

  @override
  void initState() {
    initdata();
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  Widget buildTabbar() {
    final indicatorColor = Styles.color.primary;
    final fontSize = Styles.fontSize.lm;
    final unselectedColor = Styles.color.primaryText;
    final selectedStyle = TextStyle(
      color: indicatorColor,
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: fontSize,
    );
    return TabBar(
        controller: tabController,
        tabAlignment: TabAlignment.start,
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        isScrollable: true,
        dividerHeight: 0,
        indicator: EasyFixedIndicator(
          color: indicatorColor,
          width: 10.w,
          height: 3.w,
        ),
        indicatorPadding: EdgeInsets.only(bottom: 6.w),
        labelColor: indicatorColor,
        indicatorWeight: 1,
        labelPadding: EdgeInsets.only(right: 20.w),
        tabs: _tabs.map((v) => Tab(text: '${v.title}')).toList());
  }

  Widget initTemplate(int type, int classId) {
    if (type == 1) return const ComicsType1();
    if (type == 2) {
      return ComicsType2(
        classId: classId,
      );
    }
    return const ComicsType3();
  }

  Widget _buildSearch() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 316.w,
          child: const SearchEntryCell(
            searchType: 3,
          ),
        ),
        Image.asset('assets/search/ic_book.png', width: 38.w, height: 38.w)
            .onTap(() => Get.toNamed(Routes.bookshelf)),
      ],
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: tabController,
      children: _tabs.map((v) {
        return initTemplate(v.type!, v.classId!);
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: Styles.color.bgColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 14.w),
            _buildSearch().baseMarginHorizontal,
            _tabs.isNotEmpty
                ? buildTabbar().baseMarginLt
                : const SizedBox.shrink(),
            Expanded(
                child: _tabs.isNotEmpty
                    ? _buildTabBarView()
                    : const SizedBox.shrink())
          ],
        ),
      ),
    );
  }
}
