import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/static_data.dart';
import '../ticket_issued/ticket_issued_screen.dart';
import 'seat_selection_widgets.dart';

class SeatSelectionScreen extends StatefulWidget {
  final TrainTripModel trip;
  final String fromStation;
  final String toStation;

  const SeatSelectionScreen({
    super.key,
    required this.trip,
    required this.fromStation,
    required this.toStation,
  });

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  int _selectedSeat = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: 1,
        onTap: (_) => Navigator.pop(context),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
          child: Column(
            children: [
              Row(
                children: [
                  const CircularBackButton(),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppStrings.selectSeatTitle,
                          style: AppFonts.sectionTitle.copyWith(fontSize: 22)),
                      Text(
                        'الخطوة 2 من 2 · قطار ${widget.trip.trainNumber} · عربة 5',
                        style: AppFonts.subtitle,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SeatLegendItem(
                    color: AppColors.white,
                    label: AppStrings.available,
                    hasBorder: true,
                  ),
                  SizedBox(width: 16),
                  SeatLegendItem(
                    color: AppColors.borderLight,
                    label: AppStrings.booked,
                  ),
                  SizedBox(width: 16),
                  SeatLegendItem(
                    color: AppColors.primaryRed,
                    label: AppStrings.selected,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Expanded(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: ListView.separated(
                    itemCount: 8,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, rowIndex) {
                      final base = rowIndex * 4;
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              _buildSeat(base + 1),
                              const SizedBox(width: 10),
                              _buildSeat(base + 2),
                            ],
                          ),
                          Row(
                            children: [
                              _buildSeat(base + 3),
                              const SizedBox(width: 10),
                              _buildSeat(base + 4),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('عربة 5 · كرسي $_selectedSeat',
                      style: AppFonts.bodyBold),
                  Text(
                    '${widget.trip.price} ${AppStrings.currency}',
                    style: AppFonts.bodyBold.copyWith(fontSize: 18),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              PrimaryActionButton(
                label: AppStrings.confirmIssueTicket,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TicketIssuedScreen(
                        trip: widget.trip,
                        fromStation: widget.fromStation,
                        toStation: widget.toStation,
                        seatNumber: _selectedSeat,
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

  Widget _buildSeat(int number) {
    return SeatTile(
      seatNumber: number,
      isBooked: StaticData.bookedSeats.contains(number),
      isSelected: _selectedSeat == number,
      onTap: () => setState(() => _selectedSeat = number),
    );
  }
}
