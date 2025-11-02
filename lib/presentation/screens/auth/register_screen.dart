import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../presentation/providers/auth_provider.dart';
import '../../../presentation/providers/user_provider.dart';
import '../../../presentation/widgets/common/auth_text_field.dart';
import '../../../presentation/widgets/common/auth_button.dart';

const _brown = Color(0xFFDB5D00);

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<RegisterScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _agree = true;
  bool _obscure = true;
  bool _loading = false;

  Future<void> _doSignUp() async {
    if (!_form.currentState!.validate() || !_agree) {
      if (!_agree) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Bạn cần đồng ý điều khoản')),
        );
      }
      return;
    }

    setState(() => _loading = true);

    try {
      debugPrint('[RegisterScreen] attempting register email=${_email.text.trim()} name=${_name.text.trim()}');
      final auth = context.read<AuthProvider>();
      await auth.register(
        email: _email.text.trim(),
        password: _pass.text,
        displayName: _name.text.trim(),
      );
      debugPrint('[RegisterScreen] register returned successfully');

      // Firebase tự động đăng nhập user mới via authStateChanges
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('🎉 Đăng ký thành công!')),
        );
        // Không điều hướng trực tiếp — AuthGate sẽ load và hiển thị Home.
      }
      // update UserProvider immediately so profile screen shows name/email
      if (mounted) {
        final userProv = context.read<UserProvider>();
        userProv.updateProfile(name: _name.text.trim(), email: _email.text.trim());
      }

    } on fb.FirebaseAuthException catch (e) {
      debugPrint('[RegisterScreen] FirebaseAuthException: code=${e.code}, message=${e.message}');
      final msg = switch (e.code) {
        'email-already-in-use' => 'Email đã được đăng ký',
        'invalid-email' => 'Email không hợp lệ',
        'weak-password' => 'Mật khẩu quá yếu',
        _ => 'Đăng ký thất bại: ${e.code}',
      };
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(msg)));
      }
    } catch (e, st) {
      debugPrint('[RegisterScreen] Unexpected register error: $e\n$st');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Lỗi không xác định: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final spacer = SizedBox(height: MediaQuery.of(context).size.height * .02);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
            child: Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 12),
                  const Text('Create Account',
                      style: TextStyle(
                          fontSize: 28, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  const Text('Fill your information below.',
                      style: TextStyle(color: Colors.black54)),

                  spacer,
                  AuthTextField(
                    label: 'Name',
                    hint: 'Tên người dùng',
                    controller: _name,
                    validator: (v) => v == null || v.isEmpty ? 'Nhập tên' : null,
                  ),

                  spacer,
                  AuthTextField(
                    label: 'Email',
                    hint: 'Email',
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) => v == null || v.isEmpty ? 'Nhập email' : null,
                  ),

                  spacer,
                  AuthTextField(
                    label: 'Password',
                    hint: 'Mật khẩu',
                    controller: _pass,
                    obscureText: _obscure,
                    validator: (v) => v != null && v.length >= 6 ? null : 'Ít nhất 6 ký tự',
                    suffixIcon: IconButton(
                      onPressed: () => setState(() => _obscure = !_obscure),
                      icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
                    ),
                  ),

                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Checkbox(
                        value: _agree,
                        onChanged: (v) =>
                            setState(() => _agree = v ?? false),
                        activeColor: _brown,
                      ),
                      const Expanded(
                        child: Row(
                          children: [
                            Text('Agree with '),
                            Text(
                              'Terms & Condition',
                              style: TextStyle(
                                  color: _brown,
                                  decoration: TextDecoration.underline),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),
                  AuthButton(
                    text: 'Sign Up',
                    onPressed: _doSignUp,
                    isLoading: _loading,
                  ),

                  spacer,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Already have an account? '),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Text('Sign In',
                            style: TextStyle(
                                decoration: TextDecoration.underline,
                                color: Color(0xFFDB5D00))),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
