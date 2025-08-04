import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitao_app/components/ImageView.dart';
import 'package:mitao_app/components/ad_banner/ad_banner.dart';
import 'package:mitao_app/http/service/api_service.dart';
import 'package:mitao_app/model/mine/official_community_model.dart';
import 'package:mitao_app/model/sys_partner_classify_model/sys_partner_classify_model.dart';
import 'package:collection/collection.dart';
import 'package:mitao_app/model/sys_partner_model/sys_partner_model.dart';
import 'package:mitao_app/utils/ad_jump.dart';

class AppsTab extends StatefulWidget {
  const AppsTab({super.key});

  @override
  State<AppsTab> createState() => _AppsTabState();
}

class _AppsTabState extends State<AppsTab> with TickerProviderStateMixin {
  late TabController _tabController;

  List<SysPartnerClassifyModel> _partnerClassifyList = [];

  OfficialCommunityModel? business;

  int activeIndex = 0;

  @override
  void initState() {
    super.initState();
    _fetchPartnerClassifyList();
    _fetchOfficialCommunityList();
  }

  void _fetchOfficialCommunityList() async {
    try {
      final response = await httpInstance.get(
        url: 'sys/group/list',
        complete: OfficialCommunityModel.fromJson,
      );
      if (response != null && response.isNotEmpty) {
        final tg =
            response.firstWhere((e) => e.groupType == 1 && e.name == "商务合作");
        if (tg != null) {
          setState(() {
            business = tg;
          });
        }
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void _fetchPartnerClassifyList() async {
    final self = this;
    try {
      List<SysPartnerClassifyModel> list = await httpInstance.get(
          url: "sys/partner/classifyList",
          complete: SysPartnerClassifyModel.fromJson);
      if (list.isNotEmpty) {
        setState(() {
          _partnerClassifyList = list;
          _tabController = TabController(length: list.length, vsync: self);
          _tabController.addListener(() {
            _onTabChanged(_tabController.index);
          });
        });
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void _onTabChanged(int index) {
    setState(() {
      activeIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _partnerClassifyList.isEmpty
        ? Container()
        : Scaffold(
            appBar: AppBar(
              leadingWidth: 0,
              title: SizedBox(
                width: double.infinity,
                child: TabBar(
                    controller: _tabController,
                    indicatorAnimation: TabIndicatorAnimation.linear,
                    tabAlignment: TabAlignment.start,
                    isScrollable: true,
                    dividerHeight: 0,
                    unselectedLabelStyle: TextStyle(
                      color: const Color(0xff000000),
                      fontSize: 13.w,
                    ),
                    labelStyle: TextStyle(
                        fontSize: 13.w,
                        color: const Color(0xfffefffe),
                        fontWeight: FontWeight.w600),
                    indicator: BoxDecoration(
                      color: const Color(0xfff50b4c),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    indicatorPadding: EdgeInsets.only(
                      left: -8.w,
                      right: -8.w,
                      top: 9.w,
                      bottom: 10.w,
                    ),
                    overlayColor: WidgetStateProperty.all(Colors.transparent),
                    indicatorSize: TabBarIndicatorSize.label,
                    // indicatorColor: const Color(0xfff50b4c),
                    labelPadding: EdgeInsets.only(
                      left: 10.w,
                      right: 10.w,
                      top: 0,
                      bottom: 0,
                    ),
                    tabs: _partnerClassifyList
                        .mapIndexed((index, v) => Tab(
                              text: v.classifyTitle,
                            ))
                        .toList()
                    // .mapIndexed((index, e) => Tab(
                    //       // height: 31.w,
                    //       child: Container(
                    //         height: 31.w,
                    //         // width: double.infinity,
                    //         alignment: Alignment.center,
                    //         decoration: BoxDecoration(
                    //           color: index == _tabController.index
                    //               ? const Color(0xfff50b4c)
                    //               : const Color(0xffe3e3e3),
                    //           borderRadius: BorderRadius.all(
                    //             Radius.circular(6.r),
                    //           ),
                    //         ),
                    //         padding: EdgeInsets.only(
                    //           left: 10.w,
                    //           right: 10.w,
                    //           top: 0.w,
                    //           bottom: 0.w,
                    //         ),
                    //         child: Text(
                    //           e.classifyTitle ?? '',
                    //           style: TextStyle(
                    //             fontSize: 12.w,
                    //             color: index == _tabController.index
                    //                 ? const Color(0xffffffff)
                    //                 : const Color(0xff000000),
                    //           ),
                    //         ),
                    //       ),
                    //     ))
                    // .toList(),
                    ),
              ),
            ),
            body: TabBarView(
              controller: _tabController,
              children: _partnerClassifyList
                  .map((e) => SingleChildScrollView(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          // vertical: 10.h,
                        ),
                        child: PartnerList(
                          type: e.type ?? 0,
                          classifyId: e.classifyId ?? 0,
                          business: business,
                        ),
                      ))
                  .toList(),
            ),
          );
  }
}

class PartnerList extends StatefulWidget {
  const PartnerList(
      {super.key, required this.type, required this.classifyId, this.business});

  final int type;
  final int classifyId;
  final OfficialCommunityModel? business;

  @override
  State<PartnerList> createState() => _PartnerListState();
}

class _PartnerListState extends State<PartnerList> {
  List<SysPartnerModel> _partnerList = [];

  void _report(String id) {
    httpInstance
        .post(url: "sys/partner/partner/click/report", body: {"id": id});
  }

  void _fetchPartnerList() async {
    try {
      List<SysPartnerModel> list = await httpInstance.get(
          url: "sys/partner/getPartners",
          queryMap: {"classifyId": widget.classifyId},
          complete: SysPartnerModel.fromJson);
      if (list.isNotEmpty) {
        setState(() {
          _partnerList = list;
        });
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchPartnerList();
  }

  Widget _buildSmallCell(SysPartnerModel app) {
    return GestureDetector(
      onTap: () {
        _report(app.id!);
        jumpExternalAddress(app.link!, null);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        children: [
          AspectRatio(
            aspectRatio: 1 / 1, // 正方形图片
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(5.w)),
              child: ImageView(
                src: app.icon ?? '',
              ),
            ),
          ),
          // SizedBox(
          //   height: 12.w,
          // ),
          Text(
            app.name ?? '',
            style: TextStyle(
              fontSize: 14.w,
              color: const Color(0xff000000),
              overflow: TextOverflow.ellipsis,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          )
        ],
      ),
    );
  }

  Widget _buildBigCell(SysPartnerModel app) {
    return GestureDetector(
      onTap: () {
        _report(app.id!);
        jumpExternalAddress(app.link!, null);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        children: [
          AspectRatio(
            aspectRatio: 192 / 94, // 正方形图片
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(5.w)),
              child: ImageView(
                src: app.icon ?? '',
              ),
            ),
          ),
          Text(
            app.name ?? '',
            style: TextStyle(
              fontSize: 14.w,
              color: const Color(0xff000000),
              overflow: TextOverflow.ellipsis,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          )
        ],
      ),
    );
  }

  Widget _buildListType1() {
    return GridView.count(
      crossAxisCount: 4,
      childAspectRatio: 78 / 104,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 14.w,
      crossAxisSpacing: 20.w,
      padding: EdgeInsets.only(
        top: 14.w,
      ),
      children: _partnerList.map((e) => _buildSmallCell(e)).toList(),
    );
  }

  Widget _buildListType2() {
    return GridView.count(
      crossAxisCount: 2,
      childAspectRatio: 182 / 120,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 6.w,
      crossAxisSpacing: 6.w,
      padding: EdgeInsets.only(
        top: 14.w,
      ),
      children: _partnerList.map((e) => _buildBigCell(e)).toList(),
    );
  }

  Widget _buildBusiness() {
    return Padding(
      padding: EdgeInsets.only(top: 8.w),
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xfffff0f0),
        ),
        padding: EdgeInsets.symmetric(
          vertical: 6.w,
        ),
        alignment: Alignment.center,
        child: GestureDetector(
          onTap: () {
            jumpExternalAddress(widget.business?.link ?? '', null);
          },
          child: Text(
            "商务合作:纸飞机@${widget.business?.link}",
            style: TextStyle(
              fontSize: 12.w,
              color: const Color(0xffff4340),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const AdBanner.index(),
        if (widget.business != null) _buildBusiness(),
        if (widget.type == 1) _buildListType1() else _buildListType2(),
      ],
    );
  }
}
