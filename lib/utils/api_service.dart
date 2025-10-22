import 'dart:math';

class ApiService {
  // Mock method to fetch live stock price
  Future<double> fetchPrice(String symbol) async {
    await Future.delayed(Duration(milliseconds: 200));
    // Mock price between $10 and $500
    return 10 + Random().nextDouble() * 490;
  }
}
