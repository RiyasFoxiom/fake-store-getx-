import 'package:fake_store_api/core/helpers/screen_helper.dart';
import 'package:fake_store_api/presentation/bindings/single_product/single_product_binding.dart';
import 'package:fake_store_api/presentation/controllers/product_list/product_list_controller.dart';
import 'package:fake_store_api/presentation/pages/home/home_view.dart';
import 'package:fake_store_api/presentation/pages/single_product/single_product_view.dart';
import 'package:fake_store_api/presentation/widgets/app_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductListView extends GetView<ProductListController> {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AppText("Categorie")),
      body: Obx(
        () => controller.isLoading.value
            ? Center(child: CupertinoActivityIndicator())
            : controller.products.isEmpty
            ? Center(child: AppText("No products"))
            : GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 160 / 250,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                ),
                shrinkWrap: true,
                padding: .symmetric(horizontal: 16, vertical: 12),
                addAutomaticKeepAlives: true,
                itemCount: controller.products.length,
                physics: BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  final product = controller.products[index];
                  return GestureDetector(
                    onTap: () {
                      Screen.open(
                        SingleProductView(),
                        binding: SingleProductBinding(product.id.toString()),
                      );
                    },
                    child: ProductCardWidget(product: product),
                  );
                },
              ),
      ),
    );
  }
}
