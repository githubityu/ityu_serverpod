// lib/screens/sign_in_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import '../main.dart';

class SignInScreen extends StatefulWidget {
  final Widget child;
  const SignInScreen({super.key, required this.child});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _idController = TextEditingController();
  final _pwdController = TextEditingController();
  final _codeController = TextEditingController();

  bool _isLoading = false;
  bool _isCodeMode = false; // 切换登录模式
  int _countdown = 0; // 验证码倒计时
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    client.authSessionManager.authInfoListenable.addListener(_handleSessionChange);
  }

  void _handleSessionChange() { if (mounted) setState(() {}); }

  @override
  void dispose() {
    client.authSessionManager.authInfoListenable.removeListener(_handleSessionChange);
    _timer?.cancel();
    super.dispose();
  }

  // 发送验证码逻辑
  void _sendCode() async {
    if (_idController.text.isEmpty) {
      _showMsg('请先输入手机号');
      return;
    }
    try {
      // await client.auth.sendCode(_idController.text);
      _showMsg('验证码已发送（模拟）');
      setState(() => _countdown = 60);
      _timer = Timer.periodic(const Duration(seconds: 1), (t) {
        if (_countdown == 0) { t.cancel(); }
        else { setState(() => _countdown--); }
      });
    } catch (e) { _showMsg('发送失败: $e'); }
  }

  void _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      final result = await client.auth.login(
        _idController.text.trim(),
        password: _isCodeMode ? null : _pwdController.text.trim(),
        verificationCode: _isCodeMode ? _codeController.text.trim() : null,
      );

      if (result != null) {
        await client.authSessionManager.updateSignedInUser(result);
      } else {
        _showMsg('凭证错误或账号异常');
      }
    } catch (e) {
      _showMsg('登录异常: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showMsg(String msg) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  @override
  Widget build(BuildContext context) {
    if (client.authSessionManager.isAuthenticated) return widget.child;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Container(
            width: 380,
            padding: const Duration(milliseconds: 32).inMilliseconds.toDouble() > 32 ? const EdgeInsets.all(32) : const EdgeInsets.all(32),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.admin_panel_settings, size: 64, color: Colors.blue),
                  const SizedBox(height: 16),
                  const Text('Serverpod Admin', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 24),

                  TextFormField(
                    controller: _idController,
                    decoration: const InputDecoration(labelText: '账号 / 手机号', prefixIcon: Icon(Icons.person), border: OutlineInputBorder()),
                    validator: (v) => v!.isEmpty ? '请输入账号' : null,
                  ),
                  const SizedBox(height: 16),

                  if (!_isCodeMode)
                    TextFormField(
                      controller: _pwdController,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: '密码', prefixIcon: Icon(Icons.lock), border: OutlineInputBorder()),
                      validator: (v) => v!.isEmpty ? '请输入密码' : null,
                    )
                  else
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _codeController,
                            decoration: const InputDecoration(labelText: '验证码', prefixIcon: Icon(Icons.verified_user), border: OutlineInputBorder()),
                          ),
                        ),
                        const SizedBox(width: 8),
                        TextButton(
                          onPressed: _countdown > 0 ? null : _sendCode,
                          child: Text(_countdown > 0 ? '$_countdown s' : '获取验证码'),
                        )
                      ],
                    ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => setState(() => _isCodeMode = !_isCodeMode),
                      child: Text(_isCodeMode ? '改用密码登录' : '改用验证码登录'),
                    ),
                  ),

                  const SizedBox(height: 24),
                  _isLoading
                      ? const CircularProgressIndicator()
                      : ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 54),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: _handleLogin,
                    child: const Text('安全登录', style: TextStyle(fontSize: 18)),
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