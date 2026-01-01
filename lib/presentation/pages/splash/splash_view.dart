import 'package:fake_store_api/core/constants/app_fonts.dart';
import 'package:fake_store_api/core/utils/extensions/space_ext.dart';
import 'package:fake_store_api/presentation/controllers/splash/splash_controller.dart';
import 'package:fake_store_api/presentation/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: Get.isDarkMode
                ? [const Color(0xFF1E293B), const Color(0xFF0F172A)]
                : [const Color(0xFF4A90E2), const Color(0xFF007AFF)],
          ),
        ),
        child: Column(
          children: [
            const Spacer(flex: 3),

            /// App Icon
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withValues(
                  alpha: Get.isDarkMode ? 0.1 : 0.15,
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                size: 60,
                color: Colors.white,
              ),
            ),

            20.hBox,

            const AppText(
              "Fake Store",
              size: 28,
              weight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2,
              family: beVietnamPro4Regular,
            ),

            8.hBox,

            /// Tagline
            const AppText(
              "Surf your life-style smartly",
              size: 14,
              family: inter4Regular,
              color: Colors.white70,
            ),

            const Spacer(flex: 4),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 160),
              child: LinearProgressIndicator(
                minHeight: 1,
                borderRadius: BorderRadiusDirectional.circular(4),
              ),
            ),

            // const Spacer(flex: 1),
            12.hBox,

            const Padding(
              padding: EdgeInsets.only(bottom: 20),
              child: AppText(
                "Version 1.0.0",
                size: 14,
                color: Colors.white,
                family: inter4Regular,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
