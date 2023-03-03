import 'package:discount_cards/app/constant/color_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../data/model/discount_cards_model.dart';
import '../controllers/cards_controller.dart';
import 'components/style_form.dart';
import 'new_discount_cards_form.dart';
import 'package:barcode_widget/barcode_widget.dart';

class HomeView extends GetView<CardsController> {
  HomeView({Key? key}) : super(key: key);

  @override
  final controller = Get.find<CardsController>();
  var selectIndex = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.blueGrey[50],
        appBar: AppBar(
          backgroundColor: white,
          shadowColor: Colors.transparent,
          title: const Text('LOcards', style: TextStyle(color: dark_pink),),
          titleSpacing: 25.0,
          titleTextStyle: const TextStyle(
              color: white,
              fontSize: 25,
              fontWeight: FontWeight.w700,
              fontFamily: 'Silka'
          ),
        ),

        body: Container(
          decoration: const BoxDecoration(
              gradient:
              RadialGradient(
                radius: 0.75,
                focal: Alignment(0.7, -0.7),
                tileMode: TileMode.clamp,
                colors: <Color>[
                  pink,
                  dark_pink,
                  grey,
                  bgColor,
                  white,
                ],
                transform: GradientRotation(3.14/4),
              ),
          ),

          child: Column(
            children: <Widget>[
              Expanded(child: _buildListView()),
              NewDiscountCardsForm(),
            ],
          ),
        ),
      );

  Widget _buildListView() => ValueListenableBuilder(
        valueListenable: Hive.box(controller.dbName.string).listenable(),
        builder: (context, Box contactsBox, _) {
          controller.textTest.value =
              controller.getContactByIndex(selectIndex).nameCards;
          controller.numberCard.value =
              controller.getContactByIndex(selectIndex).numberCards;
          bool landScape = context.orientation != Orientation.landscape;

          return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  SizedBox(
                    height: 300,
                    width: double.infinity,
                    child: GridView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: contactsBox.length,
                      itemBuilder: (context, index) {
                        final discountCards =
                            controller.getContactByIndex(index);
                        return Obx(() => Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 6),
                              child: GestureDetector(
                                child: Container(
                                  decoration: BoxDecoration(
                                    boxShadow: boxShadow,
                                    color: white,
                                    borderRadius: onlyBorderRadius,
                                    border: Border.all(
                                        width: 2.0,
                                        color: controller.selectedColor.value ==
                                                index ? dark_pink.withOpacity(0.8) : white),
                                  ),
                                  child: Stack(children: [
                                    Positioned(
                                      left: 10,
                                      top: 10,
                                      child: SizedBox(
                                        width: 80,
                                        child: Text(
                                          discountCards.nameCards,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(fontFamily: 'Silka',
                                              color: dark_pink,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 10,
                                      top: 50,
                                      child: SizedBox(
                                          width: 100,
                                          child: Text(discountCards.numberCards
                                              .toString(), style: const TextStyle(fontFamily: 'Silka'),
                                          )),),
                                    Positioned(
                                      right: 0,
                                      top: 0,
                                      child: ElevatedButton(
                                        style: ButtonStyle(
                                          shadowColor:
                                              MaterialStateProperty.all(
                                                  bgColor),
                                          shape: MaterialStateProperty.all(const CircleBorder(side: BorderSide(
                                            width: 1.0,
                                            color: grey,),),),
                                          backgroundColor: MaterialStateProperty.all(white,),
                                        ),
                                        child: const Icon(
                                          Icons.edit, //изменить
                                          color: dark_pink,
                                        ),
                                        onPressed: () {
                                          selectedIndex(index);
                                          Get.defaultDialog(
                                              title: "loyalty card",
                                              backgroundColor: grey,
                                              titleStyle: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14),
                                              content: SingleChildScrollView(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: <Widget>[
                                                    renameFieldText(landScape),
                                                    rowOrColumn(landScape),
                                                    Row(mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        cancelOutlinedButton(),
                                                        const SizedBox(
                                                          width: 18,
                                                        ),
                                                        OutlinedButton(
                                                          style: outlineButtonStyleConfirm,
                                                          onPressed: () {
                                                            final DiscountCardsModels
                                                                newContact =
                                                                DiscountCardsModels(
                                                                    nameCards: controller
                                                                        .renameNameController
                                                                        .value
                                                                        .text,
                                                                    numberCards: discountCards.numberCards);
                                                            controller.updateCardByIndex(index, newContact);
                                                            Get.back();
                                                          },
                                                          child: const Text(
                                                            'Rename',
                                                            style: TextStyle(
                                                                color: Colors.white),
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              )
                                          );
                                        },
                                      ),
                                    ),
                                  ]),
                                ),
                                onLongPress: () {
                                  Get.defaultDialog(
                                    titlePadding: const EdgeInsets.all(12),
                                    barrierDismissible: false,
                                    title: "Remove discount card",
                                    middleText: '',
                                    backgroundColor: grey,
                                    titleStyle:
                                        const TextStyle(color: Colors.white),
                                    middleTextStyle:
                                        const TextStyle(color: Colors.white),
                                    radius: 30,
                                    actions: [

                                      cancelOutlinedButton(),  //cancel

                                      //remove
                                      OutlinedButton(
                                        style: outlineButtonStyleConfirm,
                                        onPressed: () {
                                          controller
                                              .deleteContactByIndex(index);
                                          selectIndex = 0;
                                          controller.selectedColor.value =
                                              selectIndex;
                                          Get.back();
                                        },
                                        child: const Text(
                                          'Remove',
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      )
                                    ],
                                  );
                                },
                                onTap: () {
                                  selectedIndex(index);
                                },
                              ),
                            )
                        );
                      },
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 200,
                              childAspectRatio: 2 / 2,
                              crossAxisSpacing: 2,
                              mainAxisSpacing: 2),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Container(
                    width: context.isLandscape? Get.width/2-24: Get.width - 24,
                    height: 200,
                    decoration: BoxDecoration(
                      boxShadow: boxShadow,
                      borderRadius: onlyBorderRadius,
                      color: Colors.white,
                      border: Border.all(width: 2, color: dark_pink),
                    ),
                    child: Obx(() => Stack(
                          children: [
                            Positioned(
                              left: (Get.width / 2) -
                                  controller.textTest.value.length * 5,
                              bottom: 10,
                              child: Text(controller.textTest.value,
                                style: const TextStyle(color: dark_pink, fontSize: 24),
                              ),
                            ),
                            Positioned(
                              right: 10,
                              top: 10,
                              child: Column(
                                children: [
                                  ElevatedButton(
                                    style: barQrCodeStyle(!controller.boolBarCode.value),
                                    onPressed: () {
                                      controller.boolBarCode.value = true;
                                    },
                                    child: const Icon(Icons.qr_code_2),
                                  ),
                                  RotatedBox(
                                    quarterTurns: 1,
                                    child: ElevatedButton(
                                      style: barQrCodeStyle(controller.boolBarCode.value),
                                      onPressed: () {
                                        controller.boolBarCode.value = false;
                                      },
                                      child: const Icon(
                                        Icons.line_weight,
                                        color: white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              left: 20,
                              top: 40,
                              child: Obx(() => BarcodeWidget(
                                barcode: controller.boolBarCode.value
                                    ? Barcode.aztec()
                                    : Barcode.code128(),
                                data: controller.numberCard.value.toString(),
                                errorBuilder: (context, _) => const Center(
                                    child: SizedBox(
                                        width: 200,
                                        child: Text(
                                          "code not read",
                                          softWrap: true,
                                        )
                                    )
                                ),
                              )),
                            ),
                          ],
                        )
                    ),
                  ),
                ],
              ),),);},);

  OutlinedButton cancelOutlinedButton() => OutlinedButton(
      style: outlineButtonStyle,
      onPressed: () {
        Get.back();
      },
      child: const Text('Cancel', style: TextStyle(color: white),),
    );

  renameFieldText(scapeLand) => SizedBox(
        width: scapeLand ? Get.width : Get.width / 2,
        child: TextFormField(
          controller: controller.renameNameController.value,
          autofocus: true,
          textInputAction: TextInputAction.next,
          style: const TextStyle(
            color: white,
          ),
          maxLines: 1,
          decoration: const InputDecoration(
            hintText: 'Name card',
            focusedBorder: outlineInputBorder,
            border: outlineInputBorder,
            hintStyle: TextStyle(
              color: white,
            ),
            prefixIcon: Icon(
              Icons.drive_file_rename_outline,
              color: white,
            ),
          ),
        ),
  );

  rowOrColumn(scapeLand) => Column(
    children: [
      sizedBox(scapeLand),
      scapeLand ? const Icon(Icons.arrow_downward) : const SizedBox(),
      sizedBox(scapeLand),
      scapeLand ? Text(controller.textTest.value) : const SizedBox(),
    ],
  );

  final outlineButtonStyle = OutlinedButton.styleFrom(
    shape: const StadiumBorder(),
    side: const BorderSide(width: 2, color: Colors.blueGrey),
  );

  final onlyBorderRadius = const BorderRadius.only(
      topLeft: Radius.circular(35),
      topRight: Radius.circular(30),
      bottomRight: Radius.circular(35),
      bottomLeft: Radius.circular(30)
  );

  final outlineButtonStyleConfirm = OutlinedButton.styleFrom(
    backgroundColor: Colors.blueGrey,
    shape: const StadiumBorder(),
  );

  barQrCodeStyle(boolColor) => ButtonStyle(
    shape: MaterialStateProperty.all(
      CircleBorder(side: BorderSide(width: 1.0, color: boolColor ? pink: dark_pink),
      ),
    ),
    backgroundColor: MaterialStateProperty.all(boolColor? lightbgColor: dark_pink),
  );

  sizedBox(insetsView) => SizedBox(
        height: insetsView ? 6 : 1,
  );

  void selectedIndex(int index) {
    controller.selectedColor.value = index;
    selectIndex = index;
    controller.textTest.value =
        controller.getContactByIndex(selectIndex).nameCards;
    controller.numberCard.value =
        controller.getContactByIndex(selectIndex).numberCards;
  }
}