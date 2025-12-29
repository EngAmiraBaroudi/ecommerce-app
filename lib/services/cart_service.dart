import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_item.dart';
import 'dart:convert'; 

/// حفظ وإدارة سلة المشتريات في الذاكرة المحلية
class CartService {
  ///  لحفظ بيانات السلة في الذاكرة
  static const String CART_KEY = 'cart_items';

  /// حذف كامل بيانات السلة من الذاكرة
  Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(CART_KEY); 
  }

  /// حفظ قائمة السلة في الذاكرة المحلية
  Future<void> saveCart(List<CartItem> cart) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> cartJson = cart.map((item) => jsonEncode(item.toMap())).toList();
    await prefs.setStringList(CART_KEY, cartJson);
  }

  /// تحميل السلة من الذاكرة عند فتح التطبيق
  Future<List<CartItem>> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? cartJson = prefs.getStringList(CART_KEY);
    if (cartJson == null) return [];
    return cartJson.map((item) => CartItem.fromMap(jsonDecode(item))).toList();

  }
}