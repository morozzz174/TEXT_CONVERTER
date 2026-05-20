import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SubscriptionProvider extends ChangeNotifier {
  final InAppPurchase _iap = InAppPurchase.instance;
  
  late SharedPreferences _prefs;
  
  bool _isPremium = false;
  bool _isLoading = true;
  String? _errorMessage;
  List<ProductDetails> _products = [];
  
  bool get isPremium => _isPremium;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<ProductDetails> get products => _products;
  
  // Product IDs - используй свои!
  static const String _monthlySubscriptionId = 'text_converter_monthly';
  static const String _yearlySubscriptionId = 'text_converter_yearly';

  SubscriptionProvider() {
    _init();
    // Слушаем обновления покупок
    _iap.purchaseStream.listen(_onPurchaseUpdate);
  }

  Future<void> _init() async {
    _isLoading = true;
    try {
      _prefs = await SharedPreferences.getInstance();
      
      // Проверяем сохраненный статус подписки
      _isPremium = _prefs.getBool('is_premium') ?? false;
      
      // Загружаем доступные продукты
      await _loadProducts();
      
      _errorMessage = null;
    } catch (e) {
      debugPrint('Ошибка инициализации: $e');
      _errorMessage = 'Ошибка инициализации: $e';
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> _loadProducts() async {
    try {
      final Set<String> ids = {_monthlySubscriptionId, _yearlySubscriptionId};
      final ProductDetailsResponse response = await _iap.queryProductDetails(ids);
      
      if (response.notFoundIDs.isNotEmpty) {
        debugPrint('Products not found: ${response.notFoundIDs}');
      }
      
      _products = response.productDetails;
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Ошибка загрузки подписок: $e';
      debugPrint(_errorMessage);
    }
    notifyListeners();
  }

  void _onPurchaseUpdate(List<PurchaseDetails> purchaseDetailsList) {
    for (final purchase in purchaseDetailsList) {
      if (purchase.status == PurchaseStatus.purchased || 
          purchase.status == PurchaseStatus.restored) {
        _isPremium = true;
        _prefs.setBool('is_premium', true);
        _errorMessage = null;
      }
      if (purchase.pendingCompletePurchase) {
        _iap.completePurchase(purchase);
      }
    }
    notifyListeners();
  }

  Future<void> purchaseSubscription(ProductDetails product) async {
    try {
      final PurchaseParam purchaseParam = PurchaseParam(
        productDetails: product,
      );
      
      await _iap.buyNonConsumable(purchaseParam: purchaseParam);
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Ошибка покупки: $e';
      debugPrint(_errorMessage);
    }
    notifyListeners();
  }

  Future<void> restorePurchases() async {
    try {
      await _iap.restorePurchases();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Ошибка восстановления: $e';
    }
    notifyListeners();
  }
}
