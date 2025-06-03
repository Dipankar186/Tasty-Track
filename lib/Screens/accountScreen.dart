import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/ProfileController.dart';

class ProfileScreen extends StatelessWidget {
  final ProfileController controller = Get.put(ProfileController());

  ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
        child: Column(
          children: [
            Obx(() => CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage(controller.profileImage.value),
                )),
            const SizedBox(height: 10),
            Obx(() => Text(
                  controller.name.value,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                )),
            Obx(() => Text(
                  controller.username.value,
                  style: const TextStyle(color: Colors.grey),
                )),
            const SizedBox(height: 30),
            _buildMenuItem(Icons.settings, 'Preferences'),
            // const SizedBox(height: 20),
            // _buildAccountSecurity(),
            const SizedBox(height: 20),
            _buildMenuItem(Icons.support_agent, 'Customer Support'),
            const SizedBox(height: 20),
            _buildMenuItem(Icons.logout, 'Logout'),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
        const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      ],
    );
  }
  //
  // Widget _buildAccountSecurity() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       _buildMenuItem(Icons.lock, 'Account Security'),
  //       const SizedBox(height: 10),
  //       Obx(() {
  //         final widthFactor = controller.accountSecurityLevel.value;
  //         return Stack(
  //           children: [
  //             Container(
  //               height: 6,
  //               width: double.infinity,
  //               decoration: BoxDecoration(
  //                 color: Colors.orange.shade100,
  //                 borderRadius: BorderRadius.circular(10),
  //               ),
  //             ),
  //             Container(
  //               height: 6,
  //               width: 250 * widthFactor,
  //               decoration: BoxDecoration(
  //                 color: Colors.orange,
  //                 borderRadius: BorderRadius.circular(10),
  //               ),
  //             ),
  //           ],
  //         );
  //       }),
  //       const SizedBox(height: 5),
  //       // const Text('Excellent!', style: TextStyle(color: Colors.grey)),
  //     ],
  //   );
  // }
}
