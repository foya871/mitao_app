import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mitao_app/modules/daily_tasks/view.dart';
import 'package:mitao_app/modules/sigin_in_integral_prize_exchange/view.dart';
import 'package:mitao_app/modules/sign_in/view.dart';
import 'package:mitao_app/views/mine/share/views/share_item_pic_page.dart';

class WelfarePage extends StatefulWidget {
  const WelfarePage({super.key, this.pageIndex = 0});

  final int pageIndex;

  @override
  State<WelfarePage> createState() => _WelfarePageState();
}

class _WelfarePageState extends State<WelfarePage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  late int _currentTabIndex;

  @override
  void initState() {
    super.initState();
    tabController =
        TabController(initialIndex: widget.pageIndex, length: 2, vsync: this);

    _currentTabIndex = widget.pageIndex;

    tabController.addListener(() {
      setState(() {
        _currentTabIndex = tabController.index;
      });
    });
  }

  Widget _buildTabbar() {
    Color redColor = const Color(0xffdd001b);

    TextStyle unStyle = _currentTabIndex == 0
        ? TextStyle(
            fontSize: 16.w, color: Colors.white, fontWeight: FontWeight.w400)
        : TextStyle(
            fontSize: 16.w,
            color: const Color(0xff333333),
            fontWeight: FontWeight.w400,
          );

    TextStyle style = _currentTabIndex == 0
        ? const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 16,
          )
        : TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: redColor);

    Color indicatorColor = _currentTabIndex == 0 ? Colors.white : redColor;

    return TabBar(
        controller: tabController,
        labelStyle: style,
        unselectedLabelStyle: unStyle,
        indicatorColor: indicatorColor,
        indicatorWeight: 3.0,
        indicatorPadding: const EdgeInsets.symmetric(horizontal: 16.0),
        dividerColor: Colors.transparent,
        dividerHeight: 0,
        tabAlignment: TabAlignment.fill,
        labelPadding: const EdgeInsets.symmetric(horizontal: 4),
        tabs: const [
          Tab(
            text: '福利任务',
          ),
          Tab(
            text: '推广赚钱',
          ),
        ]);
  }
  // color: const Color(0xffF0F2F4),

  Widget _buildTask() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        children: [
          SignIn(),
          SizedBox(
            height: 10,
          ),
          DailyTasks(),
          SizedBox(
            height: 10,
          ),
          SignInIntegralPrizeExchangeView()
        ],
      ),
    );
  }

  Widget _buildShare() {
    return Stack(
      children: [
        Image.asset('assets/mine/img_share_exclusive_bg.jpg',
            width: double.maxFinite,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter),
        Positioned.fill(
            top: 0,
            left: 0,
            right: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(top: 0.w, left: 10.w, right: 10.w),
                  child: Image.asset('assets/mine/img_share_exclusive_top.png',
                      width: double.maxFinite,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter),
                ),
                ShareItemPicPage(),
                Container(
                  margin: EdgeInsets.only(
                      top: 20.w, left: 16.w, right: 16.w, bottom: 20.w),
                  child: Image.asset(
                      'assets/mine/img_share_exclusive_bottom.png',
                      width: double.maxFinite,
                      height: 259.w,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter),
                )
              ],
            ))
      ],
    );
  }

  // Widget _buildRecommend() {
  //   return Column(
  //     children: [
  //       const SysPartnerListView(
  //         title: "官方推荐",
  //         labelType: 1,
  //       ),
  //       SizedBox(height: 20.w),
  //       const SysPartnerListView(
  //         title: "热门应用",
  //         labelType: 0,
  //       ),
  //     ],
  //   );
  // }

  Widget _scaffoldWidget() {
    Color? scaffoldBackgroundColor =
        _currentTabIndex == 0 ? Colors.transparent : null;

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: _buildTabbar(),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: _currentTabIndex == 0 ? Colors.white : Colors.black,
            size: 18,
          ),
          onPressed: () {
            Get.back();
          },
        ),
        actions: [
          Container(
            width: 56.0,
          )
        ],
      ),
      body: CustomScrollView(
        primary: true,
        slivers: [
          SliverFillRemaining(
            fillOverscroll: true,
            child: TabBarView(controller: tabController, children: [
              SingleChildScrollView(
                  padding: const EdgeInsets.only(
                    top: 80,
                    bottom: 80,
                  ),
                  child: _buildTask()),
              SingleChildScrollView(
                  padding: const EdgeInsets.only(
                    top: 0,
                  ),
                  child: _buildShare()),
            ]),
          )
        ],
      ),
    );
  }

  Widget _zeroPage() {
    return Container(
      decoration: const BoxDecoration(
          color: Color(0xffF0F2F4),
          image: DecorationImage(
            image: AssetImage('assets/fuli/bg.png'),
            fit: BoxFit.contain,
            alignment: Alignment.topCenter,
          )),
      child: _scaffoldWidget(),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_currentTabIndex == 0) {
      return _zeroPage();
    }
    return _scaffoldWidget();
  }
}
