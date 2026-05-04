import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/components/appbar_view.dart';

class MyChatView extends StatefulWidget {
  const MyChatView({super.key});

  @override
  State<MyChatView> createState() => _MyChatViewState();
}

class _MyChatViewState extends State<MyChatView> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppbarView(title: 'Chat',),
      body: const Center(child: Text('Chats Screen Coming Soon')),
    );
  }
}
