import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../components/base_refresh/base_refresh_tab_widget.dart';
import '../../../../components/divider/default_divider.dart';
import '../../../../components/no_more/no_data_list_view.dart';
import '../../../../components/short_widget/content/content_actress_cell.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../utils/extension.dart';
import '../../controllers/content/content_wh_page_controller.dart';

class ContentWhPage extends GetView<ContentWhPageController> {
  const ContentWhPage({super.key});

  AppBar _buildAppBar() => AppBar(title: const Text('全部网黄'));

  Widget _buildTabBar() {
    return TabBar(
      tabAlignment: TabAlignment.fill,
      labelColor: Styles.color.primary,
      labelStyle: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: Styles.fontSize.sm,
      ),
      unselectedLabelColor: Styles.color.greyBlackText,
      unselectedLabelStyle: TextStyle(fontSize: Styles.fontSize.sm),
      indicator: EasyFixedIndicator(
        color: Styles.color.primary,
        width: 10.w,
        height: 3.w,
        borderRadius: Styles.borderRadius.s,
      ),
      indicatorPadding: EdgeInsets.only(bottom: -3.w),
      indicatorWeight: 0,
      indicatorSize: TabBarIndicatorSize.tab,
      dividerHeight: 0,
      padding: EdgeInsets.zero,
      tabs: ContentWhPageController.sortTypeTabs
          .map((e) => Text(e.item1))
          .toList(),
    );
  }

  Widget _buildTabView(int index) {
    final tabKey = BaseRefreshTabIndexKey(index);
    final data = controller.getData(tabKey);
    return BaseRefreshTabWidget(
      controller,
      tabKey: tabKey,
      child: NoDataListView.separated(
        itemCount: data.length,
        itemBuilder: (ctx, i) => ContentActressCell(model: data[i]),
        separatorBuilder: (ctx, i) => SizedBox(height: 12.w),
        noData: controller.dataInited(tabKey),
      ),
    );
  }

  Widget _buildTabViews() {
    return Obx(
      () => TabBarView(
        children: ContentWhPageController.sortTypeTabs
            .mapIndexed(
              (index, _) => _buildTabView(index).keepAlive,
            )
            .toList(),
      ),
    );
  }

  Widget _buildBody() => DefaultTabController(
        length: ContentWhPageController.sortTypeTabs.length,
        child: Column(
          children: [
            const DefaultDivider(),
            SizedBox(height: 12.w),
            Expanded(
              child: Column(
                children: [
                  _buildTabBar(),
                  SizedBox(height: 16.w),
                  Expanded(child: _buildTabViews()),
                ],
              ).baseMarginLtr,
            )
          ],
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: _buildAppBar(),
        body: _buildBody(),
      );
}
