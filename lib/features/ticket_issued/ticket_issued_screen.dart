import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/static_data.dart';
import '../activation_success/activation_success_screen.dart';
import '../booking/booking_screen.dart';
import 'ticket_issued_widgets.dart';

class TicketIssuedScreen extends StatelessWidget {
  final TrainTripModel trip;
  final String fromStation;
  final String toStation;
  final int seatNumber;

  const TicketIssuedScreen({
    super.key,
    required this.trip,
    required this.fromStation,
    required this.toStation,
    required this.seatNumber,
  });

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
              Text(AppStrings.ticketIssuedTitle,
                  style: AppFonts.sectionTitle.copyWith(fontSize: 24)),
              Text(
                'نقدي · ${trip.price} ${AppStrings.currency}',
                style: AppFonts.subtitle,
              ),
              const SizedBox(height: 18),
              IssuedTicketCard(
                trip: trip,
                fromStation: fromStation,
                toStation: toStation,
                seatNumber: seatNumber,
              ),
              const Spacer(),
              PrimaryActionButton(
                label: AppStrings.activateAndPrint,
                icon: Icons.check,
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
                label: AppStrings.activateOnly,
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
                label: AppStrings.bookAnotherTicket,
                isOutlined: true,
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const BookingScreen()),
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
