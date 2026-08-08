import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/choose_user.dart';
import 'package:foodapp/services/auth.dart';
import 'package:get/get.dart';

Future<void> showDeleteAccountDialog(
  BuildContext context, {
  VoidCallback? onDeleted,
}) async {
  final auth = Get.find<AuthServices>();
  final passwordController = TextEditingController();
  final requiresPassword = auth.currentUserRequiresPassword;

  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text('Delete Account'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'This permanently deletes your account profile and personal data. '
                'Completed order and payment records may be retained only where '
                'required for business, tax, fraud prevention, or legal purposes.',
              ),
              if (requiresPassword) ...[
                const SizedBox(height: 18),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade700,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              final navigator = Navigator.of(dialogContext);
              EasyLoading.show(status: 'Deleting account...');
              final error = await auth.deleteAccount(
                password: requiresPassword ? passwordController.text : null,
              );
              EasyLoading.dismiss();

              if (error.isNotEmpty) {
                Get.snackbar(
                  'Account deletion failed',
                  error,
                  backgroundColor: MyColors.primary,
                  colorText: Colors.white,
                );
                return;
              }

              navigator.pop();
              onDeleted?.call();
              Get.offAll(const ChooseUserType());
              Get.snackbar(
                'Account deleted',
                'Your Snag A Meal account has been deleted.',
                backgroundColor: Colors.green.shade700,
                colorText: Colors.white,
              );
            },
            child: const Text('Delete'),
          ),
        ],
      );
    },
  );

  passwordController.dispose();
}
