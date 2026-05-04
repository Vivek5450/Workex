
import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/components/appbar_view.dart';


class MyPaymentView extends StatefulWidget {
  const MyPaymentView({super.key});

  @override
  State<MyPaymentView> createState() => _MyPaymentViewState();
}

class _MyPaymentViewState extends State<MyPaymentView> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppbarView(title: 'My Payments',),
      body: Center(child: Text('Payment Screen Coming Soon')),
    );
  }
}
