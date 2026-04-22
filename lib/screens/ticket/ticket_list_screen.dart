import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../models/ticket_model.dart';
import '../../widgets/ticket_card.dart';
import 'package:go_router/go_router.dart';

class TicketListScreen extends StatelessWidget {
  const TicketListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Daftar Tiket", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.corporateBlue,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: dummyTickets.length,
        itemBuilder: (context, index) {
          final ticket = dummyTickets[index];
          return TicketCard(
            ticket: ticket,
            onTap: () {
              // Navigasi ke detail tiket nanti
            },
          );
        },
      ),
      // Tombol Create Tiket (FR-005)
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.corporateBlue,
        onPressed: () => context.push('/create-ticket'),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}