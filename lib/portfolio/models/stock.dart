class Stock {
  final String symbol;
  final double quantity;
  double price;

  Stock({required this.symbol, required this.quantity, this.price = 0.0});

  double get value => quantity * price;

  Map<String, dynamic> toJson() => {
    'symbol': symbol,
    'quantity': quantity,
    'price': price,
  };

  factory Stock.fromJson(Map<String, dynamic> json) => Stock(
    symbol: json['symbol'],
    quantity: json['quantity'],
    price: json['price'],
  );
}
