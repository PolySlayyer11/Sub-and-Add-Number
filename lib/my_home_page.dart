import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'detail_page.dart';
import 'my_home_page_controller.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    MyHomePageController myHomePageController = Get.put(MyHomePageController());

    return Scaffold(
      appBar: AppBar(
        title: Obx(() {
          return Text(myHomePageController.strStatus.value);
        }),
        leading: IconButton(
          onPressed: () {
            myHomePageController.minus();
          },
          icon: const Icon(Icons.remove, color: Colors.red),
        ),
        actions: [
          IconButton(
            onPressed: () {
              myHomePageController.add();
            },
            icon: const Icon(Icons.add, color: Colors.blue),
          ),
        ],
      ),
      body: Center(
        child: TextButton(
          onPressed: () {
            Get.to(() => DetailPage(finalResult: myHomePageController.nb.value));
          },
          child: Obx(() {
            return Text("${myHomePageController.nb.value}");
          }),
        ),
      ),
    );
  }
}
