class CorporateEvent {
  final String id;
  final String symbol;
  final String companyName;
  final String type; // Board Meeting, AGM, EGM, Bonus Share, Right Share, Split
  final String title;
  final String description;
  final String date;
  final String? time;
  final String? agenda;
  final double? dividendDeclared;
  final double? bonusPercentage;

  CorporateEvent({
    required this.id,
    required this.symbol,
    required this.companyName,
    required this.type,
    required this.title,
    required this.description,
    required this.date,
    this.time,
    this.agenda,
    this.dividendDeclared,
    this.bonusPercentage,
  });

  factory CorporateEvent.fromJson(Map<String, dynamic> json) {
    return CorporateEvent(
      id: json['id'] as String,
      symbol: json['symbol'] as String,
      companyName: json['companyName'] as String,
      type: json['type'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      date: json['date'] as String,
      time: json['time'] as String?,
      agenda: json['agenda'] as String?,
      dividendDeclared: json['dividendDeclared'] != null ? (json['dividendDeclared'] as num).toDouble() : null,
      bonusPercentage: json['bonusPercentage'] != null ? (json['bonusPercentage'] as num).toDouble() : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'symbol': symbol,
    'companyName': companyName,
    'type': type,
    'title': title,
    'description': description,
    'date': date,
    'time': time,
    'agenda': agenda,
    'dividendDeclared': dividendDeclared,
    'bonusPercentage': bonusPercentage,
  };
}
// Definition of some events
