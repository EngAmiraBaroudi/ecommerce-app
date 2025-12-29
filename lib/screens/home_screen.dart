import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart'; 
import '../models/product.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Product>> futureProducts;
  List<Product> allProducts = [];
  List<Product> filteredProducts = [];
  final TextEditingController _searchController = TextEditingController();
  String? selectedCategory;
  // قائمة التصنيفات
  List<String> categories = [];

  @override
  void initState() {
    super.initState();
    futureProducts = ApiService().getProducts();
    loadCategories();
  }

  void updateFilteredProducts() {
    String searchText = _searchController.text.toLowerCase();
    filteredProducts = allProducts.where((product) {
      bool matchesSearch = product.title.toLowerCase().contains(searchText);
      bool matchesCategory = selectedCategory == null || product.category == selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  Future<void> loadCategories() async {
    try {
      categories = await ApiService().getCategories();
      if (mounted) setState(() {});
    } catch (e) {
      // تجاهل خطأ التصنيفات إن وجد
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // === شريط العنوان ===
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.purple[900],
        elevation: 0,
        title: TextField(
          controller: _searchController,
          style: TextStyle(color: Colors.purple[900], fontFamily: "myfont"),
          decoration: InputDecoration(
            hintText: 'Search...',
            hintStyle: TextStyle(color: Colors.purple[400], fontFamily: "myfont"),
            border: InputBorder.none,
          ),
          onChanged: (value) {
            setState(() {
              updateFilteredProducts(); 
            });
          },
        ).animate().scale(duration: 300.ms),
        actions: [
          // زر السلة
          IconButton(
            icon: Icon(Icons.shopping_cart, color: Colors.purple[900]),
            onPressed: () {
              Get.toNamed('/cart');
            },
          ),
          // زر الملف الشخصي 
          IconButton(
            icon: Icon(Icons.person, color: Colors.purple[900]),
            onPressed: () {
              Get.toNamed('/profile');
            },
          ),
        ],
      ),

      body: Stack(
        children: [
          Container(color: Colors.white),

          // المحتوى الرئيسي
          FutureBuilder<List<Product>>(
            future: futureProducts,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (snapshot.hasData) {
                if (allProducts.isEmpty) {
                  allProducts = snapshot.data!;
                  filteredProducts = List.from(allProducts);
                }

                List<Widget> children = [];

                // شريط التصنيفات 
                if (categories.isNotEmpty) {
                  children.add(
                    Container(
                      height: 40,
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          // زر "All" 
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4),
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                backgroundColor: selectedCategory == null ? Colors.purple[200] : Colors.purple[50],
                                foregroundColor: Colors.purple[900],
                                side: BorderSide(color: Colors.purple[200]!),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              ),
                              onPressed: () {
                                setState(() {
                                  selectedCategory = null; 
                                  updateFilteredProducts();
                                });
                              },
                              child: Text('All', style: TextStyle(fontFamily: "myfont")),
                            ),
                          ),
                          // باقي التصنيفات
                          ...categories.map((category) {
                            return Padding(
                              padding: EdgeInsets.symmetric(horizontal: 4),
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: selectedCategory == category ? Colors.purple[200] : Colors.purple[50],
                                  foregroundColor: Colors.purple[900],
                                  side: BorderSide(color: Colors.purple[200]!),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                ),
                                onPressed: () {
                                  setState(() {
                                    selectedCategory = category;
                                    updateFilteredProducts();
                                  });
                                },
                                child: Text(category, style: TextStyle(fontFamily: "myfont")),
                              ),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                  );
                  children.add(SizedBox(height: 16));
                }

                // شبكة المنتجات
                children.add(Expanded(
                  child: GridView.builder(
                    padding: EdgeInsets.all(12),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      var product = filteredProducts[index];
                      return GestureDetector(
                        onTap: () {
                          // تمرير المنتج كـ argument 
                          Get.toNamed('/product_detail', arguments: product);
                        },
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 2,
                          child: Padding(
                            padding: EdgeInsets.all(8),
                            child: Column(
                              children: [
                                Expanded(
                                  child: Image.network(
                                    product.image,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  product.title,
                                  maxLines: 2,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.purple[900],
                                    fontFamily: "myfont",
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  '\$${product.price}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.green[700],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 300.ms)
                          .slideY(begin: 0.3, curve: Curves.easeOut);
                    },
                  ),
                ));

                return Padding(
                  padding: EdgeInsets.only(top: 16),
                  child: Column(children: children),
                );
              } else {
                return Center(child: Text('Data not loaded'));
              }
            },
          ),
        ],
      ),
    );
  }
}