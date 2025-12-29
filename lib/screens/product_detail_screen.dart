import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/product.dart';
import '../controllers/cart_controller.dart';
import '../models/cart_item.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({Key? key, required this.product}) : super(key: key);

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int selectedQuantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product.title, style: TextStyle(fontFamily: "myfont")),
        backgroundColor: Colors.white,
        foregroundColor: Colors.purple[900],
        elevation: 0,
      ),
      body: Stack(
        children: [
          Container(color: Colors.white),
          // === التمرير ===
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(widget.product.image, height: 200, fit: BoxFit.contain),
                SizedBox(height: 16),
                Text(
                  widget.product.title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    fontFamily: "myfont",
                    color: Colors.purple[900],
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '\$${widget.product.price}',
                  style: TextStyle(fontSize: 18, color: Colors.green[700]),
                ),
                SizedBox(height: 16),
                Text(
                  widget.product.description,
                  style: TextStyle(fontFamily: "myfont"),
                ),

                // === أزرار التحكم بالكمية ===
                SizedBox(height: 24), 
                Text(
                  'Quantity:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.purple[900],
                    fontFamily: "myfont",
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                        if (selectedQuantity > 1) {
                          setState(() {
                            selectedQuantity--;
                          });
                        }
                      },
                      icon: Icon(Icons.remove, size: 18, color: Colors.white),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.purple[300],
                        shape: CircleBorder(),
                      ),
                    ),
                    Container(
                      width: 36,
                      height: 36,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.purple[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '$selectedQuantity',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.purple[900],
                          fontFamily: "myfont",
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          selectedQuantity++;
                        });
                      },
                      icon: Icon(Icons.add, size: 18, color: Colors.white),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.purple,
                        shape: CircleBorder(),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24),

                // === زر الإضافة للسلة ===
                ElevatedButton(
                  onPressed: () {
                    final cartController = Get.find<CartController>();
                    cartController.addToCart(
                      CartItem(product: widget.product, quantity: selectedQuantity),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Added $selectedQuantity item(s) to cart!'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    padding: EdgeInsets.symmetric(horizontal: 24,vertical: 16,),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(27),
                    ),
                  ),
                  child: Text(
                    'Add to Cart',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontFamily: "myfont",
                    ),
                  ),
                ),
                SizedBox(height: 22),
              ],
            ),
          ),
        ],
      ),
    );
  }
}