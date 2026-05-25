import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_practice_2/Controller/Read_Product_Controller.dart';
class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  final ReadProductController readProductController = Get.find<ReadProductController>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    readProductController.getProduct();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Product List',style: TextStyle(color: Colors.white),
        ),

      ),

      body: GetBuilder<ReadProductController>(
          builder: (controller) {
            return ListView.builder(
              itemCount: controller.productList.length,
                itemBuilder: (context, index) {
                final PhysicalModel = controller.productList[index];
                  return ListTile(
                    title: Text(
                      PhysicalModel.ProductName ?? ''
                    ),
                    subtitle: Column(
                      children: [
                        Text(PhysicalModel.Qty.toString()
                        ),
                        SizedBox(height: 5,),
                        Text(PhysicalModel.ProductCode.toString()
                        ),
                        SizedBox(height: 5,),
                        Text(PhysicalModel.UnitPrice.toString(),
                        ),SizedBox(height: 5,),
                        Text(PhysicalModel.TotalPrice.toString()),
                      ],
                    ),
                  );
                },

            );
          },

      ),
    );
  }
}
