import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/static_data.dart';
import '../home/home_screen.dart';
import '../activate_ticket/activate_ticket_screen.dart';
import '../transactions/transactions_screen.dart';
import '../shift_closing/shift_closing_screen.dart';
import '../seat_selection/seat_selection_screen.dart';
import 'booking_widgets.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});
  
  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  String _fromStation = 'أسيوط';
  String _toStation = 'القاهرة';
  int _selectedTripIndex = 0;

  void _swapStations() {
    setState(() {
      final temp = _fromStation;
      _fromStation = _toStation;
      _toStation = temp;
    });
  }

  @override
  Widget build(BuildContext context) {
    final trips = StaticData.availableTrips;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: 1,
        onTap: (i) {
          if (i == 1) return;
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
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircularBackButton(),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppStrings.bookNewTicketTitle,
                          style: AppFonts.sectionTitle.copyWith(fontSize: 22)),
                      const Text(AppStrings.step1Subtitle,
                          style: AppFonts.subtitle),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildPickerBox(
                            label: AppStrings.fromStation,
                            value: _fromStation,
                            icon: Icons.location_on_outlined,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 20, left: 8, right: 8),
                          child: InkWell(
                            onTap: _swapStations,
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: AppColors.softBlueBg,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.swap_vert,
                                  color: AppColors.navyDark),
                            ),
                          ),
                        ),
                        Expanded(
                          child: _buildPickerBox(
                            label: AppStrings.toStation,
                            value: _toStation,
                            icon: Icons.location_on_outlined,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: _buildPickerBox(
                            label: AppStrings.travelDate,
                            value: 'الجمعة 4 ديسمبر',
                            icon: Icons.access_time,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildPickerBox(
                            label: AppStrings.passengersCount,
                            value: '1',
                            centerText: true,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Text(
                '${AppStrings.availableTrips} (4)',
                style: AppFonts.sectionTitle.copyWith(fontSize: 18),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: trips.length,
                  itemBuilder: (context, index) {
                    return TripOptionCard(
                      trip: trips[index],
                      isSelected: _selectedTripIndex == index,
                      onTap: () => setState(() => _selectedTripIndex = index),
                    );
                  },
                ),
              ),
              PrimaryActionButton(
                label: AppStrings.nextSelectSeat,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SeatSelectionScreen(
                        trip: trips[_selectedTripIndex],
                        fromStation: _fromStation,
                        toStation: _toStation,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPickerBox({
    required String label,
    required String value,
    IconData? icon,
    bool centerText = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppFonts.subtitle),
        const SizedBox(height: 5),
        Container(
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Row(
            mainAxisAlignment: centerText
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: AppColors.slateGray),
                const SizedBox(width: 6),
              ],
              Flexible(
                child: Text(
                  value,
                  style: AppFonts.bodyBold,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
