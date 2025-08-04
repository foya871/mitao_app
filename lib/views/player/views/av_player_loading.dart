import 'package:flutter/material.dart';

import '../../../assets/assets.dart';

class AvPlayerLoading extends StatelessWidget {
  const AvPlayerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        Assets.icPlayBufferLoading,
        width: 90,
        height: 90,
      ),
    );
  }
}
