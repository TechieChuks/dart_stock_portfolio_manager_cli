import 'dart:io';
import 'dart:convert';
import '../portfolio/models/portfolio.dart';

class Storage {
  final String filePath;

  Storage({this.filePath = 'data/portfolios.json'});

  Future<void> savePortfolios(List<Portfolio> portfolios) async {
    final file = File(filePath);
    if (!await file.exists()) await file.create(recursive: true);
    final data = portfolios.map((p) => p.toJson()).toList();
    await file.writeAsString(jsonEncode(data));
  }

  Future<List<Portfolio>> loadPortfolios() async {
    final file = File(filePath);
    if (!await file.exists()) return [];
    final content = await file.readAsString();
    if (content.isEmpty) return [];
    final List<dynamic> data = jsonDecode(content);
    return data.map((p) => Portfolio.fromJson(p)).toList();
  }
}
