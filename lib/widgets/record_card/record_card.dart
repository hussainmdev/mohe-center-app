import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:mohe_center/widgets/record_card/record_info_row.dart';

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
            RecordInfoRow(
              icon: Icons.person_outline,
              label: 'الاسم',
              value: customerName,
            ),
            const SizedBox(height: 5),
            RecordInfoRow(
              icon: Icons.settings_outlined,
              label: 'الخدمة',
              value: serviceName,
            ),
            if (details != null && details!.isNotEmpty) ...[
              const SizedBox(height: 5),
              RecordInfoRow(
                icon: Icons.description_outlined,
                label: 'تفاصيل',
                value: details!,
              ),
            ],
            const SizedBox(height: 5),
            RecordInfoRow(
              icon: Icons.phone_android_outlined,
              label: 'موديل الجهاز',
              value: deviceModel,
            ),
            const SizedBox(height: 5),
            RecordInfoRow(
              icon: Icons.payment_outlined,
              label: 'السعر',
              value: price,
            ),
            const SizedBox(height: 5),
            RecordInfoRow(
              icon: Icons.calendar_today_outlined,
              label: 'التاريخ',
              value: DateFormat('yyyy/MM/dd').format(date),
            ),
          ],
        ),
      ),
    );
  }
}
