import 'dart:developer';

import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog_app/components/product_card_tile.dart';
import 'package:mini_catalog_app/models/product_model.dart';
import 'package:mini_catalog_app/models/user_model.dart';
import 'package:mini_catalog_app/services/api_services.dart';
import 'package:mini_catalog_app/views/account_screen.dart';
import 'package:mini_catalog_app/views/cart_screen.dart';
import 'package:mini_catalog_app/views/login_page.dart';
import 'package:mini_catalog_app/views/product_detail_screen.dart';
import 'package:mini_catalog_app/services/local_stroage_services.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiServices apiServices = ApiServices();
  final _storage = LocalStroageServices();
  List<Data> allProducts = [];
  bool isLoading = false;
  String errorMessage = "";
  Map<int, int> cart = {};
  UserModel? currentUser;

  Future<void> _loadProducts() async {
    try {
      setState(() {
        isLoading = true;
      });

      final allList = await apiServices.fetchProducts();

      log("Products fetched successfully");

      setState(() {
        allProducts = allList.data ?? [];
      });
    } catch (e) {
      log("An error occurred while fetching products");
      setState(() {
        errorMessage = "failed to load products";
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _checkLogin() async {
    final user = await _storage.getCurrentUser();
    if (!mounted || user == null) return;
    setState(() {
      currentUser = user;
    });
  }

  Future<void> _openLogin() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
    _checkLogin();
  }

  Future<void> _openAccount() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AccountScreen()),
    );
    _checkLogin();
  }

  @override
  void initState() {
    super.initState();
    _checkLogin();
    _loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF161512),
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
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Discovery",
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFD85000),
                      ),
                    ),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // alış-veriş sepet iconu
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CartScreen(
                                  allProducts: allProducts,
                                  cart: cart,
                                ),
                              ),
                            );
                          },

                          iconSize: 32,
                          color: Color(0xFFE8C4A8),
                          icon: Icon(Icons.shopping_bag_outlined),
                        ),

                        // login
                        IconButton(
                          onPressed: () {
                            currentUser != null ? _openAccount() : _openLogin();
                          },

                          iconSize: 32,
                          color: Color(0xFFE8C4A8),
                          icon: currentUser != null
                              ? Icon(Icons.account_circle)
                              : Icon(Icons.login_outlined),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 8),

                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    "https://wantapi.com/assets/banner.png",
                    width: double.infinity,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                ),

                SizedBox(height: 16),

                Text(
                  "Find your perfect device",
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade400),
                ),

                SizedBox(height: 14),

                Container(
                  decoration: BoxDecoration(
                    color: Color(0xFF262421),
                    border: Border.all(color: Color(0xFF3A3835)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    style: TextStyle(color: Colors.white),
                    cursorColor: Color(0xFFD85000),
                    decoration: InputDecoration(
                      hintText: "Search Products",
                      hintStyle: TextStyle(color: Colors.grey.shade500),
                      border: InputBorder.none,
                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.grey.shade400,
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),

                SizedBox(height: 16),

                Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.7,
                    ),
                    itemCount: allProducts.length,
                    itemBuilder: (context, index) {
                      final findProduct = allProducts[index];

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailScreen(
                                findProduct: findProduct,
                                cart: cart,
                              ),
                            ),
                          );
                        },
                        child: ProductCardTile(findProduct: findProduct),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
