import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_textfeild.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RejectionReasonBottomSheet extends StatefulWidget {
  const RejectionReasonBottomSheet({super.key});

  @override
  State<RejectionReasonBottomSheet> createState() =>
      _RejectionReasonBottomSheetState();
}

class _RejectionReasonBottomSheetState extends State<RejectionReasonBottomSheet>
    with SingleTickerProviderStateMixin {
  final TextEditingController controller = TextEditingController();
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    controller.dispose();
    super.dispose();
  }

 @override
Widget build(BuildContext context) {
  return ScaleTransition(
    scale: _animation,
    child: Align(
      alignment: Alignment.bottomCenter,
      child: Material(
        color: Colors.transparent,
        child: SafeArea(
          bottom: true,
          top: false,
          left: false,
          right: false,
          child: AnimatedPadding(
            duration: const Duration(milliseconds: 200),
            curve: Curves.decelerate,
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
              decoration: BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(35.r)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomTextField(
                    label: "Rejection Reason",
                    hintText: "Rejection reason is here...",
                    controller: controller,
                    keyboardType: TextInputType.text,
                    validator: (value) => null,
                  ),
                  SizedBox(height: 16.h),
                  ReusableButton(
                    text: "Send",
                    onPressed: () {
                      Navigator.of(context).pop(controller.text);
                    },
                    backgroundColor: yellowColor,
                    textColor: whiteColor,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

}
