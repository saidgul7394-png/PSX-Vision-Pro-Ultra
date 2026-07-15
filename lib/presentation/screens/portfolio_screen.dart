import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  // Mock transaction list for calculation
  final List<Map<String, dynamic>> _transactions = [
    {'symbol': 'HUBC', 'type': 'BUY', 'shares': 500, 'price': 105.0, 'date': '2026-02-15'},
    {'symbol': 'SYS', 'type': 'BUY', 'shares': 100, 'price': 420.0, 'date': '2026-04-10'},
    {'symbol': 'ENGRO', 'type': 'BUY', 'shares': 200, 'price': 330.0, 'date': '2026-05-18'},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Calculate values
    double totalCost = 0;
    double currentValue = 0;
    
    // Live valuations (mapped to mock cached stock prices)
    final Map<String, double> currentPrices = {
      'HUBC': 114.25,
      'SYS': 462.80,
      'ENGRO': 342.10,
    };

    for (var tx in _transactions) {
      double cost = tx['shares'] * tx['price'];
      totalCost += cost;
      
      double currentPrice = currentPrices[tx['symbol']] ?? tx['price'];
      currentValue += tx['shares'] * currentPrice;
    }

    double profitOrLoss = currentValue - totalCost;
    double returnPercentage = (profitOrLoss / totalCost) * 100;
    double dividendIncome = 8500.00; // Tracked PKR payouts

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      children: [
        // Summary Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFF10B981).withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'PORTFOLIO VALUE (PKR)',
                style: GoogleFonts.spaceGrotesk(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5, color: Colors.grey),
              ),
              const SizedBox(height: 6),
              Text(
                'PKR ${currentValue.toStringAsFixed(2)}',
                style: GoogleFonts.spaceGrotesk(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('TOTAL LOSS/PROFIT', style: TextStyle(fontSize: 10, color: Colors.grey)),
                      const SizedBox(height: 4),
                      Text(
                        '+PKR ${profitOrLoss.toStringAsFixed(2)}',
                        style: GoogleFonts.spaceGrotesk(color: const Color(0xFF10B981), fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text('CAGR RETURN %', style: TextStyle(fontSize: 10, color: Colors.grey)),
                      const SizedBox(height: 4),
                      Text(
                        '${returnPercentage.toStringAsFixed(2)}%',
                        style: GoogleFonts.spaceGrotesk(color: const Color(0xFF10B981), fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ],
                  )
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Divider(color: Color(0xFF334155)),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('DIVIDEND INCOME EARNED', style: TextStyle(fontSize: 11, color: Colors.grey)),
                  Text(
                    'PKR ${dividendIncome.toStringAsFixed(2)}',
                    style: GoogleFonts.spaceGrotesk(color: const Color(0xFF10B981), fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ],
              )
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Portfolio Allocation Map
        Text(
          'PORTFOLIO ALLOCATION',
          style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 1.0),
        ),
        const SizedBox(height: 12),
        Container(
          height: 80,
          decoration: BoxDecoration(
            color: theme.brightness == Brightness.dark ? const Color(0xFF0B132B) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF1E293B)),
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                flex: 40, // HUBC is roughly 40% of funds
                child: Container(
                  height: 40,
                  decoration: const BoxDecoration(
                    color: Color(0xFF10B981),
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(8), bottomLeft: Radius.circular(8)),
                  ),
                  child: const Center(child: Text('HUBC 41%', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.black))),
                ),
              ),
              Expanded(
                flex: 30, // SYS is 30%
                child: Container(
                  height: 40,
                  color: Colors.blueAccent,
                  child: const Center(child: Text('SYS 33%', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white))),
                ),
              ),
              Expanded(
                flex: 26, // ENGRO is 26%
                child: Container(
                  height: 40,
                  decoration: const BoxDecoration(
                    color: Colors.deepPurpleAccent,
                    borderRadius: BorderRadius.only(topRight: Radius.circular(8), bottomRight: Radius.circular(8)),
                  ),
                  child: const Center(child: Text('ENGRO 26%', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white))),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Holdings List Title
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('ACTIVE HOLDINGS', style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, fontSize: 13)),
            IconButton(
              icon: const Icon(Icons.add_circle_outline, size: 20, color: Color(0xFF10B981)),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Form opened to add a transaction record')));
              },
            ),
          ],
        ),
        const SizedBox(height: 10),

        _buildHoldingCard(
          context,
          symbol: 'HUBC',
          name: 'The Hub Power Company Limited',
          shares: '500 Shares',
          avgBuy: 'PKR 105.00',
          currentVal: 'PKR 57,125.00',
          gain: '+PKR 4,625.00 (+8.81%)',
          isBull: true,
        ),
        _buildHoldingCard(
          context,
          symbol: 'SYS',
          name: 'Systems Limited',
          shares: '100 Shares',
          avgBuy: 'PKR 420.00',
          currentVal: 'PKR 46,280.00',
          gain: '+PKR 4,280.00 (+10.19%)',
          isBull: true,
        ),
        _buildHoldingCard(
          context,
          symbol: 'ENGRO',
          name: 'Engro Corporation Limited',
          shares: '200 Shares',
          avgBuy: 'PKR 330.00',
          currentVal: 'PKR 68,420.00',
          gain: '+PKR 2,420.00 (+3.67%)',
          isBull: true,
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  Widget _buildHoldingCard(
    BuildContext context, {
    required String symbol,
    required String name,
    required String shares,
    required String avgBuy,
    required String currentVal,
    required String gain,
    required bool isBull,
  }) {
    final theme = Theme.of(context);
    final gainCol = isBull ? const Color(0xFF10B981) : const Color(0xFFEF4444);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.brightness == Brightness.dark ? const Color(0xFF0B132B) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1E293B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(symbol, style: GoogleFonts.spaceGrotesk(fontSize: 16, fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
              Text(currentVal, style: GoogleFonts.spaceGrotesk(fontSize: 15, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(fontSize: 11, color: Colors.grey)),
              Text(shares, style: const TextStyle(fontSize: 11, color: Colors.grey)),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(color: Color(0xFF1E293B), height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Avg Buy Price: $avgBuy', style: const TextStyle(fontSize: 11, color: Colors.grey)),
              Text(gain, style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: gainCol, fontSize: 11)),
            ],
          )
        ],
      ),
    );
  }
}
