import 'package:get/get.dart';
import 'package:getx_practice_2/Controller/Read_Product_Controller.dart';

class Binder extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put(ReadProductController());
  }

}