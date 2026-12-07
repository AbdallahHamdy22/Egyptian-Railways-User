import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/common_widgets.dart';
import '../activation_success/activation_success_screen.dart';
import 'ticket_fine_widgets.dart';

class TicketFineScreen extends StatelessWidget {
  const TicketFineScreen({super.key});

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
                      Text(AppStrings.ticketDetailsTitle,
                          style: AppFonts.sectionTitle.copyWith(fontSize: 22)),
                      const Text('بانتظار التفعيل · ENR-482913',
                          style: AppFonts.subtitle),
                    ],
                  ),
                  const CircularBackButton(),
                ],
              ),
              const SizedBox(height: 18),
              const FineTicketHeaderCard(),
              const SizedBox(height: 14),
              const DueFineAlertCard(),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '23 ${AppStrings.currency}',
                    style: AppFonts.bodyBold
                        .copyWith(color: AppColors.primaryRed, fontSize: 18),
                  ),
                  const Text(
                    'الغرامة المطلوبة (1/8 × 185)',
                    style: AppFonts.subtitle,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.softBlueBg,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.navyDark, width: 1.5),
                ),
                child: const Text('نقدي', style: AppFonts.bodyBold),
              ),
              const Spacer(),
              PrimaryActionButton(
                label: AppStrings.collectFineAndActivate,
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ActivationSuccessScreen()),
                  );
                },
              ),
              const SizedBox(height: 10),
              SecondaryActionButton(
                label: AppStrings.scanAnotherTicket,
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
