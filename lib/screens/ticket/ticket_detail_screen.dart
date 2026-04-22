import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../models/ticket_model.dart';
import '../../widgets/status_badge.dart';

class TicketDetailScreen extends StatelessWidget {
  final TicketModel ticket;

  const TicketDetailScreen({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail ${ticket.id}", style: const TextStyle(color: Colors.white)),
        backgroundColor: AppColors.corporateBlue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                StatusBadge(status: ticket.status),
                Text(ticket.category, style: const TextStyle(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 16),
            Text(ticket.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Divider(),
            const SizedBox(height: 8),
            const Text("Deskripsi Masalah:", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(ticket.description),
            const SizedBox(height: 24),

            // Implementasi FR-011 (Tracking)
            const Text("Tracking Status", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildTrackingStep("Tiket Dibuat", "User telah mengirim laporan", true),
            _buildTrackingStep("Diproses Helpdesk", "Sedang dianalisis oleh tim IT", ticket.status != 'Open'),
            _buildTrackingStep("Selesai", "Masalah telah teratasi", ticket.status == 'Resolved'),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackingStep(String title, String subtitle, bool isDone) {
    return Row(
      children: [
        Icon(isDone ? Icons.check_circle : Icons.radio_button_unchecked,
            color: isDone ? AppColors.successGreen : Colors.grey),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isDone ? Colors.black : Colors.grey)),
            Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 16),
          ],
        ),
      ],
    );
  }
}