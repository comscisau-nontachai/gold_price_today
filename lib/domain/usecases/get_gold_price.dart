import 'package:gold_price_today/data/repositories/gold_repository.dart';
import 'package:gold_price_today/domain/entities/gold_entity.dart';

class GetGoldPrice {
  final GoldRepository goldRepository;

  GetGoldPrice(this.goldRepository);

  Future<GoldEntity> execute() {
    return goldRepository.getGoldPrice();
  }
}
