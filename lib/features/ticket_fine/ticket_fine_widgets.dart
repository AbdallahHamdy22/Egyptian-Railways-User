import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../core/constants/app_strings.dart';

class FineTicketHeaderCard extends StatelessWidget {
  const FineTicketHeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.navyDark,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            'أسيوط ← القاهرة',
            style: AppFonts.sectionTitle
                .copyWith(color: AppColors.white, fontSize: 22),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '13:05',
                style: AppFonts.bodyBold
                    .copyWith(color: AppColors.white, fontSize: 22),
              ),
              Text(
                '07:05',
                style: AppFonts.bodyBold
                    .copyWith(color: AppColors.white, fontSize: 22),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'قطار 971 · الجمعة 4 ديسمبر · عربة 5 · كرسي 1',
            style: AppFonts.bodyRegular
                .copyWith(color: AppColors.mutedBlueGray),
          ),
        ],
      ),
    );
  }
}

class DueFineAlertCard extends StatelessWidget {
  const DueFineAlertCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.errorBg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            AppStrings.dueFineTitle,
            style: AppFonts.bodyBold.copyWith(color: AppColors.primaryRed),
          ),
          const SizedBox(height: 4),
          Text(
            'تذكرة قطار 971 (الخميس 3 ديسمبر) اتلغت تلقائي. حصّل غرامة 1/8 ثمن التذكرة قبل التفعيل.',
            style: AppFonts.bodyMedium.copyWith(color: AppColors.navyDark),
            textAlign: TextAlign.right,
          ),
        ],
      ),
    );
  }
}
