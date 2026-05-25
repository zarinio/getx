import 'package:get/get.dart';
import 'package:getx_practice_2/Network_Caller/Network_Caller.dart';
import 'package:getx_practice_2/Urls/Urls.dart';
import 'package:getx_practice_2/model/Product_Model.dart';

class ReadProductController extends GetxController {

  List<ProductModel> productList = [];
  bool isLoading = false;
  String errorMessage = '';

  Future<void> getProduct () async {
    isLoading =  true;
    errorMessage = '';
    update();

    final response = await NetworkCaller.getRequest(url: Urls.readProductUrl);

    if(response.isSuccess )
      {
        List data = response.responseData ['data'];
        productList = data.map((e) => ProductModel.fromJson(e),).toList();
      }
    else{
      errorMessage = response.errorMessage;
    }
    isLoading = false;
    update();


  }

}