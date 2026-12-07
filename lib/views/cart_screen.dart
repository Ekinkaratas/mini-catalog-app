import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog_app/components/cart_item_tile.dart';
import 'package:mini_catalog_app/models/product_model.dart';

class CartScreen extends StatefulWidget {
  final List<Data> allProducts;
  final Map<int, int> cart;
  const new({super.key, required this.allProducts, required this.cart});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void _increase(int id) {
    setState(() {
      widget.cart[id] = widget.cart[id]! + 1;
    });
  }

  void _decrease(int id) {
    setState(() {
      if (widget.cart[id]! > 1) {
        widget.cart[id] = widget.cart[id]! - 1;
      } else {
        widget.cart.remove(id);
      }
    });
  }

  void _remove(int id) {
    setState(() {
      widget.cart.remove(id);
    });
  }

  double _parsePrice(String? price) {
    if (price == null) return 0;
    return double.tryParse(price.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final cartProducts = widget.allProducts
        .where((product) => widget.cart.containsKey(product.id))
        .toList();

    final total = cartProducts.fold<double>(
      0,
      (sum, product) =>
          sum + _parsePrice(product.price) * widget.cart[product.id]!,
    );

    return Scaffold(
      backgroundColor: Color(0xFF161512),
      appBar: AppBar(
        title: Text("Cart"),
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
          child: cartProducts.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.shopping_bag_outlined,
                        size: 72,
                        color: Colors.grey.shade600,
                      ),
                      SizedBox(height: 16),
                      Text(
                        "Your cart is empty",
                        style: TextStyle(
                          color: Color(0xFFE8C4A8),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Products you add will appear here",
                        style: TextStyle(color: Colors.grey.shade500),
                      ),
                    ],
                  ),
                )
              : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.all(16),
                        itemCount: cartProducts.length,
                        itemBuilder: (context, index) {
                          final item = cartProducts[index];

                          return CartItemTile(
                            product: item,
                            quantity: widget.cart[item.id]!,
                            onIncrease: () => _increase(item.id!),
                            onDecrease: () => _decrease(item.id!),
                            onRemove: () => _remove(item.id!),
                          );
                        },
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Color(0xFF262421),
                        border: Border(
                          top: BorderSide(color: Color(0xFF3A3835)),
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Total",
                                style: TextStyle(
                                  color: Colors.grey.shade400,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                "\$${total.toStringAsFixed(2)}",
                                style: TextStyle(
                                  color: Color(0xFFE8C4A8),
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size.fromHeight(50),
                              backgroundColor: Color(0xFFD85000),
                              foregroundColor: Colors.white,
                            ),
                            child: Text(
                              "Checkout",
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
