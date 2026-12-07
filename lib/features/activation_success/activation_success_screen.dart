import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/common_widgets.dart';
import '../home/home_screen.dart';
import 'activation_success_widgets.dart';

class ActivationSuccessScreen extends StatelessWidget {
  const ActivationSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Container(
                width: 84,
                height: 84,
                decoration: const BoxDecoration(
                  color: AppColors.successBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: AppColors.successGreen,
                  size: 40,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                AppStrings.ticketActivatedSuccess,
                style: AppFonts.displayTitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              const Text(
                'فُعّلت 09:41 · شباك 2 · محطة أسيوط',
                style: AppFonts.subtitle,
              ),
              const SizedBox(height: 22),
              const ActivatedTicketSummaryCard(
                routeText: '971 · أسيوط ← القاهرة',
                coachSeatText: '5 · 1',
              ),
              const Spacer(),
              PrimaryActionButton(
                label: AppStrings.scanAnotherTicket,
                icon: Icons.camera_alt_outlined,
                onPressed: () => Navigator.pop(context),
              ),
              const SizedBox(height: 10),
              SecondaryActionButton(
                label: AppStrings.backToHome,
                icon: Icons.home_outlined,
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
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
