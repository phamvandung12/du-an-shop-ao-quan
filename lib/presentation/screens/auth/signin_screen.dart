import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../presentation/providers/auth_provider.dart';
import '../../../presentation/widgets/common/auth_text_field.dart';
import '../../../presentation/widgets/common/auth_button.dart';
import 'register_screen.dart';
import 'reset_by_email.dart';

const _brandColor = Color(0xFFDB5D00);

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _obscure = true;
  bool _loading = false;

  Future<void> _doSignIn() async {
    FocusScope.of(context).unfocus(); // ✅ ẩn bàn phím
    if (!_form.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      debugPrint('[SignInScreen] attempting signIn for email=${_email.text.trim()}');
      final auth = context.read<AuthProvider>();
      await auth.signIn(email: _email.text.trim(), password: _pass.text);
      debugPrint('[SignInScreen] signIn returned successfully');
      // Đăng nhập thành công — AuthGate sẽ tự động chuyển sang Home/Admin
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đăng nhập thành công!')));
        // Đợi một chút để AuthGate load role, sau đó chuyển sang Home/Admin
        await Future.delayed(const Duration(milliseconds: 500));
        if (mounted) {
          // Xóa toàn bộ stack và quay về root (AuthGate sẽ hiển thị Home/Admin)
          Navigator.of(context).popUntil((route) => route.isFirst);
        }
      }
    } on fb.FirebaseAuthException catch (e) {
      debugPrint('[SignInScreen] FirebaseAuthException: code=${e.code}, message=${e.message}');
      final msg = switch (e.code) {
        'user-not-found' => 'Email chưa đăng ký',
        'wrong-password' => 'Mật khẩu không đúng',
        'invalid-email' => 'Email không hợp lệ',
        _ => 'Đăng nhập thất bại: ${e.message ?? e.code}',
      };
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(msg)));
      }
    } catch (e, st) {
      debugPrint('[SignInScreen] Unexpected signIn error: $e\n$st');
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
                children: [
                  const SizedBox(height: 12),
                  const Text('Sign In',
                      style:
                          TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  const Text(
                    "Hi! Welcome back, you've been missed",
                    style: TextStyle(color: Colors.black54),
                  ),

                  spacer,
                  AuthTextField(
                    label: 'Email',
                    hint: 'Email',
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) => v == null || v.isEmpty ? 'Vui lòng nhập email' : null,
                  ),

                  spacer,
                  AuthTextField(
                    label: 'Password',
                    hint: 'Mật khẩu',
                    controller: _pass,
                    obscureText: _obscure,
                    validator: (v) => v == null || v.length < 6 ? 'Ít nhất 6 ký tự' : null,
                    suffixIcon: IconButton(
                      onPressed: () => setState(() => _obscure = !_obscure),
                      icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
                    ),
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const ResetByEmailScreen()),
                        );
                      },
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(color: _brandColor),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),
                  AuthButton(
                    text: 'Sign In',
                    onPressed: _doSignIn,
                    isLoading: _loading,
                  ),

                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account? "),
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const RegisterScreen()), // ✅ đúng form
                        ),
                        child: const Text('Sign Up',
                            style: TextStyle(
                                decoration: TextDecoration.underline,
                                color: _brandColor)),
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
