import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DividendCenterScreen extends StatefulWidget {
  const DividendCenterScreen({super.key});

  @override
  State<DividendCenterScreen> createState() => _DividendCenterScreenState();
}

class _DividendCenterScreenState extends State<DividendCenterScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Column(
        children: [
          // Sub Heading Tab Header
          Container(
            color: theme.brightness == Brightness.dark ? const Color(0xFF070B19) : Colors.white,
            child: TabBar(
              controller: _tabController,
              indicatorColor: const Color(0xFF10B981),
              labelColor: const Color(0xFF10B981),
              unselectedLabelColor: Colors.grey,
              labelStyle: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, fontSize: 12),
              tabs: const [
                Tab(text: 'CALENDAR'),
                Tab(text: 'HIGH YIELD'),
                Tab(text: 'EVENTS & AGMs'),
              ],
            ),
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildPayoutCalendarTab(),
                _buildHighestYieldTab(),
                _buildEventsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPayoutCalendarTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildDividendCard(
          symbol: "HUBC",
          type: "Interim Dividend",
          payout: "PKR 12.00 per Share",
          yieldVal: "15.30% Yield",
          bookClosure: "Closure: Aug 02 - Aug 08, 2026",
          recordDate: "Record Date: Aug 01, 2026",
          payDate: "Payment: Aug 25, 2026",
        ),
        _buildDividendCard(
          symbol: "ENGRO",
          type: "Interim Dividend",
          payout: "PKR 15.00 per Share",
          yieldVal: "11.70% Yield",
          bookClosure: "Closure: Jul 29 - Aug 04, 2026",
          recordDate: "Record Date: Jul 28, 2026",
          payDate: "Payment: Aug 20, 2026",
        ),
        _buildDividendCard(
          symbol: "MCB",
          type: "Interim Dividend",
          payout: "PKR 9.00 per Share",
          yieldVal: "14.80% Yield",
          bookClosure: "Closure: Aug 11 - Aug 17, 2026",
          recordDate: "Record Date: Aug 10, 2026",
          payDate: "Payment: Sep 02, 2026",
        ),
      ],
    );
  }

  Widget _buildHighestYieldTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildYieldItem(rank: "1", symbol: "HUBC", sector: "Power Generation", yieldStr: "15.30%"),
        _buildYieldItem(rank: "2", symbol: "MCB", sector: "Commercial Banks", yieldStr: "14.80%"),
        _buildYieldItem(rank: "3", symbol: "FFC", sector: "Fertilizer", yieldStr: "13.60%"),
        _buildYieldItem(rank: "4", symbol: "ENGRO", sector: "Fertilizer & Conglomerates", yieldStr: "11.70%"),
        _buildYieldItem(rank: "5", symbol: "OGDC", sector: "Oil & Gas Exploration", yieldStr: "9.30%"),
      ],
    );
  }

  Widget _buildEventsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildCorporateEventItem(
          symbol: "HUBC",
          type: "BOARD MEETING",
          title: "HUBC Q4 Financial Approvals",
          desc: "Approval of audited annual reports and dividend recommendations.",
          dateStr: "Jul 25, 2026 @ 11:30 AM",
        ),
        _buildCorporateEventItem(
          symbol: "ENGRO",
          type: "AGM",
          title: "Annual General Meeting",
          desc: "Shareholders will vote to elect directors and ratify cash payouts.",
          dateStr: "Aug 04, 2026 @ 10:00 AM",
        ),
        _buildCorporateEventItem(
          symbol: "SYS",
          type: "BONUS SHARE",
          title: "Systems 20% Bonus Issuance",
          desc: "Allocation of 1 bonus share for every 5 shares currently held.",
          dateStr: "Record Date: Aug 15, 2026",
        ),
      ],
    );
  }

  Widget _buildDividendCard({
    required String symbol,
    required String type,
    required String payout,
    required String yieldVal,
    required String bookClosure,
    required String recordDate,
    required String payDate,
  }) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
              Text(symbol, style: GoogleFonts.spaceGrotesk(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF10B981))),
              Text(yieldVal, style: GoogleFonts.spaceGrotesk(fontSize: 14, fontWeight: FontWeight.bold, color: const Color(0xFF10B981))),
            ],
          ),
          const SizedBox(height: 4),
          Text(type, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 12),
          Text(payout, style: GoogleFonts.spaceGrotesk(fontSize: 15, fontWeight: FontWeight.w600, color: theme.colorScheme.primary)),
          const SizedBox(height: 12),
          const Divider(color: Color(0xFF1E293B), height: 1),
          const SizedBox(height: 12),
          Text(bookClosure, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(recordDate, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(payDate, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildYieldItem({required String rank, required String symbol, required String sector, required String yieldStr}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle),
                child: Center(child: Text(rank, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 12))),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(symbol, style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, fontSize: 15)),
                  Text(sector, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                ],
              )
            ],
          ),
          Text(yieldStr, style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, color: const Color(0xFF10B981), fontSize: 15)),
        ],
      ),
    );
  }

  Widget _buildCorporateEventItem({
    required String symbol,
    required String type,
    required String title,
    required String desc,
    required String dateStr,
  }) {
    final theme = Theme.of(context);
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
              Text(symbol, style: GoogleFonts.spaceGrotesk(fontSize: 15, fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFF10B981).withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                child: Text(type, style: const TextStyle(fontSize: 9, color: Color(0xFF10B981), fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 4),
          Text(desc, style: const TextStyle(fontSize: 11, color: Colors.grey, height: 1.3)),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 12, color: Colors.grey),
              const SizedBox(width: 6),
              Text(dateStr, style: const TextStyle(fontSize: 11, color: Colors.grey)),
            ],
          )
        ],
      ),
    );
  }
}
