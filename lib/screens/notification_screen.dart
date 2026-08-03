import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifikasi'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildNotificationItem(
            icon: Icons.shopping_bag,
            title: 'Pesanan Diproses',
            subtitle: 'Pesanan #ORD-2024-001 sedang diproses',
            time: '2 menit lalu',
            isRead: false,
          ),
          _buildNotificationItem(
            icon: Icons.discount,
            title: 'Diskon Spesial',
            subtitle: 'Dapatkan diskon 20% untuk produk fashion',
            time: '1 jam lalu',
            isRead: false,
          ),
          _buildNotificationItem(
            icon: Icons.check_circle,
            title: 'Pesanan Selesai',
            subtitle: 'Pesanan #ORD-2024-001 telah selesai',
            time: '3 jam lalu',
            isRead: true,
          ),
          _buildNotificationItem(
            icon: Icons.star,
            title: 'Produk Favorit',
            subtitle: 'Kemeja Flanel Pria kembali tersedia',
            time: '5 jam lalu',
            isRead: true,
          ),
          _buildNotificationItem(
            icon: Icons.local_offer,
            title: 'Promo Terbatas',
            subtitle: 'Flash sale: Diskon hingga 50%',
            time: '1 hari lalu',
            isRead: true,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required String time,
    required bool isRead,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isRead ? Colors.white : Colors.orange.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isRead ? Colors.grey.shade200 : Colors.orange.shade200,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.orange.shade100,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.orange, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    if (!isRead)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey[400],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}