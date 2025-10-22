import 'dart:io';
import '../lib/portfolio/manager.dart';
import '../lib/utils/storage.dart';
import '../lib/utils/api_service.dart';
import '../lib/portfolio/models/stock.dart';

void main() async {
  final storage = Storage();
  final api = ApiService();
  final manager = PortfolioManager(storage: storage, api: api);

  await manager.load();

  bool running = true;
  print('=== Stock Portfolio Manager CLI ===');

  while (running) {
    print('''
Choose an action:
1. Add portfolio
2. Add stock to portfolio
3. Update stock prices
4. List portfolios
5. Exit
''');

    stdout.write('Choice: ');
    final choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        stdout.write('Portfolio name: ');
        final name = stdin.readLineSync()!;
        await manager.addPortfolio(name);
        break;

      case '2':
        stdout.write('Portfolio name: ');
        final portfolioName = stdin.readLineSync()!;
        stdout.write('Stock symbol: ');
        final symbol = stdin.readLineSync()!;
        stdout.write('Quantity: ');
        final qty = double.tryParse(stdin.readLineSync()!) ?? 0;
        await manager.addStock(
          portfolioName,
          Stock(symbol: symbol, quantity: qty),
        );
        break;

      case '3':
        print('Updating stock prices...');
        await manager.updatePrices();
        print('Prices updated.');
        break;

      case '4':
        manager.listPortfolios();
        break;

      case '5':
        running = false;
        print('Goodbye!');
        break;

      default:
        print('Invalid choice. Please select 1-5.');
    }
  }
}
