import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../../../data/model/discount_cards_model.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';

class CardsController extends GetxController {

  final RxString dbName = 'discountcards'.obs;
  final RxList _discountcards = [].obs;
  final RxInt selectedColor = 0.obs;
  RxString textTest = ''.obs;
  RxInt numberCard = 00000001.obs;
  RxBool boolBarCode = true.obs;
  String scanBarcodeRes = 'Unknown';

  final Rx<TextEditingController> _addNameController = TextEditingController().obs;
  final Rx<TextEditingController> _addNumberController = TextEditingController().obs;

  final Rx<TextEditingController> _renameNameController = TextEditingController().obs;

  @override
  onInit() {
    addDefaultContacts();
    getContacts();
    super.onInit();
  }

  Future scanBarcode() async {
    String barCodeScan;
    try {
      barCodeScan = await FlutterBarcodeScanner.scanBarcode(
          '#ff6666', 'Cancel', true, ScanMode.BARCODE);
      if (barCodeScan!='-1') {
        Get.snackbar("Barcode", "Barcose $barCodeScan", snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.grey, colorText: Colors.white);
      }
      else{
        Get.snackbar("Barcode", "Canceled");
      }
    } on PlatformException {
      barCodeScan = 'Failed to get platform version.';
    }
    //if (!mounted) return;
    scanBarcodeRes=barCodeScan;
  }

  Future scanQrCode() async {
    String qrCodeScan;
    try {
      qrCodeScan = await FlutterBarcodeScanner.scanBarcode(
          '#ff0111', 'Cancel', false, ScanMode.QR);
      if (qrCodeScan!='-1') {
        Get.snackbar("Barcode", "Barcose $qrCodeScan", snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.grey, colorText: Colors.white);
      }
    } on PlatformException {
      qrCodeScan = 'Failed to get platform version.';
    }
    //if (!mounted) return;
    scanBarcodeRes=qrCodeScan;
  }


  RxList get contacts => _discountcards;
  Rx<TextEditingController> get addNameController => _addNameController;
  Rx<TextEditingController> get addNumberController => _addNumberController;
  Rx<TextEditingController> get renameNameController => _renameNameController;

  void addDefaultContacts() {
    final contactsBox = Hive.box(dbName.value);
    if (contactsBox.isEmpty) {
      // these are initial default contacts
      addContact(DiscountCardsModels(nameCards: 'discount card', numberCards: 0987654321));
    }
  }

  void cleanForm() {
    _addNameController.value.clear();
    _addNumberController.value.clear();

  }

  void cleanRenameForm(){
    _renameNameController.value.clear();
  }

  void addContact(DiscountCardsModels discountcardsmodel) {
    final contactsBox = Hive.box(dbName.value);
    contactsBox.add(discountcardsmodel);
    cleanForm();
    // ignore: avoid_print
    print('add contact : ${discountcardsmodel.nameCards} ${discountcardsmodel.numberCards}');
  }

  getContactByIndex(int index) {
    final contactsBox = Hive.box(dbName.value);
    return contactsBox.getAt(index) as DiscountCardsModels;
  }

  deleteContactByIndex(int index) {
    final contactsBox = Hive.box(dbName.value);
    contactsBox.deleteAt(index);
  }

  updateCardByIndex(int index, DiscountCardsModels discountcardsmodel) {
    final contactsBox = Hive.box(dbName.value);
    contactsBox.putAt(index, discountcardsmodel);
    cleanRenameForm();
  }

  Future getContacts() async {
    Box box;
    // Getting contacts
    try {
      box = Hive.box(dbName.value);
    } catch (error) {
      box = await Hive.openBox(dbName.value);
      // ignore: avoid_print
      print(error);
    }

    var allContacts = box.get(dbName.value);
    if (allContacts != null) _discountcards.value = allContacts;
  }
}