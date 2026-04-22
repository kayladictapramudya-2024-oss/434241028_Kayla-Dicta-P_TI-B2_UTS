// lib/models/ticket_model.dart

class TicketModel {
  final String id;
  final String title;
  final String status;
  final String priority;
  final String category;
  final String description;
  final DateTime createdAt;

  TicketModel({
    required this.id,
    required this.title,
    required this.status,
    required this.priority,
    required this.category,
    required this.description,
    required this.createdAt,
  });
}

/// Data dummy untuk keperluan tampilan daftar tiket (FR-005)
/// dan ringkasan statistik pada Dashboard (FR-008).
final List<TicketModel> dummyTickets = [
  TicketModel(
    id: 'TKT-001',
    title: 'Laptop tidak bisa menyala',
    status: 'Open',
    priority: 'High',
    category: 'Hardware',
    description: 'Laptop saya tiba-tiba mati dan tidak bisa dinyalakan meskipun sudah di-charge.',
    createdAt: DateTime.now().subtract(const Duration(hours: 2)),
  ),
  TicketModel(
    id: 'TKT-002',
    title: 'Tidak bisa akses email kantor',
    status: 'In Progress',
    priority: 'Medium',
    category: 'Software',
    description: 'Muncul pesan error "Invalid Credentials" saat mencoba login ke Outlook.',
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
  ),
  TicketModel(
    id: 'TKT-003',
    title: 'Printer macet di lantai 2',
    status: 'Resolved',
    priority: 'Low',
    category: 'Hardware',
    description: 'Kertas tersangkut di dalam tray printer Brother L2700.',
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
  ),
  TicketModel(
    id: 'TKT-004',
    title: 'Request Install Adobe Photoshop',
    status: 'Closed',
    priority: 'Low',
    category: 'Software',
    description: 'Membutuhkan instalasi software untuk kebutuhan desain grafis marketing.',
    createdAt: DateTime.now().subtract(const Duration(days: 5)),
  ),
];