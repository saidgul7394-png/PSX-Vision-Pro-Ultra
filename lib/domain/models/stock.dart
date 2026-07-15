class StockPricePoint {
  final String date;
  final double open;
  final double high;
  final double low;
  final double close;
  final int volume;
  final double? rsi;
  final double? macd;
  final double? sma;
  final double? ema;

  StockPricePoint({
    required this.date,
    required this.open,
    required this.high,
    required this.low,
    required this.close,
    required this.volume,
    this.rsi,
    this.macd,
    this.sma,
    this.ema,
  });

  factory StockPricePoint.fromJson(Map<String, dynamic> json) {
    return StockPricePoint(
      date: json['date'] as String,
      open: (json['open'] as num).toDouble(),
      high: (json['high'] as num).toDouble(),
      low: (json['low'] as num).toDouble(),
      close: (json['close'] as num).toDouble(),
      volume: (json['volume'] as num).toInt(),
      rsi: json['rsi'] != null ? (json['rsi'] as num).toDouble() : null,
      macd: json['macd'] != null ? (json['macd'] as num).toDouble() : null,
      sma: json['sma'] != null ? (json['sma'] as num).toDouble() : null,
      ema: json['ema'] != null ? (json['ema'] as num).toDouble() : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'date': date,
    'open': open,
    'high': high,
    'low': low,
    'close': close,
    'volume': volume,
    'rsi': rsi,
    'macd': macd,
    'sma': sma,
    'ema': ema,
  };
}

class Stock {
  final String symbol;
  final String name;
  final String sector;
  final double price;
  final double change;
  final double changePercent;
  final int volume;
  final double marketCap;
  final double high52w;
  final double low52w;
  final double peRatio;
  final double dividendYield;
  final double eps;
  final String profile;
  final List<StockPricePoint> historicalData;

  Stock({
    required this.symbol,
    required this.name,
    required this.sector,
    required this.price,
    required this.change,
    required this.changePercent,
    required this.volume,
    required this.marketCap,
    required this.high52w,
    required this.low52w,
    required this.peRatio,
    required this.dividendYield,
    required this.eps,
    required this.profile,
    required this.historicalData,
  });

  factory Stock.fromJson(Map<String, dynamic> json) {
    var historyList = json['historicalData'] as List? ?? [];
    List<StockPricePoint> history = historyList
        .map((e) => StockPricePoint.fromJson(e as Map<String, dynamic>))
        .toList();

    return Stock(
      symbol: json['symbol'] as String,
      name: json['name'] as String,
      sector: json['sector'] as String,
      price: (json['price'] as num).toDouble(),
      change: (json['change'] as num).toDouble(),
      changePercent: (json['changePercent'] as num).toDouble(),
      volume: (json['volume'] as num).toInt(),
      marketCap: (json['marketCap'] as num).toDouble(),
      high52w: (json['high52w'] as num).toDouble(),
      low52w: (json['low52w'] as num).toDouble(),
      peRatio: (json['peRatio'] as num).toDouble(),
      dividendYield: (json['dividendYield'] as num).toDouble(),
      eps: (json['eps'] as num).toDouble(),
      profile: json['profile'] as String? ?? '',
      historicalData: history,
    );
  }

  Map<String, dynamic> toJson() => {
    'symbol': symbol,
    'name': name,
    'sector': sector,
    'price': price,
    'change': change,
    'changePercent': changePercent,
    'volume': volume,
    'marketCap': marketCap,
    'high52w': high52w,
    'low52w': low52w,
    'peRatio': peRatio,
    'dividendYield': dividendYield,
    'eps': eps,
    'profile': profile,
    'historicalData': historicalData.map((e) => e.toJson()).toList(),
  };
}
