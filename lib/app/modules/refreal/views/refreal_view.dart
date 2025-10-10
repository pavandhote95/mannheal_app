import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/refreal_controller.dart';

class RefrealView extends GetView<RefrealController> {
  const RefrealView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RefrealView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'RefrealView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
