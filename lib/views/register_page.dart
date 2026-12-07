import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog_app/components/auth_text_field.dart';
import 'package:mini_catalog_app/models/user_model.dart';
import 'package:mini_catalog_app/services/local_stroage_services.dart';
import 'package:mini_catalog_app/utils/show_message.dart';
import 'package:mini_catalog_app/views/home_screen.dart';

class RegisterPage extends StatefulWidget {
  const new({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _emailController = TextEditingController();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordCheckController = TextEditingController();
  final _storage = LocalStroageServices();

  bool _isPrivate = true;

  Future<void> _register() async {
    final String email = _emailController.text.trim();
    final String name = _nameController.text.toLowerCase().trim();
    final String password = _passwordController.text.trim();
    final String checkPassword = _passwordCheckController.text.trim();

    if (password != checkPassword) {
      showMessage(context, "Passwords do not match");
      return;
    }

    if (name.isEmpty) {
      showMessage(context, "Username cannot be empty");
      return;
    }

    if (email.isEmpty) {
      showMessage(context, "Email cannot be empty");
      return;
    }

    final UserModel user = UserModel(
      name: name,
      email: email,
      password: password,
    );

    bool isOk = await _storage.saveData(user);

    if (!mounted) return;

    if (isOk) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    } else {
      showMessage(context, "This username is already taken");
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    _passwordCheckController.dispose();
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
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Color(0xFF262421),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Color(0xFF3A3835)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "Register",
                      style: TextStyle(
                        fontSize: 32,
                        color: Color(0xFFD85000),
                        fontWeight: FontWeight.bold,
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
                          controller: _emailController,
                          label: "Email",
                          hint: "appCatalog@example.com",
                          icon: Icons.email_outlined,
                        ),

                        SizedBox(height: 32),

                        AuthTextField(
                          controller: _nameController,
                          label: "Name",
                          hint: "Catalog",
                          icon: Icons.person_outline,
                        ),

                        SizedBox(height: 32),

                        AuthTextField(
                          controller: _passwordController,
                          label: "Password",
                          hint: "***",
                          icon: Icons.password_outlined,
                          obscureText: _isPrivate,
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _isPrivate = !_isPrivate;
                              });
                            },
                            icon: Icon(
                              _isPrivate
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                        ),

                        SizedBox(height: 32),

                        AuthTextField(
                          controller: _passwordCheckController,
                          label: "Confirm Password",
                          hint: "***",
                          icon: Icons.password_outlined,
                          obscureText: true,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: _register,
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size.fromHeight(50),
                      backgroundColor: Color(0xFFD85000),
                      foregroundColor: Colors.white,
                    ),
                    child: Text("Register", style: TextStyle(fontSize: 16)),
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
