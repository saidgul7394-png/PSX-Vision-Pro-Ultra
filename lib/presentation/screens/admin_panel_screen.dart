import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminPanelScreen extends StatefulWidget {
  const AdminPanelScreen({super.key});

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen> {
  final List<Map<String, dynamic>> _mockUsers = [
    {'uid': 'usr-1', 'name': 'Ghulam Saeed', 'email': 'gsaeed883@gmail.com', 'role': 'Admin', 'status': 'Active'},
    {'uid': 'usr-2', 'name': 'Zeeshan Ahmed', 'email': 'fintech_user@gmail.com', 'role': 'User', 'status': 'Active'},
    {'uid': 'usr-3', 'name': 'Amir Khan', 'email': 'speculator_99@hotmail.com', 'role': 'User', 'status': 'Suspended'},
  ];

  void _sendNotification() {
    showDialog(
      context: context,
      builder: (context) {
        final titleController = TextEditingController();
        final bodyController = TextEditingController();
        return AlertDialog(
          title: Text('Dispatch App Push Notification', style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Notification Title')),
              TextField(controller: bodyController, decoration: const InputDecoration(labelText: 'Body Content')),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Notification Dispatched: "${titleController.text}" via FCM Topic')),
                );
              },
              child: const Text('Send FCM'),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Admin Console', style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Platform Metrics
          Text('PLATFORM METRICS', style: GoogleFonts.spaceGrotesk(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildMetricBlock('Total Accounts', '12,450', Colors.blue)),
              const SizedBox(width: 8),
              Expanded(child: _buildMetricBlock('FCM Subscriptions', '8,900', Colors.purple)),
              const SizedBox(width: 8),
              Expanded(child: _buildMetricBlock('Database Queries', '230K/hr', Colors.orange)),
            ],
          ),
          const SizedBox(height: 24),

          // User accounts ledger
          Text('REGISTRATION REGISTRY', style: GoogleFonts.spaceGrotesk(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: theme.brightness == Brightness.dark ? const Color(0xFF0B132B) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF1E293B)),
            ),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _mockUsers.length,
              separatorBuilder: (context, index) => const Divider(color: Color(0xFF1E293B), height: 1),
              itemBuilder: (context, index) {
                final usr = _mockUsers[index];
                final isActive = usr['status'] == 'Active';
                return ListTile(
                  title: Text(usr['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  subtitle: Text('${usr['email']} • ${usr['role']}', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: isActive ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(usr['status'], style: TextStyle(color: isActive ? Colors.green : Colors.red, fontSize: 9, fontWeight: FontWeight.bold)),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),

          // Action commands
          Text('ADMINISTRATIVE COMMANDS', style: GoogleFonts.spaceGrotesk(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
          const SizedBox(height: 12),
          _buildAdminActionTile(
            icon: Icons.notifications_active_outlined,
            title: 'Push Firebase Cloud Notification',
            desc: 'FCM broadcast to all active mobile tokens.',
            onTap: _sendNotification,
          ),
          _buildAdminActionTile(
            icon: Icons.add_chart_outlined,
            title: 'Create Dividend Schedule Record',
            desc: 'Publish upcoming record date, payout, and closures.',
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Database form active: Ready to add dividend.'))),
          ),
          _buildAdminActionTile(
            icon: Icons.campaign_outlined,
            title: 'Manage Hero Banners',
            desc: 'Change promotional slides on terminal home.',
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Slide Manager active.'))),
          ),
          _buildAdminActionTile(
            icon: Icons.security_outlined,
            title: 'Audit System Log Entries',
            desc: 'Review security actions, API metrics, and database write operations.',
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Database audit logs downloaded.'))),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildMetricBlock(String label, String value, Color col) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.brightness == Brightness.dark ? const Color(0xFF0B132B) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF1E293B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 9, color: Colors.grey)),
          const SizedBox(height: 6),
          Text(value, style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold, fontSize: 16, color: col)),
        ],
      ),
    );
  }

  Widget _buildAdminActionTile({required IconData icon, required String title, required String desc, required VoidCallback onTap}) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.brightness == Brightness.dark ? const Color(0xFF070B19) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1E293B)),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF10B981)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        subtitle: Text(desc, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        onTap: onTap,
        trailing: const Icon(Icons.chevron_right, size: 16),
      ),
    );
  }
}
