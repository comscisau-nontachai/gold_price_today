import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gold_price_today/data/datasource/gold_remote_datasource.dart';
import 'package:gold_price_today/data/models/currency_convert_model.dart';
import 'package:gold_price_today/data/models/gold_price_model.dart';
import 'package:gold_price_today/data/models/gold_spot_model.dart';
import 'package:gold_price_today/data/repositories/gold_repository.dart';
import 'package:gold_price_today/domain/entities/gold_entity.dart';
import 'package:gold_price_today/domain/usecases/get_gold_price_usecase.dart';
import 'package:http/http.dart' as http;

/* final goldPriceProvider = FutureProvider<GoldEntity>((ref) async {
  final remoteDateSource = GoldRemoteDatasource(client: http.Client());
  final repository = GoldRepository(remoteDateSource);
  final usecase = GetGoldPrice(repository);
  return usecase.execute();
}); */




// http client provider
final httpClientProvider = Provider((ref) => http.Client());

// datasource provider
final goldRemoteDataSourceProvider = Provider((ref) {
  final client = ref.watch(httpClientProvider);
  return GoldRemoteDatasource(client: client);
});


// repository provider
final goldRepositoryProvider = Provider((ref) {
  final dataSource = ref.watch(goldRemoteDataSourceProvider);
  return GoldRepository(dataSource);
});


// ใช้ FutureProvider เดิมได้เลย!
final goldPriceLastedProvider = FutureProvider<GoldPriceModel>((ref) async {
  final repo = ref.watch(goldRepositoryProvider);
  return await repo.getLatestGoldPrice();
});


//Combine Provider
final currencyDataProvider = FutureProvider<CurrencyDataModel>((ref) async{
  final repo = ref.watch(goldRepositoryProvider);
  final xau = await repo.getXAU();
  final thb = await repo.getTHB();

  return CurrencyDataModel(currencyConvertModel: thb, goldSpotModel: xau);
});
