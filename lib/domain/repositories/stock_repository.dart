import '../models/stock.dart';
import '../models/dividend.dart';
import '../models/corporate_event.dart';

abstract class StockRepository {
  Future<List<Stock>> getStocks();
  Future<Stock?> getStockBySymbol(String symbol);
  Future<List<StockPricePoint>> getHistoricalData(String symbol, String timeframe);
  
  // Dividends API
  Future<List<DividendData>> getUpcomingDividends();
  Future<List<DividendData>> getHighestDividendStocks();
  
  // Corporate Events API
  Future<List<CorporateEvent>> getCorporateEvents();
  
  // Real-time operations
  Stream<double> getLivePriceStream(String symbol);
}
