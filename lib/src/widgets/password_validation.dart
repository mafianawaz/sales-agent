import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/utils/constants.dart';

class PasswordController extends GetxController {
  final password = ''.obs;
  final confirmPassword = ''.obs;
  final obscurePassword = true.obs;
  final obscureConfirm = true.obs;

  bool get hasMinLength => password.value.length >= 8;
  bool get hasSpecialChar =>
      RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password.value);
  bool get passwordsMatch =>
      password.value.isNotEmpty &&
          confirmPassword.value.isNotEmpty &&
          password.value == confirmPassword.value;

  bool get showValidation =>
      password.value.isNotEmpty || confirmPassword.value.isNotEmpty;

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleConfirmVisibility() {
    obscureConfirm.value = !obscureConfirm.value;
  }
}

// Widget
class PasswordFields extends StatelessWidget {
  final PasswordController controller = Get.put(PasswordController());

  PasswordFields({super.key});

  InputDecoration _buildInputDecoration({
    required String label,
    required bool obscure,
    required VoidCallback toggle,
  }) {
    return InputDecoration(
      hintText: label,
      hintStyle: TextStyle(
        color: Colors.grey.shade300,
        fontSize: 14,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.grey,
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          color: primaryColor,
          width: 1,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          color: Colors.grey.shade300,
          width: 1,
        ),
      ),
      contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      suffixIcon: IconButton(
        icon: Icon(
          obscure ? Icons.visibility_off : Icons.visibility,
          color: !obscure ? primaryColor : Colors.grey,
        ),
        onPressed: toggle,
      ),
    );
  }

  Widget _validationRow(String text, bool isValid) {
    return Row(
      children: [
        Icon(
          isValid ? Icons.check_circle : Icons.cancel,
          color: isValid ? Colors.green : Colors.red,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: isValid ? Colors.green : Colors.red,
            fontSize: 16,
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Obx(() {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                 'Password',
                  style: TextStyle(
                    fontSize: mQ.height * 0.02,
                    color: Colors.black, // Use the optional textColor
                  ),
                ),
              ),
            ),
            // Password
            TextFormField(
              obscureText: controller.obscurePassword.value,
              onChanged: (val) => controller.password.value = val,
              decoration: _buildInputDecoration(
                label: 'Password',
                obscure: controller.obscurePassword.value,
                toggle: controller.togglePasswordVisibility,
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Confirm Password',
                  style: TextStyle(
                    fontSize: mQ.height * 0.02,
                    color: Colors.black, // Use the optional textColor
                  ),
                ),
              ),
            ),
            // Confirm Password
            TextFormField(
              obscureText: controller.obscureConfirm.value,
              onChanged: (val) => controller.confirmPassword.value = val,
              decoration: _buildInputDecoration(
                label: 'Confirm Password',
                obscure: controller.obscureConfirm.value,
                toggle: controller.toggleConfirmVisibility,
              ),
            ),
            const SizedBox(height: 20),

            // Show validations only if user starts typing
            if (controller.showValidation) ...[
              _validationRow("Must be at least 8 characters",
                  controller.hasMinLength),
              const SizedBox(height: 6),
              _validationRow("Must contain one special character",
                  controller.hasSpecialChar),
              const SizedBox(height: 6),
              _validationRow("Passwords must match",
                  controller.passwordsMatch),
            ]
          ],
        );
      }),
    );
  }
}