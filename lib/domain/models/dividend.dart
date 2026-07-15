class DividendData {
  final String id;
  final String symbol;
  final String companyName;
  final String type; // Interim, Final, Special
  final double percentage;
  final double amount;
  final String recordDate;
  final String bookClosureStart;
  final String bookClosureEnd;
  final String paymentDate;
  final double yieldPercent;

  DividendData({
    required this.id,
    required this.symbol,
    required this.companyName,
    required this.type,
    required this.percentage,
    required this.amount,
    required this.recordDate,
    required this.bookClosureStart,
    required this.bookClosureEnd,
    required this.paymentDate,
    required this.yieldPercent,
  });

  factory DividendData.fromJson(Map<String, dynamic> json) {
    return DividendData(
      id: json['id'] as String,
      symbol: json['symbol'] as String,
      companyName: json['companyName'] as String,
      type: json['type'] as String,
      percentage: (json['percentage'] as num).toDouble(),
      amount: (json['amount'] as num).toDouble(),
      recordDate: json['recordDate'] as String,
      bookClosureStart: json['bookClosureStart'] as String,
      bookClosureEnd: json['bookClosureEnd'] as String,
      paymentDate: json['paymentDate'] as String,
      yieldPercent: (json['yieldPercent'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'symbol': symbol,
    'companyName': companyName,
    'type': type,
    'percentage': percentage,
    'amount': amount,
    'recordDate': recordDate,
    'bookClosureStart': bookClosureStart,
    'bookClosureEnd': bookClosureEnd,
    'paymentDate': paymentDate,
    'yieldPercent': yieldPercent,
  };
}
