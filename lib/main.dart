import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ch8_exercise',
      theme: ThemeData(useMaterial3: true),
      home: const LoginFormScreen(),
    );
  }
}

class LoginFormScreen extends StatefulWidget {
  const LoginFormScreen({super.key});

  @override
  State<LoginFormScreen> createState() => _LoginFormScreenState();
}

class _LoginFormScreenState extends State<LoginFormScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  String _savedEmail = '';
  String _savedPassword = '';

  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    final form = _formKey.currentState;
    if (form != null && form.validate()) {
      form.save();
      final msg = 'ล็อกอินสำเร็จ! อีเมล: $_savedEmail, รหัสผ่าน: $_savedPassword';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
      debugPrint('อีเมลที่บันทึก: $_savedEmail');
      debugPrint('รหัสผ่านที่บันทึก: $_savedPassword');
    } else {
      debugPrint('ฟอร์มไม่ถูกต้อง');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ฟอร์มไม่ถูกต้อง! กำลังประมวลผลข้อมูล...')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ฟอร์มล็อกอิน')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('กรุณาป้อนข้อมูลเข้าสู่ระบบ:', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 20),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'อีเมล',
                  hintText: 'you@example.com',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'กรุณาป้อนอีเมลของคุณ';
                  if (!value.contains('@') || !value.contains('.')) return 'กรุณาป้อนที่อยู่อีเมลที่ถูกต้อง';
                  return null;
                },
                onSaved: (value) { if (value != null) _savedEmail = value; },
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'รหัสผ่าน',
                  hintText: 'ป้อนรหัสผ่านของคุณ',
                  prefixIcon: const Icon(Icons.lock),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => _obscure = !_obscure),
                    icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                  ),
                ),
                obscureText: _obscure,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'กรุณาป้อนรหัสผ่านของคุณ';
                  if (value.length < 6) return 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร';
                  return null;
                },
                onSaved: (value) { if (value != null) _savedPassword = value; },
              ),
              const SizedBox(height: 30),
              ElevatedButton(onPressed: _submit, child: const Text('ล็อกอิน')),
            ],
          ),
        ),
      ),
    );
  }
}