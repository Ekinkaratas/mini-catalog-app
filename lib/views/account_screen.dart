import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog_app/services/local_stroage_services.dart';
import 'package:mini_catalog_app/views/home_screen.dart';

class AccountScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final _storage = LocalStroageServices();

  Future<void> _logout() async {
    await _storage.logout();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen()),
    );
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
          child: Column(
            children: [
              // profil kartı
              SizedBox(
                width: 120,
                height: 120,
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(12),
                  child: Image.network(
                    "https://uxwing.com/wp-content/themes/uxwing/download/peoples-avatars/man-user-circle-icon.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              SizedBox(height: 16),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFF262421),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0xFF3A3835)),
                  ),
                  child: Column(
                    children: [
                      _AccountMenuTile(
                        icon: Icons.person_outline,
                        title: "Personal Information",
                        onTap: () {},
                      ),
                      _AccountMenuTile(
                        icon: Icons.shopping_bag_outlined,
                        title: "My Cart",
                        onTap: () {},
                      ),
                      _AccountMenuTile(
                        icon: Icons.favorite_border,
                        title: "Favorites",
                        onTap: () {},
                      ),
                      _AccountMenuTile(
                        icon: Icons.settings_outlined,
                        title: "Settings",
                        onTap: () {},
                      ),
                      _AccountMenuTile(
                        icon: Icons.logout_outlined,
                        title: "Log Out",
                        color: Colors.red,
                        showDivider: false,
                        onTap: _logout,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountMenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color color;
  final bool showDivider;

  const _AccountMenuTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.color = const Color(0xFFE8C4A8),
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          leading: Icon(icon, color: color),
          title: Text(title, style: TextStyle(color: color, fontSize: 16)),
          trailing: Icon(Icons.chevron_right, color: Colors.grey.shade600),
        ),
        if (showDivider)
          Divider(
            height: 1,
            indent: 16,
            endIndent: 16,
            color: Color(0xFF3A3835),
          ),
      ],
    );
  }
}
