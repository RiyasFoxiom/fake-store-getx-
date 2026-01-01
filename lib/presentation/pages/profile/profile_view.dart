import 'package:fake_store_api/presentation/controllers/profile/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Avatar
            Obx(
              () => CircleAvatar(
                radius: 50,
                backgroundColor: Colors.blue.withAlpha(40),
                backgroundImage: NetworkImage(
                  controller.userProfile.value.avatar.toString(),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Name
            Obx(
              () => Text(
                controller.userProfile.value.name.toString(),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 6),

            // Email
            Text(
              controller.userProfile.value.email ?? "",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // Info Card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: const [
                  ListTile(
                    leading: Icon(Icons.person_outline),
                    title: Text("Name"),
                    subtitle: Text("Riyas Foxiom"),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.email_outlined),
                    title: Text("Email"),
                    subtitle: Text("riyas@example.com"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
