import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/components/appbar_view.dart';

class MyFeedView extends StatefulWidget {
  const MyFeedView({super.key});

  @override
  State<MyFeedView> createState() => _MyFeedViewState();
}

class _MyFeedViewState extends State<MyFeedView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarView(title:'My Feeds',),
      body: const Center(child: Text('Feed Screen Coming Soon')),
    );
  }
}
