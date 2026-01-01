import 'package:fake_store_api/presentation/controllers/product_pagination/product_pagination_controller.dart';
import 'package:fake_store_api/presentation/pages/home/home_view.dart';
import 'package:fake_store_api/presentation/widgets/app_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductsPaginationView extends GetView<ProductPaginationController> {
  const ProductsPaginationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AppText("Product Pagination")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView(
          shrinkWrap: true,
          physics: BouncingScrollPhysics(),
          children: [
            GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 160 / 250,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: controller.products.length,
              itemBuilder: (context, index) {
                final product = controller.products[index];

                if (index == controller.products.length - 1 &&
                    controller.isMoreLoading.isFalse) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    controller.loadMore();
                  });
                }

                if (index == controller.products.length &&
                    controller.isMoreLoading.isTrue) {
                  return Center(child: CupertinoActivityIndicator());
                }
                return ProductCardWidget(product: product);
              },
            ),
          ],
        );
      }),
    );
  }
}
