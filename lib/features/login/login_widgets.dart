import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';

class LoginTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData prefixIcon;
  final bool obscureText;
  final Widget? suffixWidget;
  final bool isFocusedStyle;

  const LoginTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.prefixIcon,
    this.obscureText = false,
    this.suffixWidget,
    this.isFocusedStyle = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppFonts.subtitle),
        const SizedBox(height: 6),
        Container(
          height: 54,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isFocusedStyle ? AppColors.navyDark : AppColors.borderLight,
              width: isFocusedStyle ? 1.8 : 1.0,
            ),
          ),
          child: Row(
            children: [
              Icon(prefixIcon, color: AppColors.slateGray, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: controller,
                  obscureText: obscureText,
                  style: AppFonts.bodyBold,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
              if (suffixWidget != null) suffixWidget!,
            ],
          ),
        ),
      ],
    );
  }
}

class StationWindowSelector extends StatelessWidget {
  final String label;
  final String selectedValue;
  final VoidCallback onTap;

  const StationWindowSelector({
    super.key,
    required this.label,
    required this.selectedValue,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppFonts.subtitle),
        const SizedBox(height: 6),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.borderLight),
            ),
            child: Row(
              children: [
                const Icon(Icons.directions_train_outlined,
                    color: AppColors.slateGray, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(selectedValue, style: AppFonts.bodyBold),
                ),
                const Icon(Icons.chevron_left, color: AppColors.slateGray),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
