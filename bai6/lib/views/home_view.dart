import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _formKey = GlobalKey<FormState>();
  final _passController = TextEditingController();
  bool _obscurePass = true;
  bool _obscureConfirm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 6 - Bùi Đại Nghĩa - 6451071050')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction, // Validate realtime khi typing
          child: Column(
            children: [
              const Text('Đăng ký Tài khoản', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Họ tên'),
                textInputAction: TextInputAction.next,
                validator: (val) => val!.isEmpty ? 'Vui lòng nhập họ tên' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Email'),
                textInputAction: TextInputAction.next,
                validator: (val) => !val!.contains('@') ? 'Email không hợp lệ' : null,
              ),
              TextFormField(
                controller: _passController,
                obscureText: _obscurePass,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: 'Mật khẩu',
                  suffixIcon: IconButton(
                    icon: Icon(_obscurePass ? Icons.visibility_off : Icons.visibility),
                    onPressed: () => setState(() => _obscurePass = !_obscurePass),
                  ),
                ),
                validator: (val) {
                  if (val!.isEmpty) return 'Vui lòng nhập mật khẩu';
                  if (val.length < 6) return 'Hơi yếu, hãy thêm ký tự đặc biệt';
                  return null;
                },
              ),
              TextFormField(
                obscureText: _obscureConfirm,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  labelText: 'Xác nhận mật khẩu',
                  suffixIcon: IconButton(
                    icon: Icon(_obscureConfirm ? Icons.visibility_off : Icons.visibility),
                    onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
                  ),
                ),
                validator: (val) {
                  if (val != _passController.text) return 'Mật khẩu xác nhận chưa khớp';
                  return null;
                },
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đăng ký thành công!')));
                    }
                  },
                  child: const Text('Đăng ký'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}