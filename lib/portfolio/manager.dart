import 'models/portfolio.dart';
import 'models/stock.dart';
import '../utils/storage.dart';
import '../utils/api_service.dart';

class PortfolioManager {
  final Storage storage;
  final ApiService api;
  List<Portfolio> _portfolios = [];

  PortfolioManager({required this.storage, required this.api});

  Future<void> load() async {
    _portfolios = await storage.loadPortfolios();
  }

  Future<void> save() async {
    await storage.savePortfolios(_portfolios);
  }

  List<Portfolio> get portfolios => _portfolios;

  Future<void> addPortfolio(String name) async {
    if (_portfolios.any((p) => p.name == name)) {
      print('Portfolio $name already exists.');
      return;
    }
    _portfolios.add(Portfolio(name: name));
    await save();
    print('Portfolio $name added.');
  }

  Future<void> addStock(String portfolioName, Stock stock) async {
    try {
      final portfolio = _portfolios.firstWhere((p) => p.name == portfolioName);
      portfolio.stocks.add(stock);
      await save();
      print('${stock.symbol} added to $portfolioName.');
    } catch (e) {
      print('Portfolio not found.');
    }
  }

  Future<void> updatePrices() async {
    for (var portfolio in _portfolios) {
      for (var stock in portfolio.stocks) {
        stock.price = await api.fetchPrice(stock.symbol);
      }
    }
    await save();
  }

  void listPortfolios() {
    if (_portfolios.isEmpty) {
      print('No portfolios available.');
      return;
    }

    for (var p in _portfolios) {
      print(
        'Portfolio: ${p.name}, Total Value: \$${p.totalValue.toStringAsFixed(2)}',
      );
      for (var s in p.stocks) {
        print(
          '  ${s.symbol} - Qty: ${s.quantity}, Price: \$${s.price.toStringAsFixed(2)}, Value: \$${s.value.toStringAsFixed(2)}',
        );
      }
    }
  }
}
