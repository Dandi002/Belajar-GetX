import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterController extends GetxController {
  //TODO: Implement CounterController

  final count = 0.obs;
  final font = 20.0.obs;
  void increment(){ 
    if (count.value < 50) {
      count.value++;
      font.value +=2;
    } else {
      Get.snackbar("Stop",
       "Nilai Sudah mencapai 50",
       snackPosition: SnackPosition.BOTTOM,
       backgroundColor: Colors.red,
       colorText: Colors.white
       );
    }
}
 void decrement(){ 
    if (count.value > 0) {
      count.value--;
      font.value -=2;
    } else {
      Get.snackbar("Stop",
       "Nilai Sudah mencapai 0",
       snackPosition: SnackPosition.BOTTOM,
       backgroundColor: Colors.blue,
       colorText: Colors.white
       );
    }
} 
}