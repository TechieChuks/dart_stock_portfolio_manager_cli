import 'stock.dart';

class Portfolio {
  final String name;
  final List<Stock> stocks;

  Portfolio({required this.name, this.stocks = const []});

  double get totalValue => stocks.fold(0, (sum, s) => sum + s.value);

  Map<String, dynamic> toJson() => {
    'name': name,
    'stocks': stocks.map((s) => s.toJson()).toList(),
  };

  factory Portfolio.fromJson(Map<String, dynamic> json) => Portfolio(
    name: json['name'],
    stocks: (json['stocks'] as List<dynamic>)
        .map((s) => Stock.fromJson(s))
        .toList(),
  );
}
