import 'package:gold_price_today/data/datasource/gold_remote_datasource.dart';
import 'package:gold_price_today/data/models/currency_convert_model.dart';
import 'package:gold_price_today/data/models/gold_price_model.dart';
import 'package:gold_price_today/data/models/gold_spot_model.dart';
import 'package:gold_price_today/domain/entities/gold_entity.dart';

class GoldRepository {
  final GoldRemoteDatasource goldRemoteDatasource;

  GoldRepository(this.goldRemoteDatasource);

  Future<GoldEntity> getGoldPrice() {
    return goldRemoteDatasource.fetchGoldPrice();
  }

  Future<GoldPriceModel> getLatestGoldPrice() {
    return goldRemoteDatasource.fetchLastetGoldPrice();
  }

  Future<GoldSpotModel> getXAU(){
    return goldRemoteDatasource.fetchXAU();
  }

  Future<CurrencyConvertModel> getTHB(){
    return goldRemoteDatasource.fetchTHB();
  }
}
