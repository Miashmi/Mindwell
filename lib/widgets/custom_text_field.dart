import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

/// Custom TextField with consistent styling across the app
/// Makes our forms look professional and mental-health friendly
class CustomTextField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;
  final bool isPassword;
  final TextEditingController? controller;
  final TextInputType keyboardType;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    this.isPassword = false,
    this.controller,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.darkText,
          ),
        ),
        const SizedBox(height: 8),
        
        // Text field with rounded corners and icon
        TextField(
          controller: controller,
          obscureText: isPassword,
          keyboardType: keyboardType,
          style: const TextStyle(fontSize: 16),
          decoration: InputDecoration(
            // Hint text
            hintText: hint,
            hintStyle: TextStyle(
              color: AppColors.lightText.withOpacity(0.5),
            ),
            
            // Icon on the left
            prefixIcon: Icon(
              icon,
              color: AppColors.accentBlue,
              size: 20,
            ),
            
            // Border styling
            filled: true,
            fillColor: Colors.grey.shade50,
            
            // Default border (when not focused)
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Colors.grey.shade300,
                width: 1.5,
              ),
            ),
            
            // Border when focused (user is typing)
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.accentBlue,
                width: 2,
              ),
            ),
            
            // Padding inside the field
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
        ),
      ],
    );
  }
}