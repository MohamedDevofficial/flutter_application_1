
// ignore: must_be_immutable
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class errorDataWidget extends StatelessWidget {
   errorDataWidget({
    super.key, required String errolMessage,
  });
   String? errolMessage;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(child: Center(child: Text(errolMessage ?? "Error")));
  }
}
