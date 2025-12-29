import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';
import '../services/user_service.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _getInitials(String name) {
  if (name.trim().isEmpty) return "??";
  final parts = name.trim().split(' ');
  if (parts.length >= 2) {
    return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
  } else {
    return '${parts[0][0]}'.toUpperCase();
  }
}
  String userName = "Loading...";
  String userEmail = "";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final userService = UserService();
    final user = await userService.loadUser();
    if (mounted) {
      setState(() {
        userName = user['name'] ?? 'Guest';
        userEmail = user['email'] ?? '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('My Profile', style: TextStyle(fontFamily: "myfont")),
        backgroundColor: Colors.white,
        foregroundColor: Colors.purple[900],
        elevation: 0,
      ),
      body: Stack(
        children: [
          Container(color: Colors.white),
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  // === الصورة الشخصية ===
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.purple[100],
                    child: Text(
                      _getInitials(userName), 
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple[800],
                        fontFamily: "myfont",
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  // === الاسم ===
                  Text(
                    userName,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple[900],
                      fontFamily: "myfont",
                    ),
                  ),
                  SizedBox(height: 8),

                  // === البريد الإلكتروني ===
                  Text(
                    userEmail,
                    style: TextStyle(
                      color: Colors.purple[600],
                      fontFamily: "myfont",
                    ),
                  ),
                  SizedBox(height: 30),

                  // === معلومات السلة ===
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.purple[50],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Shopping Cart Summary',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.purple[900],
                            fontFamily: "myfont",
                          ),
                        ),
                        SizedBox(height: 10),
                        Obx(
                          () => Text(
                            'Items in cart: ${cartController.cart.length}',
                            style: TextStyle(color: Colors.purple[800]),
                          ),
                        ),
                        Obx(
                          () => Text(
                            'Total: \$${cartController.total.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green[700],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),

                  // === زر تسجيل الخروج ===
                  ElevatedButton(
                    onPressed: () async {
                      final userService = UserService();
                      await userService.clearUser();

                      final cartController = Get.find<CartController>();
                      cartController.clearCart();
                      
                      Get.offAllNamed('/welcome');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(27),
                      ),
                    ),
                    child: Text(
                      'Log Out',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "myfont",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            left: 0,
            top: 0,
            child: Image.asset('assets/images/main_top.png', width: 111),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Image.asset('assets/images/main_bottom.png', width: 111),
          ),
        ],
      ),
    );
  }
}