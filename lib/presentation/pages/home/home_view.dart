import 'package:fake_store_api/core/constants/app_fonts.dart';
import 'package:fake_store_api/core/helpers/screen_helper.dart';
import 'package:fake_store_api/core/services/shared_pref_service.dart';
import 'package:fake_store_api/core/utils/extensions/space_ext.dart';
import 'package:fake_store_api/data/models/products/products_model.dart';
import 'package:fake_store_api/presentation/bindings/login/login_binding.dart';
import 'package:fake_store_api/presentation/bindings/product_list/product_list_binding.dart';
import 'package:fake_store_api/presentation/bindings/product_pagination/product_pagination_binding.dart';
import 'package:fake_store_api/presentation/bindings/profile/profile_binding.dart';
import 'package:fake_store_api/presentation/bindings/single_product/single_product_binding.dart';
import 'package:fake_store_api/presentation/controllers/home/home_controller.dart';
import 'package:fake_store_api/presentation/pages/auth/login/login_view.dart';
import 'package:fake_store_api/presentation/pages/product_list/product_list_view.dart';
import 'package:fake_store_api/presentation/pages/products_pagination/products_pagination_view.dart';
import 'package:fake_store_api/presentation/pages/profile/profile_view.dart';
import 'package:fake_store_api/presentation/pages/single_product/single_product_view.dart';
import 'package:fake_store_api/presentation/widgets/app_text.dart';
import 'package:fake_store_api/presentation/widgets/app_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        shape: const Border(
          bottom: BorderSide(color: Color(0xff7C7979), width: 0.2),
        ),
        leading: GestureDetector(
          onTap: () {
            Screen.open(ProfileView(), binding: ProfileBinding());
          },
          child: Obx(
            () => Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.blueGrey,
                backgroundImage: NetworkImage(
                  controller.userProfile.value.avatar ?? "",
                ),
              ),
            ),
          ),
        ),
        leadingWidth: 60,
        title: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .start,
          children: [
            AppText("Hello!", family: inter4Regular, size: 12),
            Obx(
              () => AppText(
                controller.userProfile.value.name ?? "",
                family: inter6SemiBold,
              ),
            ),
          ],
        ),
        actions: [
          // CircleAvatar(
          //   radius: 45,
          //   backgroundColor: Color(0xffF8F7F7),
          //   child: Center(
          //     child: Icon(Icons.notifications, color: Color(0xff7C7979)),
          //   ),
          // ),
          IconButton(
            onPressed: () async {
              await SharedPref.clear();
              Screen.openAsNewPage(LoginView(), binding: LoginBinding());
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        padding: .symmetric(horizontal: 16, vertical: 12),
        children: [
          AppTextField(
            hint: "Search...",
            // borderRadius: 30,
            hintColor: Color(0xff9B9999),
            bgColor: Color(0xffF8F7F7),
            prefixIcon: Icon(Icons.search, color: Color(0xff5F5D5D), size: 24),
          ),
          12.hBox,
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              AppText(
                "Categories",
                color: Color(0xff1D1E20),
                size: 17,
                family: inter5Medium,
              ),
              // AppText.click(
              //   "View All",
              //   color: Color(0xff8F959E),
              //   size: 13,
              //   family: inter4Regular,
              //   onTap: () {
              //     Screen.open(CategoriesView());
              //   },
              // ),
            ],
          ),
          12.hBox,
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: 100),
            child: Obx(
              () => controller.isLoading.value
                  ? SizedBox.shrink()
                  : ListView.builder(
                      itemCount: controller.categories.length,
                      shrinkWrap: true,
                      itemExtent: 72,
                      addRepaintBoundaries: true,
                      addAutomaticKeepAlives: true,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        final category = controller.categories[index];
                        return GestureDetector(
                          onTap: () {
                            Screen.open(
                              ProductListView(),
                              binding: ProductListBinding(
                                category.id.toString(),
                              ),
                            );
                          },
                          child: Column(
                            crossAxisAlignment: .center,
                            children: [
                              Container(
                                height: 60,
                                width: 60,
                                decoration: BoxDecoration(
                                  color: Colors.grey,
                                  shape: .circle,
                                  image: DecorationImage(
                                    fit: .cover,
                                    // onError: (exception, stackTrace) {},
                                    image: NetworkImage(
                                      category.image.toString(),
                                    ),
                                  ),
                                ),
                              ),
                              5.hBox,
                              AppText(
                                category.name,
                                family: inter4Regular,
                                size: 12,
                                align: .center,
                                maxLines: 2,
                                overflow: .ellipsis,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ),
          12.hBox,
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              AppText("Products", size: 20, family: inter5Medium),
              AppText.click(
                "View All",
                family: inter4Regular,
                onTap: () {
                  Screen.open(
                    ProductsPaginationView(),
                    binding: ProductPaginationBinding(),
                  );
                },
              ),
            ],
          ),
          12.hBox,
          Obx(
            () => GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 160 / 250,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              shrinkWrap: true,
              addAutomaticKeepAlives: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.proudcts.length,
              itemBuilder: (context, index) {
                final product = controller.proudcts[index];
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
        ],
      ),
    );
  }
}

class ProductCardWidget extends StatelessWidget {
  const ProductCardWidget({super.key, required this.product});

  final ProductsResponse product;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 265,
      alignment: AlignmentGeometry.topCenter,
      decoration: BoxDecoration(borderRadius: .circular(16)),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Stack(
            alignment: AlignmentGeometry.topRight,
            children: [
              Container(
                height: 203,
                decoration: BoxDecoration(
                  color: Color(0xffE5E5E5),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage(product.images!.first),
                  ),
                  borderRadius: .circular(16),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black54.withValues(alpha: 0.4),
                        Colors.transparent,
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
              ),
              Icon(
                Icons.favorite_border,
                color: Color(0xff8F959E),
              ).paddingOnly(top: 10, right: 10),
            ],
          ),
          5.hBox,
          AppText(
            product.title,
            size: 11,
            family: inter5Medium,
            maxLines: 2,
            overflow: .ellipsis,
            color: Color(0xff1D1E20),
          ).paddingSymmetric(horizontal: 5),
          AppText(
            "\$ ${product.price}",
            size: 13,
            family: inter6SemiBold,
            color: Color(0xff1D1E20),
          ).paddingSymmetric(horizontal: 5),
        ],
      ),
    );
  }
}
