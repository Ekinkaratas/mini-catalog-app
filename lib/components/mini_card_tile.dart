import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog_app/models/product_model.dart';

class CartItemTile extends StatelessWidget {
  final Data product;
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onRemove;

  const new({
    super.key,
    required this.product,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFF262421),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFF3A3835)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              product.image!,
              width: 64,
              height: 64,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name!,
                  style: TextStyle(
                    color: Color(0xFFE8C4A8),
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
                Text(
                  product.price!,
                  style: TextStyle(color: Colors.grey.shade400),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onDecrease,
            color: Colors.grey.shade400,
            icon: Icon(Icons.remove_circle_outline),
          ),
          Text(
            "$quantity",
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
          IconButton(
            onPressed: onIncrease,
            color: Color(0xFFD85000),
            icon: Icon(Icons.add_circle_outline),
          ),
          IconButton(
            onPressed: onRemove,
            color: Colors.red,
            icon: Icon(Icons.delete_outline),
          ),
        ],
      ),
    );
  }
}
