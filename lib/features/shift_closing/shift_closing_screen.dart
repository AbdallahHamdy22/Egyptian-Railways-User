import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/static_data.dart';
import '../home/home_screen.dart';
import '../booking/booking_screen.dart';
import '../activate_ticket/activate_ticket_screen.dart';
import '../transactions/transactions_screen.dart';
import '../login/login_screen.dart';
import 'shift_closing_widgets.dart';

class ShiftClosingScreen extends StatefulWidget {
  const ShiftClosingScreen({super.key});

  @override
  State<ShiftClosingScreen> createState() => _ShiftClosingScreenState();
}

class _ShiftClosingScreenState extends State<ShiftClosingScreen> {
  final _cashController = TextEditingController(text: '9,213');

  @override
  Widget build(BuildContext context) {
    final s = StaticData.shiftSummary;
    final staff = StaticData.currentStaff;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: 4,
        onTap: (i) {
          if (i == 4) return;
          final pages = [
            const HomeScreen(),
            const BookingScreen(),
            const ActivateTicketScreen(),
            const TransactionsScreen(),
            const ShiftClosingScreen(),
          ];
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (_) => pages[i]));
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppStrings.shiftClosingTitle,
                  style: AppFonts.sectionTitle.copyWith(fontSize: 24)),
              Text(
                '${staff.shiftTime} · ${staff.windowName} · ${staff.employeeName}',
                style: AppFonts.subtitle,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  ShiftStatBox(label: 'مباعة', value: '${s.soldCount}'),
                  const SizedBox(width: 8),
                  ShiftStatBox(label: 'مفعّلة', value: '${s.activatedCount}'),
                  const SizedBox(width: 8),
                  ShiftStatBox(
                    label: 'ملغاة',
                    value: '${s.cancelledCount}',
                    valueColor: AppColors.primaryRed,
                  ),
                  const SizedBox(width: 8),
                  ShiftStatBox(label: 'غرامات', value: '${s.finesCount}'),
                ],
              ),
              const SizedBox(height: 14),
              RevenueBreakdownCard(
                cashAmount: s.cashRevenue,
                cashPercent: s.cashPercentage,
                cardAmount: s.cardRevenue,
                cardPercent: s.cardPercentage,
                walletAmount: s.walletRevenue,
                walletPercent: s.walletPercentage,
                totalAmount: s.totalRevenue,
              ),
              const SizedBox(height: 14),
              const Text(
                'النقدي الفعلي في الدرج (المتوقع 9,213)',
                style: AppFonts.subtitle,
              ),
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
                    const Text(AppStrings.currency, style: AppFonts.bodyBold),
                    const SizedBox(width: 6),
                    Expanded(
                      child: TextField(
                        controller: _cashController,
                        textAlign: TextAlign.left,
                        style: AppFonts.bodyBold.copyWith(fontSize: 17),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                decoration: BoxDecoration(
                  color: AppColors.successBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '0 ${AppStrings.currency} · مطابق',
                      style: AppFonts.bodyBold
                          .copyWith(color: AppColors.successGreen),
                    ),
                    Text(
                      'الفرق',
                      style: AppFonts.bodyMedium
                          .copyWith(color: AppColors.successGreen),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.warningBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Flexible(
                      child: Text(
                        '${s.pendingTicketsNextShift} تذكرة بانتظار التفعيل هتفضل متاحة للوردية الجاية.',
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
              const SizedBox(height: 16),
              PrimaryActionButton(
                label: AppStrings.closeShiftLogout,
                icon: Icons.lock_outline,
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (_) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
