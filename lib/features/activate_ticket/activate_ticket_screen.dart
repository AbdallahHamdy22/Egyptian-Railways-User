import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/static_data.dart';
import '../home/home_screen.dart';
import '../booking/booking_screen.dart';
import '../transactions/transactions_screen.dart';
import '../shift_closing/shift_closing_screen.dart';
import '../activation_success/activation_success_screen.dart';
import '../activation_error/activation_error_screen.dart';
import 'activate_ticket_widgets.dart';

class ActivateTicketScreen extends StatefulWidget {
  const ActivateTicketScreen({super.key});

  @override
  State<ActivateTicketScreen> createState() => _ActivateTicketScreenState();
}

class _ActivateTicketScreenState extends State<ActivateTicketScreen> {
  bool _isBookingNumberMode = true;
  final _searchController = TextEditingController(text: 'ENR-482913');

  @override
  Widget build(BuildContext context) {
    final ticket = StaticData.transactions.first;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: 2,
        onTap: (i) {
          if (i == 2) return;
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
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppStrings.activateTicketTitle,
                  style: AppFonts.sectionTitle.copyWith(fontSize: 24)),
              const Text(AppStrings.activateTicketSubtitle,
                  style: AppFonts.subtitle),
              const SizedBox(height: 14),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.successBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.successGreen,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      AppStrings.qrScannerConnected,
                      style: AppFonts.bodyMedium
                          .copyWith(color: AppColors.successGreen),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ActivateModeSwitcher(
                isBookingNumberMode: _isBookingNumberMode,
                onChanged: (v) => setState(() => _isBookingNumberMode = v),
              ),
              const SizedBox(height: 14),
              const Text(AppStrings.bookingNumber, style: AppFonts.subtitle),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 50,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(14),
                        border:
                            Border.all(color: AppColors.navyDark, width: 1.5),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search, color: AppColors.slateGray),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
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
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.navyDark,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(AppStrings.search,
                          style: AppFonts.buttonText),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TicketPreviewCard(ticket: ticket),
              const Spacer(),
              PrimaryActionButton(
                label: AppStrings.activateTicket,
                icon: Icons.check,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ActivationSuccessScreen()),
                  );
                },
              ),
              const SizedBox(height: 10),
              SecondaryActionButton(
                label: AppStrings.scanAnotherTicket,
                icon: Icons.camera_alt_outlined,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ActivationErrorScreen()),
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
