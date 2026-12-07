import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog_app/models/product_model.dart';

class ProductCardTile extends StatefulWidget {
  final Data findProduct;
  const new({super.key, required this.findProduct});

  @override
  State<ProductCardTile> createState() => _ProductCardTileState();
}

class _ProductCardTileState extends State<ProductCardTile> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: Colors.black26,
            offset: Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.vertical(
                top: Radius.circular(12),
              ),
              child: Image.network(
                widget.findProduct.image!,
                width: double.infinity,
                fit: BoxFit.fill,
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  widget.findProduct.name!,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                Text(
                  widget.findProduct.description!,
                  style: TextStyle(overflow: TextOverflow.ellipsis),
                ),

                Text(
                  widget.findProduct.price!,
                  style: TextStyle(
                    color: Colors.blue.shade800,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
