import 'package:flutter/material.dart';

// class BankDetailsProvider extends ChangeNotifier {
//   final TextEditingController bankNameController = TextEditingController();
//   final TextEditingController ibanController = TextEditingController();
//   final TextEditingController branchCodeController = TextEditingController();
//    final formKeyBank = GlobalKey<FormState>();
//    bool _isFormFilled = false;
//   bool get isFormFilled => _isFormFilled;


//      void _validateForm() {
//     final filled = bankNameController.text.isNotEmpty &&
//         ibanController.text.isNotEmpty &&
//         branchCodeController.text.isNotEmpty;

//     if (filled != _isFormFilled) {
//       _isFormFilled = filled;
//       notifyListeners();
//     }
//   }
//   @override
//   void dispose() {
//     bankNameController.dispose();
//     ibanController.dispose();
//     branchCodeController.dispose();
//     super.dispose();
//   }
// }
class BankDetailsProvider extends ChangeNotifier {
  final TextEditingController bankNameController = TextEditingController();
  final TextEditingController ibanController = TextEditingController();
  final TextEditingController branchCodeController = TextEditingController();
  final formKeyBank = GlobalKey<FormState>();

  bool _isFormFilled = false;
  bool get isFormFilled => _isFormFilled;

  BankDetailsProvider() {
    bankNameController.addListener(_validateForm);
    ibanController.addListener(_validateForm);
    branchCodeController.addListener(_validateForm);
  }

  void _validateForm() {
    final filled = bankNameController.text.isNotEmpty &&
        ibanController.text.isNotEmpty &&
        branchCodeController.text.isNotEmpty;

    if (filled != _isFormFilled) {
      _isFormFilled = filled;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    bankNameController.dispose();
    ibanController.dispose();
    branchCodeController.dispose();
    super.dispose();
  }
}
