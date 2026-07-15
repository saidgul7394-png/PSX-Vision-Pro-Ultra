import 'dart:async';
import 'dart:math';
import '../../domain/models/stock.dart';
import '../../domain/models/dividend.dart';
import '../../domain/models/corporate_event.dart';
import '../../domain/repositories/stock_repository.dart';

class MockStockRepository implements StockRepository {
  final _random = Random();

  final List<Stock> _cachedStocks = [
    Stock(
      symbol: "HUBC",
      name: "The Hub Power Company Limited",
      sector: "Power Generation & Distribution",
      price: 114.25,
      change: 3.45,
      changePercent: 3.11,
      volume: 12450800,
      marketCap: 148.18,
      high52w: 145.50,
      low52w: 92.10,
      peRatio: 6.8,
      dividendYield: 15.3,
      eps: 16.80,
      profile: "The Hub Power Company Limited (HUBC) is the largest independent power producer (IPP) in Pakistan. It operates a massive oil-fired power station in Balochistan, a coal-fired plant near Karachi, and has significant holdings in renewable energy projects across the nation.",
      historicalData: _generateMockHistory(114.25),
    ),
    Stock(
      symbol: "LUCK",
      name: "Lucky Cement Limited",
      sector: "Cement",
      price: 845.50,
      change: -12.30,
      changePercent: -1.43,
      volume: 2315000,
      marketCap: 265.48,
      high52w: 960.00,
      low52w: 710.00,
      peRatio: 7.2,
      dividendYield: 4.1,
      eps: 117.43,
      profile: "Lucky Cement Limited is one of the largest cement manufacturers in Pakistan, with production facilities in both North and South zones. It is part of the prestigious Yunus Brothers Group (YBG) and also has operations internationally in Iraq and the Democratic Republic of Congo.",
      historicalData: _generateMockHistory(845.50),
    ),
    Stock(
      symbol: "ENGRO",
      name: "Engro Corporation Limited",
      sector: "Fertilizer & Conglomerates",
      price: 342.10,
      change: 5.80,
      changePercent: 1.72,
      volume: 4850000,
      marketCap: 197.10,
      high52w: 388.00,
      low52w: 285.00,
      peRatio: 5.9,
      dividendYield: 11.7,
      eps: 57.98,
      profile: "Engro Corporation is one of Pakistan's largest conglomerates, operating in fertilizers, petrochemicals, energy, terminal services, telecom infrastructure, and foods. It is highly regarded for its corporate governance and robust dividend payouts.",
      historicalData: _generateMockHistory(342.10),
    ),
    Stock(
      symbol: "OGDC",
      name: "Oil & Gas Development Company Limited",
      sector: "Oil & Gas Exploration",
      price: 138.60,
      change: 4.25,
      changePercent: 3.16,
      volume: 18450000,
      marketCap: 596.12,
      high52w: 172.00,
      low52w: 110.00,
      peRatio: 3.8,
      dividendYield: 9.3,
      eps: 36.47,
      profile: "Oil & Gas Development Company Limited (OGDCL) is the national oil and gas company of Pakistan. It is the market leader in exploration, drilling, and production of crude oil and natural gas, holding the largest portfolio of exploration acreage in the country.",
      historicalData: _generateMockHistory(138.60),
    ),
    Stock(
      symbol: "SYS",
      name: "Systems Limited",
      sector: "Technology & Communication",
      price: 462.80,
      change: 18.35,
      changePercent: 4.13,
      volume: 5910000,
      marketCap: 134.50,
      high52w: 580.00,
      low52w: 375.00,
      peRatio: 18.2,
      dividendYield: 1.8,
      eps: 25.43,
      profile: "Systems Limited is Pakistan's premier global technology solutions company. It is a pioneer in software development, cloud services, and digital transformation, exporting premium tech services to markets across North America, Europe, the Middle East, and Asia-Pacific.",
      historicalData: _generateMockHistory(462.80),
    ),
  ];

  static List<StockPricePoint> _generateMockHistory(double closePrice) {
    List<StockPricePoint> list = [];
    var now = DateTime.now();
    double currentPrice = closePrice;
    for (int i = 29; i >= 0; i--) {
      var date = now.subtract(Duration(days: i));
      var dateStr = "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
      double open = currentPrice - (Random().nextDouble() - 0.48) * 4;
      double close = currentPrice + (Random().nextDouble() - 0.48) * 4;
      double high = max(open, close) + Random().nextDouble() * 3;
      double low = min(open, close) - Random().nextDouble() * 3;
      
      list.add(StockPricePoint(
        date: dateStr,
        open: open,
        high: high,
        low: low,
        close: close,
        volume: 100000 + Random().nextInt(900000),
        rsi: 45 + Random().nextDouble() * 25,
        sma: close - 2 + Random().nextDouble() * 4,
      ));
      currentPrice = close;
    }
    return list;
  }

  @override
  Future<List<Stock>> getStocks() async {
    await Future.delayed(const Duration(milliseconds: 600)); // Simulate API lag
    return _cachedStocks;
  }

  @override
  Future<Stock?> getStockBySymbol(String symbol) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _cachedStocks.firstWhere((element) => element.symbol == symbol);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<StockPricePoint>> getHistoricalData(String symbol, String timeframe) async {
    await Future.delayed(const Duration(milliseconds: 500));
    var stock = _cachedStocks.firstWhere((element) => element.symbol == symbol, orElse: () => _cachedStocks.first);
    return stock.historicalData;
  }

  @override
  Future<List<DividendData>> getUpcomingDividends() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      DividendData(
        id: "div-hubc-1",
        symbol: "HUBC",
        companyName: "Hub Power Company Limited",
        type: "Interim",
        percentage: 120,
        amount: 12.00,
        recordDate: "2026-08-01",
        bookClosureStart: "2026-08-02",
        bookClosureEnd: "2026-08-08",
        paymentDate: "2026-08-25",
        yieldPercent: 15.3,
      ),
      DividendData(
        id: "div-engro-1",
        symbol: "ENGRO",
        companyName: "Engro Corporation Limited",
        type: "Interim",
        percentage: 150,
        amount: 15.00,
        recordDate: "2026-07-28",
        bookClosureStart: "2026-07-29",
        bookClosureEnd: "2026-08-04",
        paymentDate: "2026-08-20",
        yieldPercent: 11.7,
      ),
    ];
  }

  @override
  Future<List<DividendData>> getHighestDividendStocks() async {
    var upcoming = await getUpcomingDividends();
    return upcoming..sort((a, b) => b.yieldPercent.compareTo(a.yieldPercent));
  }

  @override
  Future<List<CorporateEvent>> getCorporateEvents() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return [
      CorporateEvent(
        id: "evt-hubc-1",
        symbol: "HUBC",
        companyName: "Hub Power Company Limited",
        type: "Board Meeting",
        title: "HUBC Board Meeting for Q4 Accounts",
        description: "The Board of Directors of HUBC will meet to approve financial accounts and consider final dividend payout recommendations.",
        date: "2026-07-25",
        time: "11:30 AM",
        agenda: "Approval of financial reports & dividend considerations",
      ),
      CorporateEvent(
        id: "evt-sys-1",
        symbol: "SYS",
        companyName: "Systems Limited",
        type: "Bonus Share",
        title: "Bonus Share Announcement",
        description: "Systems Limited has declared a 20% bonus share issue to all existing shareholders.",
        date: "2026-08-15",
        bonusPercentage: 20.0,
      )
    ];
  }

  @override
  Stream<double> getLivePriceStream(String symbol) {
    // Generate a ticking stock price changes every 2 seconds
    double basePrice = 100.0;
    try {
      basePrice = _cachedStocks.firstWhere((element) => element.symbol == symbol).price;
    } catch (_) {}
    
    double currentPrice = basePrice;
    return Stream.periodic(const Duration(seconds: 2), (_) {
      double percentChange = (_random.nextDouble() - 0.49) * 0.01; // tiny fluctuate
      currentPrice = currentPrice * (1 + percentChange);
      return double.parse(currentPrice.toStringAsFixed(2));
    }).asBroadcastStream();
  }
}
