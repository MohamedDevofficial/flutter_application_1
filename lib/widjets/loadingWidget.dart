
// ignore: camel_case_types
import 'package:flutter/material.dart';

class loadingWidget extends StatelessWidget {
  const loadingWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(child: Center(child: CircularProgressIndicator()));
  }
}