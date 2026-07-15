import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AIAssistantScreen extends StatefulWidget {
  const AIAssistantScreen({super.key});

  @override
  State<AIAssistantScreen> createState() => _AIAssistantScreenState();
}

class _AIAssistantScreenState extends State<AIAssistantScreen> {
  final _messageController = TextEditingController();
  final List<Map<String, dynamic>> _chatHistory = [
    {
      'sender': 'ai',
      'text': 'Welcome to PSX Vision Pro AI Assistant. I can compile technical analysis, evaluate stock risk parameters, evaluate market sentiments, and act as an educational guide.\n\n*Reminder: AI recommendations are for educational simulation only and do not represent financial guarantees.*',
      'time': 'Just now'
    }
  ];

  bool _isGenerating = false;

  void _sendSuggestion(String suggestion) {
    _messageController.text = suggestion;
    _handleSendMessage();
  }

  void _handleSendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _chatHistory.add({'sender': 'user', 'text': text, 'time': 'Just now'});
      _messageController.clear();
      _isGenerating = true;
    });

    // Simulate AI generation with our Gemini system parameters
    await Future.delayed(const Duration(milliseconds: 1500));

    String aiReply = "";
    if (text.toLowerCase().contains('sys') || text.toLowerCase().contains('systems')) {
      aiReply = """
### Systems Limited (SYS) Analysis

**Market Sentiment**: **Bullish** (Score 8/10)
Strong software service export invoices and continuous contracts in EMEA fuel the rally.

**Technical Indicators**:
- **EMA (20)**: PKR 442.10 (Stock is trading well above, representing strong momentum).
- **RSI (14)**: 71.50 (Overbought zone, expect short-term healthy consolidation).
- **MACD**: High bullish histogram divergence.

**Risk Score**: **4 / 10** (Moderate Risk)
Relatively safe defensive tech growth asset, but highly susceptible to global IT budget constraints.

**Support & Resistance**:
- Support: PKR 425.00
- Resistance: PKR 480.00

*Disclaimer: This is an AI simulation of financial data for educational purposes only. Do not treat this as certified investment advice.*
""";
    } else if (text.toLowerCase().contains('risk') || text.toLowerCase().contains('kse')) {
      aiReply = """
### KSE-100 General Index Volatility Audit

**Market Sentiment**: **Neutral-Bullish**
The index is holding steady support near 78,000 index coordinates. 

**Risk Score**: **6 / 10** (Elevated Volatility)
High policy interest rates (19%) and macroeconomic fiscal adjustments pose systematic risks, but dividend-yielding energy assets offer defensive hedges.

**Strategic Summary**:
Investors are advised to allocate capital to high dividend yields (e.g. HUBC, MCB, FFC) which have robust cash covers rather than taking speculative leverage.

*Disclaimer: This is an AI simulation of financial data for educational purposes only. Do not treat this as certified investment advice.*
""";
    } else {
      aiReply = """
### PSX Vision AI Educational Response

Thank you for your inquiry about "$text".

Our PSX Technical Analytics Engine monitors several coordinates:
- **Bollinger Bands**: Visualizes high/low price volatility ranges.
- **RSI (Relative Strength)**: Indicates overbought (>70) or oversold (<30) conditions.
- **MACD (Moving Average Convergence)**: Identifies trend momentum switches.

Would you like me to compile a specific technical summary for **HUBC**, **SYS**, or **LUCK**?

*Disclaimer: This is an AI simulation of financial data for educational purposes only. Do not treat this as certified investment advice.*
""";
    }

    if (mounted) {
      setState(() {
        _chatHistory.add({'sender': 'ai', 'text': aiReply, 'time': 'Just now'});
        _isGenerating = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Column(
        children: [
          // Risk Disclaimer Panel
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.amber.withOpacity(0.1),
            child: Row(
              children: [
                const Icon(Icons.warning_amber_rounded, color: Colors.amber, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'AI analysis is for informational simulation only. No financial guarantees are made.',
                    style: GoogleFonts.inter(fontSize: 10, color: Colors.amber, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),

          // Message Board
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _chatHistory.length,
              itemBuilder: (context, index) {
                final message = _chatHistory[index];
                final isAi = message['sender'] == 'ai';
                return _buildChatBubble(message['text'], isAi);
              },
            ),
          ),

          // Suggestion Chips
          if (_chatHistory.length == 1 && !_isGenerating)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildSuggestionChip('Generate SYS Technical Analysis'),
                    const SizedBox(width: 8),
                    _buildSuggestionChip('Assess KSE-100 Risk Score'),
                    const SizedBox(width: 8),
                    _buildSuggestionChip('Explain Bollinger Bands'),
                  ],
                ),
              ),
            ),

          if (_isGenerating)
            const Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF10B981))),
                  SizedBox(width: 12),
                  Text('Vision Pro compiling analysis...', style: TextStyle(fontSize: 11, color: Colors.grey)),
                ],
              ),
            ),

          // Bottom Bar Input
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.brightness == Brightness.dark ? const Color(0xFF070B19) : Colors.white,
              border: const Border(top: BorderSide(color: Color(0xFF1E293B))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Ask about stocks, indicators, risk ratios...',
                      hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                      filled: true,
                      fillColor: theme.brightness == Brightness.dark ? const Color(0xFF131C35) : const Color(0xFFF1F5F9),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFF10B981)),
                  onPressed: _handleSendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionChip(String label) {
    return GestureDetector(
      onTap: () => _sendSuggestion(label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF10B981).withOpacity(0.08),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF10B981).withOpacity(0.3)),
        ),
        child: Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF10B981), fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildChatBubble(String text, bool isAi) {
    final theme = Theme.of(context);
    final cardColor = isAi 
        ? (theme.brightness == Brightness.dark ? const Color(0xFF0B132B) : const Color(0xFFF1F5F9))
        : const Color(0xFF10B981);

    return Align(
      alignment: isAi ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.8),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isAi ? 0 : 16),
            bottomRight: Radius.circular(isAi ? 16 : 0),
          ),
          border: isAi ? Border.all(color: const Color(0xFF1E293B)) : null,
        ),
        child: Text(
          text,
          style: GoogleFonts.inter(
            fontSize: 13,
            color: isAi 
                ? (theme.brightness == Brightness.dark ? const Color(0xFFE2E8F0) : Colors.black87)
                : Colors.black,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}
