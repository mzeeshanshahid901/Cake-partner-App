import 'package:cake_partner_app/src/core/common/widgets/custom_app_bar.dart';
import 'package:cake_partner_app/src/core/common/widgets/custom_button.dart';
import 'package:cake_partner_app/src/core/contsants/colors.dart';
import 'package:cake_partner_app/src/modules/bakery/ordershistory/viewmodel/order_view_model.dart';
import 'package:cake_partner_app/src/modules/bakery/ordershistory/widgets/order_history_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class RiderCompletedOrderHistoryContent extends StatefulWidget {
  const RiderCompletedOrderHistoryContent({super.key});

  @override
  State<RiderCompletedOrderHistoryContent> createState() =>
      _RiderCompletedOrderHistoryContentState();
}

class _RiderCompletedOrderHistoryContentState
    extends State<RiderCompletedOrderHistoryContent> {
  bool _moreTapped = false;
  int _showMoreIndex = 3;



  @override
  Widget build(BuildContext context) {
    final product = Provider.of<OrderProvider>(context).product;
    final images = product.imagePaths;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 20.h),
      child: AnimationLimiter(
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          physics: BouncingScrollPhysics(),
                          itemCount: 4,
                          itemBuilder: (context, index) {
                           

                            return AnimationConfiguration.staggeredList(
                              position: index,
                              duration: const Duration(milliseconds: 500),
                              child: SlideAnimation(
                                verticalOffset: 50.0,
                                child: FadeInAnimation(
                                  child: Padding(
                                    padding:  EdgeInsets.only(bottom: 18.h),
                                    child: OrderItemCard(
                                      allRadius: true,
                                      orderId: '12345678',
                                      customerName: 'John Bhatti',
                                      addressTitle: 'Delivery',
                                      address: '201/0, Abc city, Near Def town, Province 400069',
                                      price: '1500',
                                      images: product.imagePaths,
                                      scrollController: ScrollController(),
                                      moreTapped: _moreTapped,
                                      showMoreIndex: _showMoreIndex,
                                      action: SizedBox(height: 1,)
                                    
                                    ),
                                  )   ),
                              ),
                            );
                          },
                        ),
                      ),
    );
  }
}
