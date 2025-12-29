import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class PasswordManagerScreen extends StatefulWidget {
  const PasswordManagerScreen({super.key});
  @override
  State<PasswordManagerScreen> createState() => _PasswordManagerScreenState();
}

class _PasswordManagerScreenState extends State<PasswordManagerScreen> {
  final _form = GlobalKey<FormState>();
  final current = TextEditingController();
  final next = TextEditingController();
  final confirm = TextEditingController();

  bool _loading = false;
  bool _obs1 = true;
  bool _obs2 = true;
  bool _obs3 = true;

  static const _blue = Color(0xFF2563FF);

  String? _req(String? v) => (v == null || v.isEmpty) ? 'Required' : null;

  InputDecoration _dec({required String hint, required bool obscure, required VoidCallback toggle}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w500),
      filled: true,
      fillColor: const Color(0xFFEFF6FF),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _blue, width: 1.2),
      ),
      suffixIcon: IconButton(
        onPressed: toggle,
        icon: Icon(obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: Colors.black),
      ),
    );
  }

  Future<void> _save() async {
    if (!(_form.currentState?.validate() ?? false)) return;

    setState(() => _loading = true);
    final err = await AuthService.changePassword(
      currentPassword: current.text,
      newPassword: next.text,
      confirmPassword: confirm.text,
    );
    setState(() => _loading = false);

    if (!mounted) return;
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password updated')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 18),

                // Back + Title centered
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                      ),
                    ),
                    const Text(
                      'Password Manager',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: _blue),
                    ),
                  ],
                ),

                const SizedBox(height: 34),

                const Text(
                  'Current Password',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: current,
                  obscureText: _obs1,
                  decoration: _dec(
                    hint: '**************',
                    obscure: _obs1,
                    toggle: () => setState(() => _obs1 = !_obs1),
                  ),
                  validator: _req,
                ),
                const SizedBox(height: 10),

                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {},
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(fontSize: 12, color: _blue, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                const Text(
                  'New Password',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: next,
                  obscureText: _obs2,
                  decoration: _dec(
                    hint: '**************',
                    obscure: _obs2,
                    toggle: () => setState(() => _obs2 = !_obs2),
                  ),
                  validator: _req,
                ),

                const SizedBox(height: 22),

                const Text(
                  'Confirm New Password',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: confirm,
                  obscureText: _obs3,
                  decoration: _dec(
                    hint: '**************',
                    obscure: _obs3,
                    toggle: () => setState(() => _obs3 = !_obs3),
                  ),
                  validator: (v) {
                    final r = _req(v);
                    if (r != null) return r;
                    if (v != next.text) return 'Passwords do not match';
                    return null;
                  },
                ),

                const Spacer(),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: _blue,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: _loading ? null : _save,
                    child: Text(
                      _loading ? 'Saving...' : 'Change Password',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),

                const SizedBox(height: 34),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
