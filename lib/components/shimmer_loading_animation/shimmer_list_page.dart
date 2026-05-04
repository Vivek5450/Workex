import 'package:flutter/material.dart';
import 'shimmer_list_item.dart';

class ShimmerListPage extends StatelessWidget {

  final int itemCount;
  const ShimmerListPage({super.key, required this.itemCount});

  @override
  Widget build(BuildContext context) {
    // Replace 7 with however many skeleton rows you want to show
    return Scaffold(
      body: ListView.builder(
        itemCount: itemCount,
        itemBuilder: (context, index) {
          return const ShimmerListItem();
        },
      ),
    );
  }
}
