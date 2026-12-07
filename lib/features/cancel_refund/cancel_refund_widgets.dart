import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../core/constants/app_strings.dart';

class RefundSummaryCard extends StatelessWidget {
  final int ticketPrice;
  final String refundMethod;
  final int refundedAmount;

  const RefundSummaryCard({
    super.key,
    required this.ticketPrice,
    required this.refundMethod,
    required this.refundedAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('$ticketPrice ${AppStrings.currency}',
                  style: AppFonts.bodyMedium),
              const Text(AppStrings.ticketPrice, style: AppFonts.subtitle),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(refundMethod, style: AppFonts.bodyBold),
              const Text(AppStrings.refundMethod, style: AppFonts.subtitle),
            ],
          ),
          const Divider(height: 22, color: AppColors.borderLight),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$refundedAmount ${AppStrings.currency}',
                style: AppFonts.bodyBold.copyWith(fontSize: 18),
              ),
              const Text(AppStrings.refundedAmount, style: AppFonts.bodyBold),
            ],
          ),
        ],
      ),
    );
  }
}
