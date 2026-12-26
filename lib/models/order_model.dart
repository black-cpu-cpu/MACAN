class OrderModel {
  final String time;
  final String address;
  final String price;

  const OrderModel({
    required this.time,
    required this.address,
    required this.price,
  });
}

class DailyStatsModel {
  final String date;
  final String summary;
  final List<OrderModel> orders;

  const DailyStatsModel({
    required this.date,
    required this.summary,
    required this.orders,
  });
}