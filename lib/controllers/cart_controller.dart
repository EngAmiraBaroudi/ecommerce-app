import 'package:get/get.dart';
import '../models/cart_item.dart';
import '../services/cart_service.dart';


class CartController extends GetxController {
  final CartService _cartService = CartService();
  final List<CartItem> _cart = <CartItem>[].obs;

  List<CartItem> get cart => _cart;
  double get total => _cart.fold(0, (sum, item) => sum + (item.product.price * item.quantity));

  @override
  void onInit() {
    super.onInit();
    _loadCart();
  }

  Future<void> _loadCart() async {
    _cart.assignAll(await _cartService.loadCart());
  }

  void addToCart(CartItem item) {
    // تحقق إذا كان المنتج موجود مسبقاً
    var existing = _cart.firstWhereOrNull((element) => element.product.id == item.product.id);
    if (existing != null) {
      existing.quantity++;
    } else {
      _cart.add(item);
    }
    _saveCart();
    update(); 
  }

  void _saveCart() {
    _cartService.saveCart(_cart);
  }

  void clearCart() {
    _cart.clear(); 
    _cartService.clearCart(); 
    update();
  }

  // تعديل الكمية (لا يسمح بالنزول تحت 1)
    void updateQuantity(CartItem item, int newQuantity) {
      if (newQuantity < 1) return;
        final updatedCart = _cart.map((e) {
        if (e == item) {
          return CartItem(product: e.product, quantity: newQuantity);
        }
        return e;
      }).toList();

      _cart.assignAll(updatedCart); 
      _saveCart();
        }

    // حذف عنصر من السلة
    void removeFromCart(CartItem item) {
      _cart.remove(item);
      _saveCart();
      update();
    }
}