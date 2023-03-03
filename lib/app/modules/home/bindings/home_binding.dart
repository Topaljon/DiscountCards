import 'package:get/get.dart';
import '../controllers/cards_controller.dart';

class HomeBinding extends Bindings {

  @override
  void dependencies() {
    Get.put(CardsController());
  }
}
