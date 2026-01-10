import 'package:flutter/material.dart';
import '../models/care_partner.dart';
import '../services/api_service.dart';
import 'booking_detail_screen.dart';


class BookingCreateScreen extends StatefulWidget {
  final CarePartner carePartner;

  const BookingCreateScreen({super.key, required this.carePartner});

  @override
  State<BookingCreateScreen> createState() => _BookingCreateScreenState();
}

class _BookingCreateScreenState extends State<BookingCreateScreen> {
  DateTime? _batDau;
  DateTime? _ketThuc;
  bool _loading = false;

  Future<void> _chonThoiGianBatDau() async {
    final picked = await showDateTimePicker(context);
    if (picked != null) setState(() => _batDau = picked);
  }

  Future<void> _chonThoiGianKetThuc() async {
    final picked = await showDateTimePicker(context);
    if (picked != null) setState(() => _ketThuc = picked);
  }

  Future<void> _taoBooking() async {
    if (_batDau == null || _ketThuc == null) {
      thongBao('Vui lòng chọn đủ thời gian');
      return;
    }

    setState(() => _loading = true);

    final booking = await ApiService.taoBooking(
      carePartnerId: widget.carePartner.id,
      batDau: _batDau!,
      ketThuc: _ketThuc!,
    );

    setState(() => _loading = false);

    if (!mounted) return;

    if (booking != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => BookingDetailScreen(booking: booking),
        ),
      );
    } else {
      thongBao('Tạo booking thất bại');
    }
  }

  void thongBao(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tạo booking')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: ListTile(
                title: Text(widget.carePartner.hoTen,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(widget.carePartner.khuVuc),
                trailing: Text(
                  '${widget.carePartner.giaTheoGio} VNĐ/giờ',
                  style: const TextStyle(color: Colors.green),
                ),
              ),
            ),
            const SizedBox(height: 24),

            buildTimePicker(
              label: 'Thời gian bắt đầu',
              value: _batDau,
              onTap: _chonThoiGianBatDau,
            ),
            const SizedBox(height: 16),
            buildTimePicker(
              label: 'Thời gian kết thúc',
              value: _ketThuc,
              onTap: _chonThoiGianKetThuc,
            ),

            const Spacer(),
            ElevatedButton(
              onPressed: _loading ? null : _taoBooking,
              child: _loading
                  ? const CircularProgressIndicator()
                  : const Text('Tạo booking'),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTimePicker({
    required String label,
    required DateTime? value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            const Icon(Icons.access_time),
            const SizedBox(width: 12),
            Text(
              value == null
                  ? label
                  : '${value.day}/${value.month}/${value.year} ${value.hour}:${value.minute.toString().padLeft(2, '0')}',
            ),
          ],
        ),
      ),
    );
  }
}

/// Helper chọn Date + Time
Future<DateTime?> showDateTimePicker(BuildContext context) async {
  final date = await showDatePicker(
    context: context,
    firstDate: DateTime.now(),
    lastDate: DateTime.now().add(const Duration(days: 365)),
    initialDate: DateTime.now(),
  );
  if (date == null) return null;

  final time = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.now(),
  );
  if (time == null) return null;

  return DateTime(date.year, date.month, date.day, time.hour, time.minute);
}
