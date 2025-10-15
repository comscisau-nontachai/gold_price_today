import 'package:gold_price_today/data/datasource/gold_remote_datasource.dart';
import 'package:gold_price_today/domain/entities/gold_entity.dart';

class GoldRepository {
  final GoldRemoteDatasource goldRemoteDatasource;

  GoldRepository(this.goldRemoteDatasource);

  Future<GoldEntity> getGoldPrice() {
    return goldRemoteDatasource.fetchGoldPrice();
  }
}
