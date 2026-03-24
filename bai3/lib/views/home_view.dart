import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, bool> _interests = {
    'Phim ảnh (Movies)': false,
    'Thể thao (Sports)': false,
    'Âm nhạc (Music)': false,
    'Du lịch (Travel)': false,
  };
  String _satisfaction = 'Bình thường (Neutral)';
  
  bool get _hasSelectedInterest => _interests.values.any((v) => v);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 3 - Bùi Đại Nghĩa - 6451071050')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('SỞ THÍCH (INTERESTS)', style: TextStyle(fontWeight: FontWeight.bold)),
              FormField<bool>(
                validator: (_) => _hasSelectedInterest ? null : 'Bạn phải chọn ít nhất 1 sở thích',
                builder: (state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ..._interests.keys.map((key) => CheckboxListTile(
                        title: Text(key),
                        value: _interests[key],
                        controlAffinity: ListTileControlAffinity.leading,
                        onChanged: (val) {
                          setState(() => _interests[key] = val!);
                          state.didChange(val);
                        },
                      )),
                      if (state.hasError)
                        Padding(
                          padding: const EdgeInsets.only(left: 16, top: 8),
                          child: Text(state.errorText!, style: const TextStyle(color: Colors.red, fontSize: 12)),
                        )
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),
              const Text('MỨC ĐỘ HÀI LÒNG', style: TextStyle(fontWeight: FontWeight.bold)),
              ...['Hài lòng (Satisfied)', 'Bình thường (Neutral)', 'Chưa hài lòng (Unsatisfied)'].map((val) => RadioListTile(
                title: Text(val),
                value: val,
                groupValue: _satisfaction,
                onChanged: (v) => setState(() => _satisfaction = v.toString()),
              )),
              const SizedBox(height: 20),
              const Text('GHI CHÚ THÊM', style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                maxLines: 3,
                decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Ghi chú thêm...'),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Gửi thành công!')));
                    }
                  },
                  child: const Text('Gửi Khảo Sát'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}