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
import '../../../../utils/utils.dart';
import '../../controllers/content/content_av_page_controller.dart';

class ContentAvPage extends GetView<ContentAvPageController> {
  const ContentAvPage({super.key});

  AppBar _buildAppBar() => AppBar(title: const Text('全部女优'));

  Widget _buildTabBar() {
    return TabBar(
      tabAlignment: TabAlignment.fill,
      labelColor: Styles.color.primary,
      labelStyle: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: Styles.fontSize.m,
      ),
      unselectedLabelColor: Styles.color.greyWhiteText,
      unselectedLabelStyle: TextStyle(fontSize: Styles.fontSize.m),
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
      tabs: ContentAvPageController.sortTypeTabs
          .map((e) => Text(e.item1))
          .toList(),
    );
  }

  Widget _buildAlphabet(String alphabet) {
    return Obx(() {
      final selected = controller.selectedName.value == alphabet;
      final style = TextStyle(
        color: selected ? Styles.color.whiteText : Styles.color.greyBlackText,
        fontSize: Styles.fontSize.sm,
      );
      return Container(
        width: 25.w,
        height: 25.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: selected ? Styles.color.primary : null,
        ),
        child: Center(child: Text(alphabet, style: style)),
      ).onTap(() => controller.onTapName(alphabet));
    });
  }

  Widget _buildNames() {
    final rows = Utils.alphabetUpper
        .slices(10)
        .map(
          (s) => Row(
            children:
                s.map((e) => _buildAlphabet(e)).toList().joinWidth(13.55.w),
          ),
        )
        .toList()
        .joinHeight(16.w);
    return Column(children: rows);
  }

  Widget _buildNameFilterTabView(BaseRefreshTabIndexKey tabKey) {
    final data = controller.getData(tabKey);
    return Column(
      children: [
        _buildNames(),
        DefaultDivider(marginVertical: 14.w),
        Expanded(
          child: BaseRefreshTabWidget(
            controller,
            tabKey: tabKey,
            child: NoDataListView.separated(
              itemCount: data.length,
              itemBuilder: (ctx, i) => ContentActressCell(model: data[i]),
              separatorBuilder: (ctx, i) => SizedBox(height: 12.w),
              noData: controller.dataInited(tabKey),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildTabView(int index) {
    final tabKey = BaseRefreshTabIndexKey(index);
    if (index == ContentAvPageController.nameFilterIndex) {
      return _buildNameFilterTabView(tabKey);
    }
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
        children: ContentAvPageController.sortTypeTabs
            .mapIndexed(
              (index, _) => _buildTabView(index).keepAlive,
            )
            .toList(),
      ),
    );
  }

  Widget _buildBody() => DefaultTabController(
        length: ContentAvPageController.sortTypeTabs.length,
        child: Column(
          children: [
            const DefaultDivider(),
            Expanded(
              child: Column(
                children: [
                  _buildTabBar(),
                  SizedBox(height: 22.w),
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
