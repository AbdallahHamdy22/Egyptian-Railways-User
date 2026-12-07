import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/static_data.dart';
import '../booking/booking_screen.dart';
import '../activate_ticket/activate_ticket_screen.dart';
import '../transactions/transactions_screen.dart';
import '../shift_closing/shift_closing_screen.dart';
import '../ticket_fine/ticket_fine_screen.dart';
import 'home_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _onNavTap(BuildContext context, int index) {
    if (index == 0) return;
    Widget target;
    switch (index) {
      case 1:
        target = const BookingScreen();
        break;
      case 2:
        target = const ActivateTicketScreen();
        break;
      case 3:
        target = const TransactionsScreen();
        break;
      default:
        target = const ShiftClosingScreen();
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => target),
    );
  }

  @override
  Widget build(BuildContext context) {
    final staff = StaticData.currentStaff;
    final recent = StaticData.transactions.take(2).toList();

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: 0,
        onTap: (i) => _onNavTap(context, i),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom:12 ,right:16 ,left:16 ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: AppColors.softBlueBg,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.notifications_none,
                      color: AppColors.navyDark,
                    ),
                  ),
                  const SizedBox(width: 8,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${staff.windowName} · ${staff.stationName}',
                        style: AppFonts.sectionTitle,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'الوردية الصباحية ${staff.shiftTime}',
                        style: AppFonts.subtitle,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  HomeActionCard(
                    title: AppStrings.newBooking,
                    icon: Icons.confirmation_number_outlined,
                    isDark: true,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const BookingScreen()),
                    ),
                  ),
                  const SizedBox(width: 16),
                  HomeActionCard(
                    title: AppStrings.activateTicket,
                    icon: Icons.check,
                    isDark: false,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ActivateTicketScreen()),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 26),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(AppStrings.recentTransactions,
                      style: AppFonts.sectionTitle),
                  TextButton(
                    onPressed: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const TransactionsScreen()),
                    ),
                    child: Text(
                      AppStrings.viewAll,
                      style: AppFonts.bodyMedium
                          .copyWith(color: AppColors.linkBlue),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Column(
                  children: [
                    RecentTransactionTile(
                      transaction: recent[0],
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const TicketFineScreen()),
                      ),
                    ),
                    const Divider(height: 1, color: AppColors.borderLight),
                    RecentTransactionTile(
                      transaction: recent[1],
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
