import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _formKey = GlobalKey<FormState>();
  String _gender = 'Nam';
  String _maritalStatus = 'Độc thân';
  double _income = 15;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 2 - Bùi Đại Nghĩa - 6451071050')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Họ và tên'),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Tuổi'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  int? age = int.tryParse(value ?? '');
                  return (age == null || age <= 0) ? 'Tuổi phải > 0' : null;
                },
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: _gender,
                decoration: const InputDecoration(labelText: 'Giới tính'),
                items: ['Nam', 'Nữ'].map((String value) {
                  return DropdownMenuItem<String>(value: value, child: Text(value));
                }).toList(),
                onChanged: (val) => setState(() => _gender = val!),
              ),
              const SizedBox(height: 10),
              const Text('Tình trạng hôn nhân', style: TextStyle(fontWeight: FontWeight.bold)),
              RadioListTile(title: const Text('Độc thân'), value: 'Độc thân', groupValue: _maritalStatus, onChanged: (val) => setState(() => _maritalStatus = val.toString())),
              RadioListTile(title: const Text('Kết hôn'), value: 'Kết hôn', groupValue: _maritalStatus, onChanged: (val) => setState(() => _maritalStatus = val.toString())),
              const SizedBox(height: 10),
              Text('Mức thu nhập: ${_income.toInt()} tr VND', style: const TextStyle(fontWeight: FontWeight.bold)),
              Slider(
                value: _income,
                min: 0,
                max: 50,
                divisions: 50,
                label: '${_income.toInt()} tr',
                onChanged: (val) => setState(() => _income = val),
              ),
              ElevatedButton(
                onPressed: () => _formKey.currentState!.validate(),
                child: const Text('Lưu thông tin'),
              )
            ],
          ),
        ),
      ),
    );
  }
}