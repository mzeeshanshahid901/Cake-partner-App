import 'package:cake_partner_app/src/core/common/widgets/custom_app_bar.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/modules/bakery/ordershistory/viewmodel/order_view_model.dart';
import 'package:cake_partner_app/src/modules/bakery/ordershistory/widgets/order_history_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
class PendingOrderHistoryContent extends StatefulWidget {
  const PendingOrderHistoryContent({super.key});

  @override
  State<PendingOrderHistoryContent> createState() => _PendingOrderHistoryContentState();
}

class _PendingOrderHistoryContentState extends State<PendingOrderHistoryContent> {
  final ScrollController _scrollController = ScrollController();

  bool _moreTapped = false;
  int _showMoreIndex = 3;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;

    // If scrolled to max end, hide all overlays
    if (currentScroll >= maxScroll) {
      setState(() {
        _moreTapped = false;
      });
    }

    // If scroll back to start, allow showing overlay again
    if (currentScroll < maxScroll && !_moreTapped) {
      setState(() {
        _showMoreIndex = 3; // reset to default
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final product = Provider.of<OrderProvider>(context).product;
    final images = product.imagePaths;
    const visibleCount = 4;
    final remaining = images.length - visibleCount;
     final provider = Provider.of<OrderProvider>(context,listen: false);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 20.h),
      child: SingleChildScrollView(
        child: OrderItemCard(
  orderId: '12345678',
  customerName: 'John Bhatti',
  addressTitle: 'Delivery',
  address: '201/0, Abc city, Near Def town, Province 400069',
  price: '1500',
  images: product.imagePaths,
  scrollController: _scrollController,
  moreTapped: _moreTapped,
  showMoreIndex: _showMoreIndex,
  action: Row(
    children: [
      Expanded(
        child: SizedBox(
          height: 32.h,
          child: ReusableButton(
            text: "Accept",
            onPressed: () {},
            backgroundColor: greenColor,
            textColor: whiteColor,
          ),
        ),
      ),
      SizedBox(width: 16.w),
      Expanded(
        child: SizedBox(
          height: 32.h,
          child: ReusableButton(
            text: "Reject",
            onPressed: () {
              provider.showRejectionReasonBottomSheet(context);
            },
            backgroundColor: redColor,
            textColor: whiteColor,
          ),
        ),
      ),
    ],
  ),

)
  ),
    );
  }
}

