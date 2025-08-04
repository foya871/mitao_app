import 'package:flutter/material.dart';

import 'home_tab_base_widget.dart';

class HomeTabEmptyWidget extends HomeTabBaseWidget {
  const HomeTabEmptyWidget({super.key, required super.controllerTag});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}
