import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

class RecordCard extends StatelessWidget {
  final String customerName;
  final String serviceName;
  final String deviceModel;
  final String price;
  final String? details;
  final DateTime date;

  const RecordCard({
    super.key,
    required this.customerName,
    required this.serviceName,
    required this.deviceModel,
    required this.price,
    this.details,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 500, // Landscape width
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F6F0), // Off-white card background
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Directionality(
        textDirection: .rtl, // Right-to-left for Arabic
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Shop Name Header
            const Text(
              'مركز مهيمن لصيانة الموبايل',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            const Divider(thickness: 1),
            const SizedBox(height: 8),

            // Rows of Information
            _buildInfoRow(
              icon: Icons.person_outline,
              label: 'الاسم',
              value: customerName,
            ),
            const SizedBox(height: 5),
            _buildInfoRow(
              icon: Icons.settings_outlined,
              label: 'الخدمة',
              value: serviceName,
            ),
            if (details != null && details!.isNotEmpty) ...[
              const SizedBox(height: 5),
              _buildInfoRow(
                icon: Icons.description_outlined,
                label: 'تفاصيل',
                value: details!,
              ),
            ],
            const SizedBox(height: 5),
            _buildInfoRow(
              icon: Icons.phone_android_outlined,
              label: 'موديل الجهاز',
              value: deviceModel,
            ),
            const SizedBox(height: 5),
            _buildInfoRow(
              icon: Icons.payment_outlined,
              label: 'السعر',
              value: price,
            ),
            const SizedBox(height: 5),
            _buildInfoRow(
              icon: Icons.calendar_today_outlined,
              label: 'التاريخ',
              value: DateFormat('yyyy/MM/dd').format(date),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Wrap(
        spacing: 4,
        runSpacing: 4,
        children: [
          Icon(icon, color: Colors.brown.shade400, size: 24),
          Text(
            "$label: ",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.brown.shade700,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}