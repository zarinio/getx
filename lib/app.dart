import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_practice_2/View/Product_List.dart';
import 'package:getx_practice_2/binder.dart';
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: ProductList(),
      initialBinding: Binder(),
      debugShowCheckedModeBanner: false,
    );
  }
}
