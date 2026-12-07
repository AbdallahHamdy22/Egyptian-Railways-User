import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../core/constants/app_strings.dart';

class ShiftStatBox extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const ShiftStatBox({
    super.key,
    required this.label,
    required this.value,
    this.valueColor = AppColors.navyDark,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Column(
          children: [
            Text(label, style: AppFonts.subtitle),
            const SizedBox(height: 4),
            Text(
              value,
              style: AppFonts.sectionTitle.copyWith(
                fontSize: 20,
                color: valueColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RevenueBreakdownCard extends StatelessWidget {
  final int cashAmount;
  final int cashPercent;
  final int cardAmount;
  final int cardPercent;
  final int walletAmount;
  final int walletPercent;
  final int totalAmount;

  const RevenueBreakdownCard({
    super.key,
    required this.cashAmount,
    required this.cashPercent,
    required this.cardAmount,
    required this.cardPercent,
    required this.walletAmount,
    required this.walletPercent,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(AppStrings.revenueByPayment,
              style: AppFonts.sectionTitle.copyWith(fontSize: 18)),
          const SizedBox(height: 12),
          _row('نقدي', '$cashAmount ${AppStrings.currency} · $cashPercent%'),
          const SizedBox(height: 8),
          _row('بطاقة (POS)',
              '$cardAmount ${AppStrings.currency} · $cardPercent%'),
          const SizedBox(height: 8),
          _row('محفظة',
              '$walletAmount ${AppStrings.currency} · $walletPercent%'),
          const Divider(height: 20, color: AppColors.borderLight),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$totalAmount ${AppStrings.currency}',
                style: AppFonts.bodyBold.copyWith(fontSize: 18),
              ),
              const Text(AppStrings.total, style: AppFonts.bodyBold),
            ],
          ),
        ],
      ),
    );
  }

  Widget _row(String title, String trailing) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(trailing, style: AppFonts.bodyBold),
        Text(title, style: AppFonts.subtitle),
      ],
    );
  }
}
