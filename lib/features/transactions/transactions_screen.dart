import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/static_data.dart';
import '../home/home_screen.dart';
import '../booking/booking_screen.dart';
import '../activate_ticket/activate_ticket_screen.dart';
import '../shift_closing/shift_closing_screen.dart';
import '../cancel_refund/cancel_refund_screen.dart';
import 'transactions_widgets.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  int _filterIndex = 0;
  String _query = '';

  List<TicketTransactionModel> get _filteredList {
    return StaticData.transactions.where((item) {
      final matchesFilter = switch (_filterIndex) {
        1 => item.status == TicketStatusType.pending,
        2 => item.status == TicketStatusType.activated,
        3 => item.status == TicketStatusType.cancelled,
        _ => true,
      };
      final matchesSearch = _query.isEmpty ||
          item.ticketCode.toLowerCase().contains(_query.toLowerCase());
      return matchesFilter && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final list = _filteredList;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: 3,
        onTap: (i) {
          if (i == 3) return;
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
              Text(AppStrings.transactionsTitle,
                  style: AppFonts.sectionTitle.copyWith(fontSize: 24)),
              const Text(AppStrings.transactionsSubtitle,
                  style: AppFonts.subtitle),
              const SizedBox(height: 14),
              Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: AppColors.slateGray),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        onChanged: (v) => setState(() => _query = v),
                        style: AppFonts.bodyBold,
                        decoration: const InputDecoration(
                          hintText: AppStrings.searchPlaceholder,
                          hintStyle: AppFonts.bodyRegular,
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              TransactionFilterBar(
                selectedIndex: _filterIndex,
                onSelect: (i) => setState(() => _filterIndex = i),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: ListView.separated(
                    itemCount: list.length,
                    separatorBuilder: (_, __) =>
                        const Divider(height: 1, color: AppColors.borderLight),
                    itemBuilder: (context, index) {
                      return TransactionRowTile(
                        item: list[index],
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const CancelRefundScreen()),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
