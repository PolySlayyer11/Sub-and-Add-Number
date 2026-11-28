import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.finalResult});

  final int finalResult;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Final Result : ${finalResult}'),
      ),
      body: const Center(
        child: Text('This is the detail page'),
      ),
    );
  }
}
