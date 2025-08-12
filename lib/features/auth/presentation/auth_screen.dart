import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/app_localizations.dart';
import '../state/auth_controller.dart';

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLogin = true;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Text(
                'GEEK\nPORTAL',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _emailController,
                decoration: InputDecoration(labelText: t.get('email')),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(labelText: t.get('password')),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: authState.isLoading
                      ? null
                      : () async {
                          final ok = _isLogin
                              ? await ref
                                    .read(authControllerProvider.notifier)
                                    .login(
                                      usernameOrEmail: _emailController.text
                                          .trim(),
                                      password: _passwordController.text,
                                    )
                              : await ref
                                    .read(authControllerProvider.notifier)
                                    .register(
                                      email: _emailController.text.trim(),
                                      username: _emailController.text.trim(),
                                      password: _passwordController.text,
                                    );
                          if (ok && context.mounted) context.go('/map');
                        },
                  child: Text(_isLogin ? t.get('signIn') : t.get('signUp')),
                ),
              ),
              TextButton(
                onPressed: () => setState(() => _isLogin = !_isLogin),
                child: Text(_isLogin ? t.get('signUp') : t.get('signIn')),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
