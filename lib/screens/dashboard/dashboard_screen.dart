import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../models/ticket_model.dart';
import '../../widgets/ticket_card.dart';
import '../../widgets/bottom_nav_bar.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("My Tickets", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Track and manage your support tickets", style: TextStyle(color: Colors.grey, fontSize: 14)),
            const SizedBox(height: 24),

            // STATISTIC SECTION (Sesuai Desain Hi-Fi)
            Row(
              children: [
                _buildStatCard("Total Tick.", "12", Icons.confirmation_number_outlined, AppColors.corporateBlue),
                const SizedBox(width: 12),
                _buildStatCard("Active", "3", Icons.access_time, AppColors.warningAmber),
                const SizedBox(width: 12),
                _buildStatCard("Resolved", "9", Icons.check_circle_outline, AppColors.successGreen),
              ],
            ),

            const SizedBox(height: 32),

            // RECENT TICKETS HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Recent Tickets", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ElevatedButton.icon(
                  onPressed: () => context.push('/create-ticket'),
                  icon: const Icon(Icons.add, size: 18, color: Colors.white),
                  label: const Text("Create", style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A237E), // Biru gelap sesuai desain
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // LIST TICKET TERBARU
            Column(
              children: dummyTickets.take(3).map((ticket) => TicketCard(
                ticket: ticket,
                onTap: () => context.push('/ticket-detail', extra: ticket),
              )).toList(),
            ),
            const SizedBox(height: 80), // Space agar tidak tertutup BottomNav
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          if (index == 1) context.go('/ticket-list');
          if (index == 2) context.go('/notifications');
          if (index == 3) context.go('/profile');
        },
      ),
    );
  }

  Widget _buildStatCard(String label, String count, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(height: 12),
            Text(count, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}