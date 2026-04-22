import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Notifikasi", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text("2 Notifikasi belum dibaca", style: TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 16),
          _buildNotifyCard(
            icon: Icons.comment_outlined,
            color: Colors.amber,
            title: "New Comment",
            desc: "John Smith commented on your ticket #TKT-1234",
            time: "5 minutes ago",
            isUnread: true,
          ),
          _buildNotifyCard(
            icon: Icons.update,
            color: Colors.blue,
            title: "Ticket Update",
            desc: "Ticket #TKT-1234 status changed to In Progress",
            time: "2 hours ago",
            isUnread: true,
          ),
          _buildNotifyCard(
            icon: Icons.person_add_alt_1_outlined,
            color: Colors.purple,
            title: "Ticket Assigned",
            desc: "Your ticket #TKT-1233 has been assigned to John Smith",
            time: "5 hours ago",
            isUnread: false,
          ),
        ],
      ),
    );
  }

  Widget _buildNotifyCard({required IconData icon, required Color color, required String title, required String desc, required String time, required bool isUnread}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [if(isUnread) BoxShadow(color: color.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    if (isUnread) const CircleAvatar(radius: 4, backgroundColor: Colors.blue),
                  ],
                ),
                const SizedBox(height: 4),
                Text(desc, style: const TextStyle(fontSize: 13, color: Colors.black87)),
                const SizedBox(height: 8),
                Text(time, style: const TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}