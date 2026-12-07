import '../core/widgets/common_widgets.dart';

class StaffSessionModel {
  final String employeeCode;
  final String employeeName;
  final String stationName;
  final String windowName;
  final String shiftTime;

  const StaffSessionModel({
    required this.employeeCode,
    required this.employeeName,
    required this.stationName,
    required this.windowName,
    required this.shiftTime,
  });
}

class TrainTripModel {
  final String id;
  final String trainNumber;
  final String trainClass;
  final String departureTime;
  final String arrivalTime;
  final int price;
  final int availableSeats;
  final bool lowSeatsWarning;

  const TrainTripModel({
    required this.id,
    required this.trainNumber,
    required this.trainClass,
    required this.departureTime,
    required this.arrivalTime,
    required this.price,
    required this.availableSeats,
    this.lowSeatsWarning = false,
  });
}

class TicketTransactionModel {
  final String ticketCode;
  final String fromStation;
  final String toStation;
  final String trainNumber;
  final String dateText;
  final String departureTime;
  final String arrivalTime;
  final int coachNumber;
  final int seatNumber;
  final int price;
  final String timeStamp;
  final String paymentMethod;
  final String bookingChannel;
  final TicketStatusType status;

  const TicketTransactionModel({
    required this.ticketCode,
    required this.fromStation,
    required this.toStation,
    required this.trainNumber,
    required this.dateText,
    required this.departureTime,
    required this.arrivalTime,
    required this.coachNumber,
    required this.seatNumber,
    required this.price,
    required this.timeStamp,
    required this.paymentMethod,
    required this.bookingChannel,
    required this.status,
  });
}

class ShiftSummaryModel {
  final int soldCount;
  final int activatedCount;
  final int cancelledCount;
  final int finesCount;
  final int cashRevenue;
  final int cashPercentage;
  final int cardRevenue;
  final int cardPercentage;
  final int walletRevenue;
  final int walletPercentage;
  final int totalRevenue;
  final int pendingTicketsNextShift;

  const ShiftSummaryModel({
    required this.soldCount,
    required this.activatedCount,
    required this.cancelledCount,
    required this.finesCount,
    required this.cashRevenue,
    required this.cashPercentage,
    required this.cardRevenue,
    required this.cardPercentage,
    required this.walletRevenue,
    required this.walletPercentage,
    required this.totalRevenue,
    required this.pendingTicketsNextShift,
  });
}

class StaticData {
  StaticData._();

  static const StaffSessionModel currentStaff = StaffSessionModel(
    employeeCode: 'EMP-20418',
    employeeName: 'أحمد سعيد',
    stationName: 'محطة القاهرة',
    windowName: 'شباك 2',
    shiftTime: '08:00 – 16:00',
  );

  static const List<TrainTripModel> availableTrips = [
    TrainTripModel(
      id: '971',
      trainNumber: '971',
      trainClass: 'مكيف تحسين · ثانية',
      departureTime: '07:05',
      arrivalTime: '13:05',
      price: 185,
      availableSeats: 12,
    ),
    TrainTripModel(
      id: '981',
      trainNumber: '981',
      trainClass: 'VIP · أولى',
      departureTime: '09:30',
      arrivalTime: '15:50',
      price: 320,
      availableSeats: 5,
      lowSeatsWarning: true,
    ),
    TrainTripModel(
      id: '1005',
      trainNumber: '1005',
      trainClass: 'مكيف · ثانية',
      departureTime: '12:15',
      arrivalTime: '18:20',
      price: 175,
      availableSeats: 31,
    ),
  ];

  static const Set<int> bookedSeats = {
    3, 5, 6, 10, 12, 13, 15, 18, 21, 24, 25, 26, 31
  };

  static const List<TicketTransactionModel> transactions = [
    TicketTransactionModel(
      ticketCode: 'ENR-482913',
      fromStation: 'أسيوط',
      toStation: 'القاهرة',
      trainNumber: '971',
      dateText: 'الجمعة 4 ديسمبر',
      departureTime: '07:05',
      arrivalTime: '13:05',
      coachNumber: 5,
      seatNumber: 1,
      price: 185,
      timeStamp: '09:36',
      paymentMethod: 'مدفوعة إلكترونيًا',
      bookingChannel: 'الشباك · نقدي',
      status: TicketStatusType.pending,
    ),
    TicketTransactionModel(
      ticketCode: 'ENR-482911',
      fromStation: 'أسيوط',
      toStation: 'القاهرة',
      trainNumber: '971',
      dateText: 'الجمعة 4 ديسمبر',
      departureTime: '07:05',
      arrivalTime: '13:05',
      coachNumber: 5,
      seatNumber: 2,
      price: 185,
      timeStamp: '09:31',
      paymentMethod: 'نقدي',
      bookingChannel: 'الشباك · نقدي',
      status: TicketStatusType.activated,
    ),
    TicketTransactionModel(
      ticketCode: 'ENR-482906',
      fromStation: 'أسيوط',
      toStation: 'القاهرة',
      trainNumber: '981',
      dateText: 'الجمعة 4 ديسمبر',
      departureTime: '09:30',
      arrivalTime: '15:50',
      coachNumber: 3,
      seatNumber: 8,
      price: 240,
      timeStamp: '09:24',
      paymentMethod: 'بطاقة (POS)',
      bookingChannel: 'الشباك · بطاقة',
      status: TicketStatusType.activated,
    ),
    TicketTransactionModel(
      ticketCode: 'ENR-482899',
      fromStation: 'أسيوط',
      toStation: 'المنيا',
      trainNumber: '1005',
      dateText: 'الجمعة 4 ديسمبر',
      departureTime: '12:15',
      arrivalTime: '14:00',
      coachNumber: 4,
      seatNumber: 14,
      price: 60,
      timeStamp: '09:18',
      paymentMethod: 'مدفوعة إلكترونيًا',
      bookingChannel: 'التطبيق',
      status: TicketStatusType.pending,
    ),
    TicketTransactionModel(
      ticketCode: 'ENR-482890',
      fromStation: 'أسيوط',
      toStation: 'سوهاج',
      trainNumber: '971',
      dateText: 'الجمعة 4 ديسمبر',
      departureTime: '07:05',
      arrivalTime: '08:30',
      coachNumber: 2,
      seatNumber: 19,
      price: 95,
      timeStamp: '09:05',
      paymentMethod: 'نقدي',
      bookingChannel: 'الشباك · نقدي',
      status: TicketStatusType.cancelled,
    ),
  ];

  static const ShiftSummaryModel shiftSummary = ShiftSummaryModel(
    soldCount: 128,
    activatedCount: 96,
    cancelledCount: 3,
    finesCount: 4,
    cashRevenue: 9213,
    cashPercentage: 62,
    cardRevenue: 3250,
    cardPercentage: 22,
    walletRevenue: 2397,
    walletPercentage: 16,
    totalRevenue: 14860,
    pendingTicketsNextShift: 14,
  );
}
