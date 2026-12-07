import 'dart:developer';

import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog_app/components/auth_text_field.dart';
import 'package:mini_catalog_app/utils/show_message.dart';
import 'package:mini_catalog_app/views/home_screen.dart';
import 'package:mini_catalog_app/services/local_stroage_services.dart';
import 'package:mini_catalog_app/views/register_page.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isPrivate = true;

  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _storage = LocalStroageServices();

  void _goToHome() {
    log("navigating to home...");
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen()),
    );
  }

  Future<void> _login() async {
    final name = _usernameController.text.toLowerCase().trim();
    final password = _passwordController.text.trim();

    if (name.isEmpty || password.isEmpty) {
      showMessage(context, "Username and password cannot be empty");
      return;
    }

    bool isOk = await _storage.login(name, password);

    if (!mounted) return;

    if (isOk) {
      _goToHome();
    } else {
      showMessage(context, "Invalid username or password");
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF161512),
      appBar: AppBar(
        backgroundColor: Color(0xFF4A2A14),
        foregroundColor: Color(0xFFE8C4A8),
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4A2A14), Color(0xFF241812), Color(0xFF14100D)],
            stops: [0.0, 0.35, 1.0],
          ),
        ),
        child: SafeArea(
          child: Align(
            alignment: Alignment(0, -0.4),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 400),
                child: Container(
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Color(0xFF262421),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Color(0xFF3A3835)),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // başlık
                      Center(
                        child: Text(
                          "Welcome...",
                          style: TextStyle(
                            fontSize: 32,
                            color: Color(0xFFD85000),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      SizedBox(height: 8),

                      Center(
                        child: Text(
                          "Please sign in to your account",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ),

                      SizedBox(height: 32),

                      // Textfield alanı
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 8,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            AuthTextField(
                              controller: _usernameController,
                              label: "Name",
                              hint: "mini catalog app",
                              icon: Icons.person_outline,
                            ),

                            SizedBox(height: 32),

                            AuthTextField(
                              controller: _passwordController,
                              label: "Password",
                              hint: "***",
                              icon: Icons.password_rounded,
                              obscureText: _isPrivate,
                              suffixIcon: IconButton(
                                onPressed: () => setState(() {
                                  log(
                                    "_isPrivate changed, new value: ${!_isPrivate}",
                                  );
                                  _isPrivate = !_isPrivate;
                                }),
                                icon: Icon(
                                  _isPrivate
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 32),

                      // giriş butonu
                      ElevatedButton(
                        onPressed: _login,
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size.fromHeight(50),
                          backgroundColor: Color(0xFFD85000),
                          foregroundColor: Colors.white,
                        ),
                        child: Text("Sign In", style: TextStyle(fontSize: 16)),
                      ),

                      SizedBox(height: 24),

                      // "veya"
                      Row(
                        children: [
                          Expanded(child: Divider(color: Color(0xFF3A3835))),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              "or",
                              style: TextStyle(color: Colors.grey.shade500),
                            ),
                          ),
                          Expanded(child: Divider(color: Color(0xFF3A3835))),
                        ],
                      ),

                      SizedBox(height: 16),

                      // hesap oluşturmada aracıları kulanılamicağı için ana sayfaya doğrudan attım.
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _SocialButton(
                            onPressed: _goToHome,
                            icon: Icons.g_mobiledata,
                          ),
                          SizedBox(width: 16),
                          _SocialButton(
                            onPressed: _goToHome,
                            icon: Icons.apple,
                          ),
                        ],
                      ),

                      SizedBox(height: 24),

                      // üye olma
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account? ",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade400,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => RegisterPage(),
                                ),
                              );
                            },
                            child: Text(
                              "Sign up",
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFFD85000),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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

class _SocialButton extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData icon;
  const _SocialButton({required this.onPressed, required this.icon});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      iconSize: 28,
      style: IconButton.styleFrom(
        backgroundColor: Color(0xFF3A3835),
        foregroundColor: Color(0xFFE8C4A8),
        padding: EdgeInsets.all(12),
      ),
      icon: Icon(icon),
    );
  }
}
