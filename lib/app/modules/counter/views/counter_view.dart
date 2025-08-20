import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/counter_controller.dart';

class CounterView extends GetView<CounterController> {
  CounterView({super.key});

  CounterController controller = Get.put(CounterController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CounterView'),
        centerTitle: true,
      ),
      body: Center(
         
        child: Column(
          children: [
  
            Obx(() => Text(
                  controller.count.toString(),
                 style: TextStyle(fontSize: controller.font.value),
                )
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        ElevatedButton(onPressed: () => controller.increment(), child: Text('tambah')),
                      ],
                    ),
                  
                Column(
                  children: [
                    ElevatedButton(onPressed: () => controller.decrement(), child: Text('Kurang')),
                  ],
                )
          ],
                ),
          ],
        ),
      ),
    );
  }
}
