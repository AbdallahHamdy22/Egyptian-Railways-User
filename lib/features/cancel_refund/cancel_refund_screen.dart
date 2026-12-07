import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/common_widgets.dart';
import 'cancel_refund_widgets.dart';

class CancelRefundScreen extends StatefulWidget {
  const CancelRefundScreen({super.key});

  @override
  State<CancelRefundScreen> createState() => _CancelRefundScreenState();
}

class _CancelRefundScreenState extends State<CancelRefundScreen> {
  final _codeController = TextEditingController(text: 'ENR-482913');
  String _reason = 'طلب الراكب';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppStrings.cancelAndRefundTitle,
                          style: AppFonts.sectionTitle.copyWith(fontSize: 22)),
                      const Text(AppStrings.cancelAndRefundSubtitle,
                          style: AppFonts.subtitle),
                    ],
                  ),
                  const CircularBackButton(),
                ],
              ),
              const SizedBox(height: 16),
              const Text(AppStrings.bookingNumber, style: AppFonts.subtitle),
              const SizedBox(height: 6),
              Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.navyDark, width: 1.5),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: AppColors.slateGray),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _codeController,
                        style: AppFonts.bodyBold,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('قطار 971', style: AppFonts.subtitle),
                        Text(
                          'أسيوط ← القاهرة',
                          style: AppFonts.bodyBold.copyWith(fontSize: 17),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'الجمعة 4 ديسمبر · 07:05 · عربة 5 · كرسي 1',
                      style: AppFonts.bodyRegular,
                    ),
                    const Divider(height: 20, color: AppColors.borderLight),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('الشباك · نقدي', style: AppFonts.bodyBold),
                        Text('قناة الحجز', style: AppFonts.subtitle),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const Text(AppStrings.cancelReason, style: AppFonts.subtitle),
              const SizedBox(height: 6),
              InkWell(
                onTap: () {
                  setState(() {
                    _reason = _reason == 'طلب الراكب'
                        ? 'تأجيل السفر'
                        : 'طلب الراكب';
                  });
                },
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(Icons.chevron_left, color: AppColors.slateGray),
                      Text(_reason, style: AppFonts.bodyBold),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const RefundSummaryCard(
                ticketPrice: 185,
                refundMethod: 'نقدي',
                refundedAmount: 185,
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.warningBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Flexible(
                      child: Text(
                        AppStrings.cancelWarningNote,
                        style: AppFonts.bodyMedium
                            .copyWith(color: AppColors.warningBrown),
                        textAlign: TextAlign.right,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.warning_amber_rounded,
                        color: AppColors.warningBrown, size: 20),
                  ],
                ),
              ),
              const Spacer(),
              PrimaryActionButton(
                label: AppStrings.confirmCancelRefund,
                onPressed: () => Navigator.pop(context),
              ),
              const SizedBox(height: 10),
              SecondaryActionButton(
                label: AppStrings.back,
                isOutlined: true,
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
