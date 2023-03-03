import 'package:hive/hive.dart';
part 'discount_cards_model.g.dart';

@HiveType(typeId: 0)
class DiscountCardsModels {

  @HiveField(0)
  String nameCards;

  @HiveField(1)
  int numberCards;

  DiscountCardsModels({
    required this.nameCards,
    required this.numberCards,
  });
}