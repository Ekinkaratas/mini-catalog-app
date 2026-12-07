import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog_app/models/product_model.dart';
import 'package:mini_catalog_app/utils/show_message.dart';

class ProductDetailScreen extends StatefulWidget {
  final Data findProduct;
  final Map<int, int> cart;
  const new({super.key, required this.findProduct, required this.cart});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF161512),
      appBar: AppBar(
        title: Text("Back"),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      widget.findProduct.image!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xFF262421),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Color(0xFF3A3835)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.findProduct.name!,
                          style: TextStyle(
                            fontSize: 24,
                            color: Color(0xFFE8C4A8),
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          widget.findProduct.tagline!,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade400,
                            fontWeight: FontWeight.normal,
                          ),
                        ),

                        SizedBox(height: 16),

                        Text(
                          "Description",
                          style: TextStyle(
                            fontSize: 22,
                            color: Color(0xFFD85000),
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          widget.findProduct.description!,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade300,
                            height: 1.5,
                            fontWeight: FontWeight.normal,
                          ),
                          textAlign: TextAlign.justify,
                        ),

                        SizedBox(height: 16),

                        Text(
                          widget.findProduct.price!,
                          style: TextStyle(
                            fontSize: 28,
                            color: Color(0xFFE8C4A8),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 16),

                Padding(
                  padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        final id = widget.findProduct.id!;
                        widget.cart[id] = (widget.cart[id] ?? 0) + 1;
                      });

                      showMessage(
                        context,
                        "added to cart",
                        backgroundColor: Colors.green,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFD85000),
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "Buy Now",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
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
