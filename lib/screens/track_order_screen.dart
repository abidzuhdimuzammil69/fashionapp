import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'cancel_order_screen.dart';

class TrackOrderScreen extends StatefulWidget {
  final Map<String, dynamic>? orderData;

  const TrackOrderScreen({super.key, this.orderData});

  @override
  State<TrackOrderScreen> createState() => _TrackOrderScreenState();
}

class _TrackOrderScreenState extends State<TrackOrderScreen> {
  List<Map<String, dynamic>> _orders = [];
  Map<String, dynamic>? _selectedProduct;
  Map<String, dynamic>? _selectedOrder;

  String _formatPrice(dynamic price) {
    final double value = price is double ? price : (price as num).toDouble();
    return value.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.'
    );
  }

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  void _loadOrders() {
    if (widget.orderData != null) {
      _orders = [widget.orderData!];
    } else {
      _orders = [
        {
          'orderId': 'ORD-2024-001',
          'date': '15 Jan 2024',
          'status': 'Dikirim',
          'total': 214000.0,
          'phone': '081234567890',
          'paymentMethod': 'COD',
          'address': 'Jl. Contoh No. 123, Jakarta',
          'products': [
            {
              'id': '1',
              'name': 'Kemeja Flanel Pria',
              'image': 'https://picsum.photos/seed/1/60/60',
              'price': 199000.0,
              'size': 'M',
              'quantity': 1,
              'status': 'Dikirim',
              'tracking': {
                'created': '15 Jan 2024, 10:30',
                'paid': '15 Jan 2024, 11:00',
                'processed': '15 Jan 2024, 13:00',
                'shipped': '16 Jan 2024, 08:00',
                'delivered': null,
              }
            }
          ]
        },
        {
          'orderId': 'ORD-2024-002',
          'date': '14 Jan 2024',
          'status': 'Selesai',
          'total': 499000.0,
          'phone': '087654321098',
          'paymentMethod': 'Transfer',
          'address': 'Jl. Melati No. 45, Bandung',
          'products': [
            {
              'id': '4',
              'name': 'Sepatu Sneakers',
              'image': 'https://picsum.photos/seed/4/60/60',
              'price': 499000.0,
              'size': '42',
              'quantity': 1,
              'status': 'Selesai',
              'tracking': {
                'created': '14 Jan 2024, 09:00',
                'paid': '14 Jan 2024, 09:30',
                'processed': '14 Jan 2024, 11:00',
                'shipped': '14 Jan 2024, 15:00',
                'delivered': '16 Jan 2024, 10:00',
              }
            }
          ]
        },
        {
          'orderId': 'ORD-2024-003',
          'date': '16 Jan 2024',
          'status': 'Diproses',
          'total': 399000.0,
          'phone': '081298765432',
          'paymentMethod': 'Transfer',
          'address': 'Jl. Mawar No. 7, Surabaya',
          'products': [
            {
              'id': '3',
              'name': 'Jaket Denim Pria',
              'image': 'https://picsum.photos/seed/3/60/60',
              'price': 399000.0,
              'size': 'L',
              'quantity': 1,
              'status': 'Diproses',
              'tracking': {
                'created': '16 Jan 2024, 09:00',
                'paid': '16 Jan 2024, 09:30',
                'processed': '16 Jan 2024, 11:00',
                'shipped': null,
                'delivered': null,
              }
            }
          ]
        },
      ];
    }
  }

  void _selectProduct(Map<String, dynamic> order, Map<String, dynamic> product) {
    setState(() {
      _selectedOrder = order;
      _selectedProduct = product;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lacak Pesanan'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (_selectedProduct != null) {
              setState(() {
                _selectedProduct = null;
                _selectedOrder = null;
              });
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const DashboardScreen()),
              );
            }
          },
        ),
        actions: [
          if (_selectedProduct != null)
            TextButton(
              onPressed: () {
                setState(() {
                  _selectedProduct = null;
                  _selectedOrder = null;
                });
              },
              child: const Text(
                'Kembali',
                style: TextStyle(color: Colors.white),
              ),
            ),
        ],
      ),
      body: _selectedProduct == null
          ? _buildOrderList()
          : _buildTrackingDetail(),
    );
  }

  Widget _buildOrderList() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Pilih Produk untuk Dilacak',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Klik produk untuk melihat status pengiriman',
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 16),
        
        ..._orders.map((order) => Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Order
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Order #${order['orderId']}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          order['date'],
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: order['status'] == 'Selesai' ? Colors.green : 
                               order['status'] == 'Dikirim' ? Colors.orange : 
                               order['status'] == 'Diproses' ? Colors.blue :
                               Colors.grey,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        order['status'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Daftar Produk dalam Order
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    ...(order['products'] as List).map((product) => 
                      GestureDetector(
                        onTap: () => _selectProduct(order, product),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.grey.shade200,
                            ),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  product['image'],
                                  width: 60,
                                  height: 60,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product['name'],
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'Ukuran: ${product['size']} | Jumlah: ${product['quantity']}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      children: [
                                        Text(
                                          'Rp ${_formatPrice(product['price'])}',
                                          style: const TextStyle(
                                            color: Colors.orange,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: product['status'] == 'Selesai' ? Colors.green.shade100 : 
                                                   product['status'] == 'Dikirim' ? Colors.orange.shade100 : 
                                                   product['status'] == 'Diproses' ? Colors.blue.shade100 :
                                                   Colors.grey.shade100,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            product['status'],
                                            style: TextStyle(
                                              fontSize: 10,
                                              color: product['status'] == 'Selesai' ? Colors.green : 
                                                     product['status'] == 'Dikirim' ? Colors.orange : 
                                                     product['status'] == 'Diproses' ? Colors.blue :
                                                     Colors.grey,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.arrow_forward_ios,
                                size: 16,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Total Order
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total Pesanan',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Rp ${_formatPrice(order['total'])}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildTrackingDetail() {
    final product = _selectedProduct!;
    final order = _selectedOrder!;
    final tracking = product['tracking'] as Map<String, dynamic>;
    
    final bool canCancel = product['status'] == 'Diproses' || 
                           product['status'] == 'Menunggu Konfirmasi' ||
                           product['status'] == 'Pending';
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Info Produk
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    product['image'],
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Order #${order['orderId']}',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            'Ukuran: ${product['size']}',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Jumlah: ${product['quantity']}',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Tracking Status
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.local_shipping,
                  color: Colors.orange,
                  size: 50,
                ),
                const SizedBox(height: 8),
                Text(
                  'Status Pengiriman',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: product['status'] == 'Selesai' ? Colors.green.shade100 : 
                           product['status'] == 'Dikirim' ? Colors.orange.shade100 : 
                           product['status'] == 'Diproses' ? Colors.blue.shade100 :
                           Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    product['status'],
                    style: TextStyle(
                      color: product['status'] == 'Selesai' ? Colors.green : 
                             product['status'] == 'Dikirim' ? Colors.orange : 
                             product['status'] == 'Diproses' ? Colors.blue :
                             Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                
                // Timeline
                _buildTrackingTimeline(
                  label: 'Pesanan Dibuat',
                  time: tracking['created'],
                  isComplete: true,
                ),
                _buildTrackingTimeline(
                  label: 'Pembayaran Dikonfirmasi',
                  time: tracking['paid'],
                  isComplete: tracking['paid'] != null,
                ),
                _buildTrackingTimeline(
                  label: 'Pesanan Diproses',
                  time: tracking['processed'],
                  isComplete: tracking['processed'] != null,
                ),
                _buildTrackingTimeline(
                  label: 'Pesanan Dikirim',
                  time: tracking['shipped'],
                  isComplete: tracking['shipped'] != null,
                ),
                _buildTrackingTimeline(
                  label: 'Pesanan Selesai',
                  time: tracking['delivered'],
                  isComplete: tracking['delivered'] != null,
                  isLast: true,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Detail Pesanan
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Detail Pesanan',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                _buildDetailRow('Order ID', '#${order['orderId']}'),
                _buildDetailRow('Tanggal', order['date']),
                _buildDetailRow('Metode Pembayaran', order['paymentMethod']),
                _buildDetailRow('Nomor HP', order['phone'] ?? 'Tidak tersedia'), // Tambahan
                _buildDetailRow('Alamat', order['address']),
                const Divider(height: 20),
                _buildDetailRow('Total', 'Rp ${_formatPrice(order['total'])}', isTotal: true),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Tombol
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _selectedProduct = null;
                      _selectedOrder = null;
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.orange,
                    side: const BorderSide(color: Colors.orange),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Kembali',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Status pesanan diperbarui'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Refresh Status',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          if (canCancel) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  final orderData = {
                    'id': product['id'],
                    'name': product['name'],
                    'image': product['image'],
                    'price': product['price'],
                    'size': product['size'],
                    'quantity': product['quantity'],
                    'total': order['total'],
                    'phone': order['phone'],
                    'address': order['address'],
                    'paymentMethod': order['paymentMethod'],
                    'orderId': order['orderId'],
                    'date': order['date'],
                    'status': product['status'],
                  };
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CancelOrderScreen(orderData: orderData),
                    ),
                  );
                },
                icon: const Icon(Icons.cancel_outlined, color: Colors.red),
                label: const Text(
                  'Batalkan Pesanan Ini',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTrackingTimeline({
    required String label,
    required String? time,
    required bool isComplete,
    bool isLast = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: isComplete ? Colors.green : Colors.grey.shade300,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isComplete ? Icons.check : Icons.access_time,
                color: Colors.white,
                size: 16,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: isComplete ? Colors.green : Colors.grey.shade300,
              ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontWeight: isComplete ? FontWeight.bold : FontWeight.normal,
                  color: isComplete ? Colors.black87 : Colors.grey,
                ),
              ),
              if (time != null) ...[
                const SizedBox(height: 2),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: isTotal ? Colors.black : Colors.grey,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.orange : null,
              fontSize: isTotal ? 16 : 14,
            ),
          ),
        ],
      ),
    );
  }
}