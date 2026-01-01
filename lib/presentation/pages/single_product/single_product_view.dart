import 'package:fake_store_api/core/constants/app_fonts.dart';
import 'package:fake_store_api/core/helpers/screen_helper.dart';
import 'package:fake_store_api/core/utils/extensions/space_ext.dart';
import 'package:fake_store_api/data/models/products/products_model.dart';
import 'package:fake_store_api/presentation/bindings/single_product/single_product_binding.dart';
import 'package:fake_store_api/presentation/controllers/single_product/single_product_controller.dart';
import 'package:fake_store_api/presentation/widgets/app_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleProductView extends GetView<SingleProductController> {
  const SingleProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: AppBar(
        title: const Text("Product Details"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Obx(
        () => controller.isLoading.value
            ? Center(child: CupertinoActivityIndicator())
            : controller.isError.value
            ? Center(child: AppText("Something went wrong"))
            : Column(
                mainAxisAlignment: .start,
                children: [
                  /// Product Images
                  SizedBox(
                    height: 280,
                    child: PageView.builder(
                      itemCount: controller.product.value?.images?.length,
                      itemBuilder: (_, index) {
                        final image = controller.product.value?.images?[index];
                        return Image.network(
                          image.toString(),
                          fit: BoxFit.cover,
                          width: double.infinity,
                        );
                      },
                    ),
                  ),

                  /// Product Info
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(24),
                        ),
                      ),
                      child: ListView(
                        children: [
                          /// Title
                          Text(
                            controller.product.value?.title ?? "",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          /// Category
                          Align(
                            alignment: AlignmentGeometry.centerLeft,
                            child: Chip(
                              label: AppText(
                                controller.product.value?.category?.name,
                              ),
                              backgroundColor: Colors.blue.withAlpha(45),
                              labelStyle: const TextStyle(color: Colors.blue),
                            ),
                          ),

                          const SizedBox(height: 12),

                          /// Price
                          Text(
                            "\$ ${controller.product.value?.price}",
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),

                          const SizedBox(height: 16),

                          /// Description title
                          const Text(
                            "Description",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 8),

                          /// Description
                          Text(
                            controller.product.value?.description ?? "",
                            style: TextStyle(
                              fontSize: 15,
                              height: 1.5,
                              color: Colors.black87,
                            ),
                          ),
                          12.hBox,

                          SizedBox(
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () {
                                // Add to cart logic
                              },
                              child: const Text(
                                "Add to Cart",
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ),

                          12.hBox,
                          Row(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              AppText("Related Products", size: 20),
                              AppText("View all", size: 16),
                            ],
                          ),
                          Obx(() {
                            final products = controller.relatedProducts;

                            if (products.isEmpty) {
                              return const SizedBox.shrink();
                            }

                            return SizedBox(
                              height: 275,
                              child: ListView.separated(
                                padding: EdgeInsets.zero,
                                scrollDirection: Axis.horizontal,
                                itemCount: products.length,
                                separatorBuilder: (_, _) => 15.wBox,
                                itemBuilder: (context, index) {
                                  final product = products[index];

                                  return _RelatedProductItem(
                                    product: product,
                                    onTap: () {
                                      // add this for same view 
                                      Get.delete<SingleProductController>(
                                        force: true,
                                      );
                                      Screen.open(
                                        SingleProductView(),
                                        binding: SingleProductBinding(
                                          product.id.toString(),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _RelatedProductItem extends StatelessWidget {
  final ProductsResponse product;
  final VoidCallback onTap;

  const _RelatedProductItem({required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 120,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ProductImage(imageUrl: product.images?.first),
            8.hBox,
            AppText(
              product.title,
              size: 11,
              family: inter5Medium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              color: const Color(0xff1D1E20),
            ),
            4.hBox,
            AppText(
              "\$ ${product.price}",
              size: 13,
              family: inter6SemiBold,
              color: const Color(0xff1D1E20),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductImage extends StatelessWidget {
  final String? imageUrl;

  const _ProductImage({this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      width: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey.shade200,
        image: imageUrl != null && imageUrl!.isNotEmpty
            ? DecorationImage(fit: BoxFit.cover, image: NetworkImage(imageUrl!))
            : null,
      ),
      child: imageUrl == null || imageUrl!.isEmpty
          ? const Icon(Icons.image_not_supported, size: 28)
          : null,
    );
  }
}
