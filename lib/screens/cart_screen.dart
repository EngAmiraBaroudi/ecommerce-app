import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('My Cart', style: TextStyle(fontFamily: "myfont")),
        backgroundColor: Colors.white,
        foregroundColor: const Color.fromARGB(255, 74, 20, 140),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.person, color: const Color(0xFF4A148C)),
            onPressed: () => Get.toNamed('/profile'),
          ),
        ],
      ),
      body: Stack(
        children: [
          Container(color: Colors.white),
          Obx(() {
            if (cartController.cart.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_cart, size: 80, color: Colors.purple[200]),
                    SizedBox(height: 20),
                    Text(
                      'Your cart is empty',
                      style: TextStyle(fontSize: 18, color: Colors.purple[600], fontFamily: "myfont"),
                    ),
                  ],
                ),
              );
            }
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.all(16),
                    itemCount: cartController.cart.length,
                    itemBuilder: (context, index) {
                      var item = cartController.cart[index];
                      return Card(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: Padding(
                          padding: EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Image.network(item.product.image, width: 60),
                              SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.product.title,
                                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.purple[900], fontFamily: "myfont"),
                                      maxLines: 2,
                                    ),
                                    Text('\$${(item.product.price * item.quantity).toStringAsFixed(2)}', style: TextStyle(color: Colors.green[700])),
                                  ],
                                ),
                              ),
                              // === أزرار التحكم بالكمية و الحذف ===
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // زر الجمع
                                  IconButton(
                                    onPressed: () {
                                      cartController.updateQuantity(item, item.quantity + 1);
                                    },
                                    icon: Icon(Icons.add, size: 18, color: Colors.white),
                                    style: IconButton.styleFrom(
                                      backgroundColor: Colors.purple,
                                      shape: CircleBorder(),
                                    ),
                                  ),
                                  // العدد
                                  Container(
                                    width: 32,
                                    height: 32,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: Colors.purple[100],
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      '${item.quantity}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.purple[900],
                                        fontFamily: "myfont",
                                      ),
                                    ),
                                  ),
                                  // زر الطرح (يظهر فقط إذا الكمية > 1)
                                  if (item.quantity > 1)
                                    IconButton(
                                      onPressed: () {
                                        cartController.updateQuantity(item, item.quantity - 1);
                                      },
                                      icon: Icon(Icons.remove, size: 18, color: Colors.white),
                                      style: IconButton.styleFrom(
                                        backgroundColor: Colors.purple[300],
                                        shape: CircleBorder(),
                                      ),
                                    ),
                                  // زر الحذف (يظهر فقط إذا الكمية = 1 والمستخدم يضغط على الطرح)
                                  if (item.quantity == 1)
                                    IconButton(
                                      onPressed: () {
                                        cartController.removeFromCart(item);
                                      },
                                      icon: Icon(Icons.delete, size: 18, color: Colors.red[600]),
                                      tooltip: 'Remove item',
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ).animate().fadeIn().slideX(begin: 0.1);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.purple[50],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      'Total: \$${cartController.total.toStringAsFixed(2)}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple[900],
                        fontFamily: "myfont",
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}