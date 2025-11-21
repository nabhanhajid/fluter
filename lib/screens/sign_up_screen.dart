import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import 'sign_in_screen.dart';

class SignUpScreen extends StatefulWidget {
  static const routeName = '/signup';
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscure = true;

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // dummy register -> navigate to sign in
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const SignInScreen()));
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sign up success. Please login.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Full Name'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            const SizedBox(height: 12),
            TextFormField(controller: _emailCtrl, decoration: const InputDecoration(labelText: 'Email'), validator: (v) => v != null && v.contains('@') ? null : 'Enter valid email'),
            const SizedBox(height: 12),
            TextFormField(controller: _passCtrl, obscureText: _obscure, decoration: InputDecoration(labelText: 'Password', suffixIcon: IconButton(icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off), onPressed: () => setState(() => _obscure = !_obscure))), validator: (v) => v != null && v.length >= 6 ? null : 'Min 6 chars'),
            const SizedBox(height: 12),
            TextFormField(controller: _confirmCtrl, obscureText: _obscure, decoration: const InputDecoration(labelText: 'Confirm Password'), validator: (v) => v == _passCtrl.text ? null : 'Password not match'),
            const SizedBox(height: 20),
            CustomButton(text: 'Sign Up', onPressed: _submit),
            const SizedBox(height: 12),
            TextButton(onPressed: () => Navigator.pushReplacementNamed(context, SignInScreen.routeName), child: const Text('Already have account? Sign In')),
          ]),
        ),
      ),
    );
  }
}
