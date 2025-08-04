import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:mitao_app/utils/color.dart';
import 'package:mitao_app/utils/extension.dart';
import 'package:mitao_app/views/community/views/blogger_video_vertical_list_page.dart';

class BloggerVideoVerticalClassifyPage extends StatefulWidget {
  const BloggerVideoVerticalClassifyPage({super.key, required this.userId});

  final int userId;

  @override
  State createState() => _BloggerVideoVerticalClassifyPageState();
}

class _BloggerVideoVerticalClassifyPageState
    extends State<BloggerVideoVerticalClassifyPage>
    with SingleTickerProviderStateMixin {
  var selectedIndex = 0;
  late TabController tabController = TabController(length: 2, vsync: this);

  Widget _buildTabBar() {
    return Row(
      children: <Widget>[
        Text(
          '创建的播单',
          style: TextStyle(
            color: selectedIndex == 0 ? COLOR.color_D8201D : COLOR.color_333333,
            fontSize: 14.w,
          ),
        ).marginOnly(left: 14.w).onOpaqueTap(() {
          setSelectedIndex(0);
        }),
        Text(
          '收藏的播单',
          style: TextStyle(
            color: selectedIndex == 1 ? COLOR.color_D8201D : COLOR.color_333333,
            fontSize: 14.w,
          ),
        ).marginOnly(left: 8.w).onOpaqueTap(() {
          setSelectedIndex(1);
        }),
      ],
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: tabController,
      children: <Widget>[
        BloggerVideoVerticalListPage(
          dataType: 1,
          userId: widget.userId,
        ).marginOnly(top: 15.w),
        BloggerVideoVerticalListPage(
          dataType: 2,
          userId: widget.userId,
        ).marginOnly(top: 15.w),
      ],
    );
  }

  Future setSelectedIndex(int index) async {
    selectedIndex = index;
    setTabIndex(index);
  }

  void setTabIndex(int index) {
    setState(() {
      tabController.animateTo(index);
    });
  }

  @override
  void initState() {
    super.initState();
    tabController.addListener(() {
      selectedIndex = tabController.index;
      setTabIndex(selectedIndex);
    });
  }

  @override
  void dispose() {
    tabController.removeListener(() {});
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        _buildTabBar(),
        Expanded(
          child: _buildTabBarView(),
        ),
      ],
    );
  }
}
