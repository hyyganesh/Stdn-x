import 'dart:ui';

import 'package:flutter/material.dart';
import '../services/erp_auth_service.dart';
import 'erp_shell_screen.dart';

class ErpLoginScreen extends StatefulWidget {
  const ErpLoginScreen({super.key});

  @override
  State<ErpLoginScreen> createState() => _ErpLoginScreenState();
}

class _ErpLoginScreenState extends State<ErpLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _idCtrl = TextEditingController(text: 'principal.demo@sdtnx.com');
  final _pwdCtrl = TextEditingController(text: 'Principal@123');
  final _auth = ErpAuthService();

  String _role = 'principal';
  bool _useDemo = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _idCtrl.dispose();
    _pwdCtrl.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final user = await _auth.login(
        identifier: _idCtrl.text,
        password: _pwdCtrl.text,
        role: _role,
        useDemoMode: _useDemo,
      );
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => ErpShellScreen(user: user)),
      );
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF3F7FD), Color(0xFFE7EFFA), Color(0xFFFFFFFF)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(26),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                  child: Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.78),
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(color: Colors.white),
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'SDTn-X Campus ERP',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0A2540),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Executive & Academic Governance Portal',
                            style: TextStyle(color: Colors.black54),
                          ),
                          const SizedBox(height: 20),
                          DropdownButtonFormField<String>(
                            initialValue: _role,
                            decoration: const InputDecoration(
                              labelText: 'Management Role',
                              border: OutlineInputBorder(),
                            ),
                            items: const [
                              DropdownMenuItem(value: 'chairman', child: Text('Chairman')),
                              DropdownMenuItem(value: 'principal', child: Text('Principal')),
                              DropdownMenuItem(value: 'admin', child: Text('College Administrator')),
                              DropdownMenuItem(value: 'faculty', child: Text('Faculty / HOD')),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _role = v);
                            },
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _idCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Email or Staff ID',
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _pwdCtrl,
                            obscureText: true,
                            decoration: const InputDecoration(
                              labelText: 'Password',
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) => (v == null || v.length < 6) ? 'Min 6 chars' : null,
                          ),
                          const SizedBox(height: 10),
                          SwitchListTile.adaptive(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('Development Demo Mode'),
                            value: _useDemo,
                            onChanged: (v) => setState(() => _useDemo = v),
                          ),
                          if (_error != null) ...[
                            Text(
                              _error!,
                              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 8),
                          ],
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0A2540),
                              foregroundColor: Colors.white,
                              minimumSize: const Size.fromHeight(48),
                            ),
                            onPressed: _loading ? null : _signIn,
                            child: _loading
                                ? const CircularProgressIndicator(color: Colors.white)
                                : Text('Enter Campus ERP (${_role.toUpperCase()})'),
                          ),
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: ErpAuthService.demoAccounts.map((acc) {
                              return ActionChip(
                                label: Text(acc.role.toUpperCase()),
                                onPressed: () {
                                  setState(() {
                                    _role = acc.role;
                                    _idCtrl.text = acc.email;
                                    _pwdCtrl.text = acc.password;
                                  });
                                },
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
