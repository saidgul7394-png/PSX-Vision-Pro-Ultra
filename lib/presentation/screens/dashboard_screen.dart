import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'stock_detail_screen.dart';
import 'dividend_center_screen.dart';
import 'portfolio_screen.dart';
import 'ai_assistant_screen.dart';
import 'admin_panel_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const MarketTerminalView(),
    const WatchlistPlaceholderView(),
    const PortfolioScreen(),
    const DividendCenterScreen(),
    const AIAssistantScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.analytics, color: Color(0xFF10B981)),
            const SizedBox(width: 8),
            Text(
              'PSX VISION PRO',
              style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.admin_panel_settings, color: Colors.amber),
            tooltip: 'Admin Console',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const AdminPanelScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_active_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notifications: No alerts currently triggered.')),
              );
            },
          ),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: theme.brightness == Brightness.dark 
            ? const Color(0xFF070B19) 
            : Colors.white,
        selectedItemColor: const Color(0xFF10B981),
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 11),
        unselectedLabelStyle: GoogleFonts.inter(fontSize: 10),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Terminal'),
          BottomNavigationBarItem(icon: Icon(Icons.star_border), label: 'Watchlist'),
          BottomNavigationBarItem(icon: Icon(Icons.pie_chart_outline), label: 'Portfolio'),
          BottomNavigationBarItem(icon: Icon(Icons.monetization_on_outlined), label: 'Dividends'),
          BottomNavigationBarItem(icon: Icon(Icons.psychology_outlined), label: 'Vision AI'),
        ],
      ),
    );
  }
}

// 1. THE MAIN MARKET TERMINAL MODULE
class MarketTerminalView extends StatelessWidget {
  const MarketTerminalView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      children: [
        // Live Market Status Ribbon
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFF10B981),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'MARKET STATUS: OPEN',
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                    color: const Color(0xFF10B981),
                  ),
                ),
              ],
            ),
            Text(
              'LIVE UPDATES INJECTED',
              style: GoogleFonts.inter(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Index Overview Row
        Row(
          children: [
            Expanded(
              child: _buildIndexCard(
                context,
                title: "KSE-100",
                value: "78,453.20",
                change: "+412.55",
                percent: "+0.53%",
                isBullish: true,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildIndexCard(
                context,
                title: "KSE-30",
                value: "24,810.45",
                change: "-110.12",
                percent: "-0.44%",
                isBullish: false,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Breaking News Segment
        Text(
          'BREAKING PSX NEWS',
          style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 1.0),
        ),
        const SizedBox(height: 10),
        _buildNewsCard(
          context,
          title: "KSE-100 Surpasses 78,000 Milestone with Surge in IT Stocks",
          source: "Dawn Business • 2 hours ago",
          isBullish: true,
        ),
        const SizedBox(height: 20),

        // Sector Highlights / Heatmap Placeholder
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'TOP STOCKS ACTIVE',
              style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            Text(
              'View All',
              style: TextStyle(fontSize: 12, color: theme.colorScheme.secondary),
            ),
          ],
        ),
        const SizedBox(height: 10),

        _buildStockItem(context, symbol: "HUBC", name: "Hub Power Co.", price: "114.25", change: "+3.11%", isBull: true),
        _buildStockItem(context, symbol: "SYS", name: "Systems Ltd.", price: "462.80", change: "+4.13%", isBull: true),
        _buildStockItem(context, symbol: "LUCK", name: "Lucky Cement", price: "845.50", change: "-1.43%", isBull: false),
        _buildStockItem(context, symbol: "ENGRO", name: "Engro Corp.", price: "342.10", change: "+1.72%", isBull: true),
        _buildStockItem(context, symbol: "MCB", name: "MCB Bank Ltd.", price: "218.75", change: "-0.97%", isBull: false),
      ],
    );
  }

  Widget _buildIndexCard(
    BuildContext context, {
    required String title,
    required String value,
    required String change,
    required String percent,
    required bool isBullish,
  }) {
    final theme = Theme.of(context);
    final indicatorColor = isBullish ? const Color(0xFF10B981) : const Color(0xFFEF4444);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.brightness == Brightness.dark ? const Color(0xFF0B132B) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1E293B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 8),
          Text(value, style: GoogleFonts.spaceGrotesk(fontSize: 20, fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(isBullish ? Icons.arrow_upward : Icons.arrow_downward, color: indicatorColor, size: 14),
              const SizedBox(width: 4),
              Text('$change ($percent)', style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: indicatorColor, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNewsCard(BuildContext context, {required String title, required String source, required bool isBullish}) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.brightness == Brightness.dark ? const Color(0xFF070B19) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1E293B)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.flash_on, color: isBullish ? Colors.green : Colors.grey, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, height: 1.3)),
                const SizedBox(height: 6),
                Text(source, style: const TextStyle(fontSize: 10, color: Colors.grey)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStockItem(
    BuildContext context, {
    required String symbol,
    required String name,
    required String price,
    required String change,
    required bool isBull,
  }) {
    final theme = Theme.of(context);
    final textCol = isBull ? const Color(0xFF10B981) : const Color(0xFFEF4444);

    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => StockDetailScreen(symbol: symbol, name: name)),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: theme.brightness == Brightness.dark ? const Color(0xFF0B132B) : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      symbol.substring(0, symbol.length < 3 ? symbol.length : 3),
                      style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, color: const Color(0xFF10B981)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(symbol, style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, fontSize: 15)),
                    Text(name, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                  ],
                )
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('PKR $price', style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 2),
                Text(change, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 11, color: textCol)),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// 2. WATCHLIST MODULE INTERFACE
class WatchlistPlaceholderView extends StatelessWidget {
  const WatchlistPlaceholderView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.star_outline, size: 64, color: Color(0xFF10B981)),
            const SizedBox(height: 16),
            Text('Custom Watchlist alerts', style: GoogleFonts.spaceGrotesk(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              'Add your favorite stocks to trigger custom price limits. High-speed WebSocket feeds monitor fluctuations and dispatch alerts automatically.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
