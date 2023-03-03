import 'package:discount_cards/app/constant/color_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../data/model/discount_cards_model.dart';
import '../controllers/cards_controller.dart';
import 'components/style_form.dart';

class NewDiscountCardsForm extends StatelessWidget {
  NewDiscountCardsForm({Key? key}) : super(key: key);
  final controller = Get.find<CardsController>();

  @override
  Widget build(BuildContext context) => Container(
        width: 60,
        height: 35,
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.vertical(top: Radius.circular(30.0)),
            color: grey),
        child: IconButton(
          onPressed: () {
            showModalBottomSheet(
                backgroundColor: grey,
                elevation: 10,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(34.0),
                  ),
                ),
                clipBehavior: Clip.antiAliasWithSaveLayer,
                context: context,
                //constraints: BoxConstraints(maxWidth: Get.width - 20),
                builder: (context) {
                  bool viewInsets =
                      context.mediaQueryViewInsets == EdgeInsets.zero;
                  return Padding(
                    padding:
                        const EdgeInsets.only(left: 12, top: 12, right: 12),
                    child: Form(
                      child: context.orientation != Orientation.landscape
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                columnOrRow(viewInsets),
                                textFieldAndButton(viewInsets),
                              ],
                            )
                          : SizedBox(
                              width: Get.width - 20,
                              //height: 250,
                              child: Row(
                                children: <Widget>[
                                  columnOrRow(viewInsets),
                                  const SizedBox(
                                    width: 30,
                                  ),
                                  SizedBox(
                                    width: Get.width / 2,
                                    child: textFieldAndButton(viewInsets),
                                  )
                                ],
                              ),
                      ),
                    ),
                  );
                });
          },
          icon: const Icon(
            Icons.keyboard_arrow_up_outlined,
            color: Colors.white,
            size: 30,
          ),
        ),
      );

  textFieldAndButton(insetsView) => Column(
        children: [
          textFormField(),
          sizedBox(insetsView),
          Row(
            children: [
              ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(Colors.blueGrey),
                  shape: MaterialStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.add_card),
                    SizedBox(width: 16,),
                    Text('Add', style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
                onPressed: () {
                  if (controller.addNameController.value.text != '' ||
                      controller.addNumberController.value.text != '') {
                    final newDiscountCard = DiscountCardsModels(
                      nameCards: controller.addNameController.value.text,
                      numberCards:
                          int.parse(controller.addNumberController.value.text),
                    );
                    Get.snackbar(
                      'Discount card added',
                      'add card : ${newDiscountCard.nameCards} ${newDiscountCard.numberCards}',
                      snackPosition: SnackPosition.BOTTOM,
                      forwardAnimationCurve: Curves.elasticInOut,
                      reverseAnimationCurve: Curves.easeOut,);
                    controller.addContact(newDiscountCard);
                  }
                  else {
                    Get.snackbar('Discount card no added', "No added",
                    snackPosition: SnackPosition.BOTTOM,
                    forwardAnimationCurve: Curves.elasticInOut,
                    reverseAnimationCurve: Curves.easeOut,
                  );
                  Get.back();
                  }
                },
              ),
              const Expanded(child: SizedBox()),
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      controller.scanBarcode();
                    },
                    icon: const Icon(
                      Icons.line_weight,
                      color: Colors.white,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      controller.scanQrCode();
                    },
                    icon: const Icon(
                      Icons.qr_code_scanner_rounded,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      );

  columnOrRow(insetsView) => Column(children: [
        sizedBox(insetsView),
        const Icon(
          Icons.add_card,
          size: 30,
          color: Colors.white,
        ),
        sizedBox(insetsView),
        const SizedBox(
          width: 250,
          child: Text(
            'Add the name and number of your loyalty card',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
        sizedBox(insetsView),
      ]);

  sizedBox(insetsView) => SizedBox(
      height: insetsView ? 20 : 1,
    );

  textFormField() => Row(
        children: <Widget>[
          Expanded(
            child: TextFormField(
              controller: controller.addNameController.value,
              decoration: const InputDecoration(
                  border: outlineInputBorder,
                  focusedBorder: outlineInputBorder,
                  label: Icon(Icons.loyalty_outlined), hintText: 'Name'),
              keyboardType: TextInputType.text,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextFormField(
              controller: controller.addNumberController.value,
              decoration: const InputDecoration(
                border: outlineInputBorder,
                focusedBorder: outlineInputBorder,
                label: Icon(Icons.numbers),
                hintText: 'Number',
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [
                LengthLimitingTextInputFormatter(19),
              ],
            ),
          ),
        ],
  );
}