import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _formKey = GlobalKey<FormState>();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String? _selectedService;

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000), 
      lastDate: DateTime(2100),
    );
    if (date != null) setState(() => _selectedDate = date);
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (time != null) setState(() => _selectedTime = time);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 4 - Bùi Đại Nghĩa - 6451071050')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('ĐẶT LỊCH HẸN', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              ListTile(
                title: Text(_selectedDate == null ? 'Chọn ngày' : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'),
                trailing: const Icon(Icons.calendar_today),
                onTap: _pickDate,
                shape: RoundedRectangleBorder(side: const BorderSide(color: Colors.grey), borderRadius: BorderRadius.circular(5)),
              ),
              if (_selectedDate != null && _selectedDate!.isBefore(DateTime.now().subtract(const Duration(days: 1))))
                const Padding(
                  padding: EdgeInsets.only(top: 5, left: 10),
                  child: Text('Ngày không hợp lệ (trong quá khứ)', style: TextStyle(color: Colors.red, fontSize: 12)),
                ),
              const SizedBox(height: 15),
              ListTile(
                title: Text(_selectedTime == null ? 'Chọn giờ' : _selectedTime!.format(context)),
                trailing: const Icon(Icons.access_time),
                onTap: _pickTime,
                shape: RoundedRectangleBorder(side: const BorderSide(color: Colors.grey), borderRadius: BorderRadius.circular(5)),
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Chọn dịch vụ', border: OutlineInputBorder()),
                items: ['Kiểm tra tổng quát', 'Dịch vụ 2', 'Dịch vụ 3'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                onChanged: (val) => setState(() => _selectedService = val),
                validator: (val) => val == null ? 'Vui lòng chọn dịch vụ' : null,
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    bool dateValid = _selectedDate != null && !_selectedDate!.isBefore(DateTime.now().subtract(const Duration(days: 1)));
                    if (_formKey.currentState!.validate() && dateValid && _selectedTime != null) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đặt lịch thành công!')));
                    }
                  },
                  child: const Text('Xác nhận Đặt lịch'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}