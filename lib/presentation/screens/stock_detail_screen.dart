import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StockDetailScreen extends StatefulWidget {
  final String symbol;
  final String name;

  const StockDetailScreen({super.key, required this.symbol, required this.name});

  @override
  State<StockDetailScreen> createState() => _StockDetailScreenState();
}

class _StockDetailScreenState extends State<StockDetailScreen> {
  String _activeTimeframe = '1D';
  String _activeChartType = 'Candle'; // Candle or Line
  bool _showIndicators = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(widget.symbol, style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        children: [
          // Company metadata header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.name, style: const TextStyle(fontSize: 14, color: Colors.grey)),
                    const SizedBox(height: 6),
                    Text('PKR 114.25', style: GoogleFonts.spaceGrotesk(fontSize: 28, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '+3.11%',
                      style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: const Color(0xFF10B981)),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text('VOL: 12.45M', style: TextStyle(fontSize: 11, color: Colors.grey)),
                ],
              )
            ],
          ),
          const SizedBox(height: 20),

          // Chart Control Panel
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: ['1D', '1W', '1M', '1Y', 'ALL'].map((tf) {
                  final isSelected = _activeTimeframe == tf;
                  return GestureDetector(
                    onTap: () => setState(() => _activeTimeframe = tf),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFF10B981) : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        tf,
                        style: TextStyle(
                          color: isSelected ? Colors.black : Colors.grey,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              IconButton(
                icon: Icon(
                  _activeChartType == 'Candle' ? Icons.candlestick_chart : Icons.show_chart,
                  color: const Color(0xFF10B981),
                ),
                onPressed: () {
                  setState(() {
                    _activeChartType = _activeChartType == 'Candle' ? 'Line' : 'Candle';
                  });
                },
              )
            ],
          ),
          const SizedBox(height: 12),

          // THE CANDLESTICK / LINE TECHNICAL CHART CANVAS
          Container(
            height: 240,
            decoration: BoxDecoration(
              color: theme.brightness == Brightness.dark ? const Color(0xFF0B132B) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF1E293B)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CustomPaint(
                painter: PremiumStockChartPainter(
                  chartType: _activeChartType,
                  showIndicators: _showIndicators,
                  isDark: theme.brightness == Brightness.dark,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Technical indicators panel
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('TECHNICAL ANALYSIS DEVIATIONS', style: GoogleFonts.spaceGrotesk(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
              TextButton.icon(
                icon: const Icon(Icons.tune, size: 14, color: Color(0xFF10B981)),
                label: Text(_showIndicators ? 'Hide indicators' : 'Show indicators', style: const TextStyle(fontSize: 11, color: Color(0xFF10B981))),
                onPressed: () => setState(() => _showIndicators = !_showIndicators),
              )
            ],
          ),
          const SizedBox(height: 8),

          _buildIndicatorValueRow('EMA (20)', '112.10', 'Bullish Crossover'),
          _buildIndicatorValueRow('SMA (50)', '109.80', 'Golden Cross Support'),
          _buildIndicatorValueRow('RSI (14)', '62.40', 'Neutral High'),
          _buildIndicatorValueRow('MACD Signal', '1.25 / 0.95', 'Bullish Divergence'),
          _buildIndicatorValueRow('Bollinger Bands', '108.20 - 116.50', 'Expanding Volatility'),

          const SizedBox(height: 24),
          // Company Statistics Table
          Text('COMPANY KEY RATIOS', style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(child: _buildRatioCard('P/E Ratio', '6.8x')),
              const SizedBox(width: 8),
              Expanded(child: _buildRatioCard('Div Yield', '15.30%')),
              const SizedBox(width: 8),
              Expanded(child: _buildRatioCard('EPS (PKR)', '16.80')),
            ],
          ),
          const SizedBox(height: 32),

          // BUY / SELL ACTION BUTTONS
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order Submitted: Buy HUBC at limit PKR 114.25')));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF10B981),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('BUY LIMIT', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order Submitted: Sell HUBC at limit PKR 114.25')));
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFEF4444)),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('SELL LIMIT', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFEF4444))),
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildIndicatorValueRow(String indicator, String value, String evaluation) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(indicator, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          Row(
            children: [
              Text(value, style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, fontSize: 12)),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: const Color(0xFF10B981).withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
                child: Text(evaluation, style: const TextStyle(fontSize: 9, color: Color(0xFF10B981), fontWeight: FontWeight.bold)),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildRatioCard(String title, String val) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.brightness == Brightness.dark ? const Color(0xFF070B19) : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF1E293B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(val, style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }
}

// PREMIUM CUSTOM STOCK PAINTER (SIMULATING COMPLEX TECHNICAL GRAPHS)
class PremiumStockChartPainter extends CustomPainter {
  final String chartType;
  final bool showIndicators;
  final bool isDark;

  PremiumStockChartPainter({required this.chartType, required this.showIndicators, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = isDark ? const Color(0xFF1E293B).withOpacity(0.4) : Colors.grey.withOpacity(0.15)
      ..strokeWidth = 1;

    // Draw Gridlines
    for (double i = 0; i < size.width; i += size.width / 6) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), gridPaint);
    }
    for (double j = 0; j < size.height; j += size.height / 5) {
      canvas.drawLine(Offset(0, j), Offset(size.width, j), gridPaint);
    }

    final bullPaint = Paint()
      ..color = const Color(0xFF10B981)
      ..style = PaintingStyle.fill;

    final bearPaint = Paint()
      ..color = const Color(0xFFEF4444)
      ..style = PaintingStyle.fill;

    final indicatorPaint = Paint()
      ..color = Colors.blueAccent.withOpacity(0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final bollingerPaint = Paint()
      ..color = Colors.purpleAccent.withOpacity(0.2)
      ..style = PaintingStyle.fill;

    if (chartType == 'Candle') {
      // Draw 10 beautiful Candlesticks
      final candleWidth = size.width / 14;
      final step = size.width / 11;
      
      // Let's draw indicators like Bollinger bands boundary if active
      if (showIndicators) {
        final path = Path();
        path.moveTo(0, size.height * 0.2);
        path.quadraticBezierTo(size.width * 0.3, size.height * 0.15, size.width * 0.6, size.height * 0.45);
        path.quadraticBezierTo(size.width * 0.8, size.height * 0.6, size.width, size.height * 0.3);
        path.lineTo(size.width, size.height * 0.7);
        path.quadraticBezierTo(size.width * 0.8, size.height * 0.85, size.width * 0.6, size.height * 0.7);
        path.quadraticBezierTo(size.width * 0.3, size.height * 0.45, 0, size.height * 0.6);
        path.close();
        canvas.drawPath(path, bollingerPaint);
      }

      for (int i = 1; i <= 10; i++) {
        final x = step * i;
        final isUp = i % 3 != 0;
        final bodyTop = size.height * (isUp ? 0.3 + (i % 4) * 0.1 : 0.2 + (i % 3) * 0.15);
        final bodyBottom = bodyTop + 24 + (i % 2) * 12;
        final wickTop = bodyTop - 12 - (i % 3) * 4;
        final wickBottom = bodyBottom + 12 + (i % 2) * 6;

        final currentPaint = isUp ? bullPaint : bearPaint;
        final wickPaint = Paint()
          ..color = isUp ? const Color(0xFF10B981) : const Color(0xFFEF4444)
          ..strokeWidth = 1.5;

        // Draw wick
        canvas.drawLine(Offset(x, wickTop), Offset(x, wickBottom), wickPaint);
        // Draw body
        canvas.drawRect(
          Rect.fromLTRB(x - candleWidth / 2, bodyTop, x + candleWidth / 2, bodyBottom),
          currentPaint,
        );
      }
    } else {
      // Draw smooth line chart
      final linePath = Path();
      linePath.moveTo(0, size.height * 0.6);
      linePath.quadraticBezierTo(size.width * 0.2, size.height * 0.45, size.width * 0.4, size.height * 0.5);
      linePath.quadraticBezierTo(size.width * 0.6, size.height * 0.3, size.width * 0.8, size.height * 0.38);
      linePath.lineTo(size.width, size.height * 0.15);

      final linePaint = Paint()
        ..color = const Color(0xFF10B981)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3;

      canvas.drawPath(linePath, linePaint);
    }

    // SMA / EMA Indicator Line overlay
    if (showIndicators) {
      final smaPath = Path();
      smaPath.moveTo(0, size.height * 0.55);
      smaPath.quadraticBezierTo(size.width * 0.25, size.height * 0.48, size.width * 0.5, size.height * 0.42);
      smaPath.quadraticBezierTo(size.width * 0.75, size.height * 0.35, size.width, size.height * 0.28);
      canvas.drawPath(smaPath, indicatorPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
