import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gold_price_today/data/datasource/gold_remote_datasource.dart';
import 'package:gold_price_today/data/repositories/gold_repository.dart';
import 'package:gold_price_today/domain/entities/gold_entity.dart';
import 'package:gold_price_today/domain/usecases/get_gold_price.dart';
import 'package:http/http.dart' as http;

final goldPriceProvider = FutureProvider<GoldEntity>((ref) async {
  final remoteDateSource = GoldRemoteDatasource(client: http.Client());
  final repository = GoldRepository(remoteDateSource);
  final usecase = GetGoldPrice(repository);
  return usecase.execute();
});
