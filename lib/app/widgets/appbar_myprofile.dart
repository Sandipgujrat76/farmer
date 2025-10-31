import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppBarMyProfile extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Color backgroundColor;
  final bool showBack;
  final List<Widget>? actions;
  final Widget? leading;

  const AppBarMyProfile({
    Key? key,
    required this.title,
    this.backgroundColor = Colors.white,
    this.showBack = true,
    this.actions,
    this.leading,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 0,
      automaticallyImplyLeading: false,
      leading: showBack
          ? leading ??
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
            onPressed: () => Get.back(),
          )
          : null,
      title: Text(
        title.tr,
        style: const TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
      ),
      centerTitle: true,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
