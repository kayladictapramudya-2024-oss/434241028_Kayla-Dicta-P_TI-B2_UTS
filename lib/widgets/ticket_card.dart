import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../core/constants/app_colors.dart';
import '../models/ticket_model.dart';
import '../widgets/status_badge.dart';
import 'package:go_router/go_router.dart';

class TicketCard extends StatelessWidget {
  final TicketModel ticket;
  final VoidCallback onTap;

  const TicketCard({super.key, required this.ticket, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        onTap: () => context.push('/ticket-detail', extra: ticket),
        title: Text(ticket.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("${ticket.id} • ${DateFormat('dd MMM').format(ticket.createdAt)}"),
        trailing: StatusBadge(status: ticket.status),
      ),
    );
  }
}