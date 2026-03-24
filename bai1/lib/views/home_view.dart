import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _formKey = GlobalKey<FormState>();
  bool _agree = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 1 - Bùi Đại Nghĩa - 6451071050')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Họ và tên'),
                validator: (value) => value!.isEmpty ? 'Không được để trống' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (value) => !value!.contains('@') ? 'Email không hợp lệ' : null,
              ),
              TextFormField(
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Mật khẩu'),
                validator: (value) => value!.isEmpty ? 'Không được để trống' : null,
              ),
              CheckboxListTile(
                title: const Text('Tôi đồng ý với các Điều khoản & Chính sách'),
                value: _agree,
                onChanged: (val) => setState(() => _agree = val!),
                controlAffinity: ListTileControlAffinity.leading,
              ),
              ElevatedButton(
                onPressed: _agree ? () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Hợp lệ!')));
                  }
                } : null,
                child: const Text('Đăng Ký'),
              )
            ],
          ),
        ),
      ),
    );
  }
}