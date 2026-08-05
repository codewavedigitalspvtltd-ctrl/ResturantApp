import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/rider_demo.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RiderDeliveryDetailPage extends StatelessWidget {
  const RiderDeliveryDetailPage({
    super.key,
    required this.delivery,
  });

  final RiderDelivery delivery;

  bool get _isCompleted => delivery.status == 'delivered';

  String _primaryButtonLabel(RiderDemoController controller) {
    if (_isCompleted) return 'Delivered';
    if (delivery.status == 'available') {
      return controller.isOnline && !controller.hasActiveDelivery
          ? 'Accept Delivery'
          : controller.hasActiveDelivery
              ? 'Finish Current Delivery First'
              : 'Go Online to Accept';
    }
    if (delivery.status == 'picked') return 'Mark Picked Up';
    if (delivery.status == 'on_the_way') return 'Mark Delivered';
    return 'Update Delivery';
  }

  VoidCallback? _primaryAction(RiderDemoController controller) {
    if (_isCompleted) return null;
    if (delivery.status == 'available') {
      if (!controller.isOnline || controller.hasActiveDelivery) return null;
      return () {
        controller.acceptDelivery(delivery);
      };
    }
    if (delivery.status == 'picked') {
      return () {
        controller.markPickedUp();
      };
    }
    if (delivery.status == 'on_the_way') {
      return () {
        controller.markDelivered();
      };
    }
    return null;
  }

  String _statusText() {
    if (delivery.status == 'available') return 'Ready to accept';
    if (delivery.status == 'picked') return 'Heading to restaurant';
    if (delivery.status == 'on_the_way') return 'Heading to customer';
    return 'Delivered';
  }

  Color _statusColor() {
    if (delivery.status == 'delivered') return const Color(0xff1B8A4B);
    if (delivery.status == 'available') return MyColors.primary;
    return const Color(0xff3454D1);
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RiderDemoController>(
      builder: (controller) {
        final primaryAction = _primaryAction(controller);

        return Scaffold(
          backgroundColor: Colors.white,
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
          floatingActionButton: gradientButton(
            _primaryButtonLabel(controller),
            font: 15,
            txtColor: Colors.white,
            ontap: primaryAction ?? () {},
            width: 90,
            height: 5.6,
            radius: BorderRadius.circular(16),
            isColor: true,
            isGrediant: false,
            clr: primaryAction == null ? Colors.grey.shade400 : MyColors.primary,
          ),
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leadingWidth: 14.w,
            leading: Padding(
              padding: const EdgeInsets.only(left: 17),
              child: onPress(
                ontap: () => Get.back(),
                child: Image.asset('assets/icons/back.png', height: 6.h),
              ),
            ),
            title: text_widget(
              'Delivery Details',
              fontSize: 19.6.sp,
              fontWeight: FontWeight.w600,
            ),
            centerTitle: true,
          ),
          body: SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 1.h),
                  Row(
                    children: [
                      text_widget(
                        delivery.id,
                        fontWeight: FontWeight.w700,
                        color: MyColors.primary,
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: _statusColor().withOpacity(0.12),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: text_widget(
                          _statusText(),
                          color: _statusColor(),
                          fontWeight: FontWeight.w700,
                          fontSize: 12.6.sp,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  _sectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionTitle('Customer Details'),
                        SizedBox(height: 1.2.h),
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 26,
                              backgroundColor: const Color(0xffFFF1E9),
                              child: Icon(
                                Icons.person_outline,
                                color: MyColors.primary,
                              ),
                            ),
                            SizedBox(width: 3.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  text_widget(
                                    delivery.customerName,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16.sp,
                                  ),
                                  SizedBox(height: 0.4.h),
                                  text_widget(
                                    delivery.customerPhone,
                                    color: const Color(0xff7B7B7B),
                                    fontSize: 13.3.sp,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 1.8.h),
                  _sectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionTitle('Delivery Address'),
                        SizedBox(height: 1.1.h),
                        text_widget(
                          delivery.address,
                          color: const Color(0xff6F6F6F),
                          fontSize: 13.7.sp,
                        ),
                        SizedBox(height: 1.8.h),
                        gradientButton(
                          'Open in Google Maps',
                          font: 15,
                          txtColor: Colors.white,
                          ontap: () => openMap(
                            delivery.latitude,
                            delivery.longitude,
                          ),
                          width: 100,
                          height: 5.4,
                          radius: BorderRadius.circular(14),
                          isColor: true,
                          isGrediant: false,
                          clr: const Color(0xff20252B),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 1.8.h),
                  _sectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionTitle('Trip Summary'),
                        SizedBox(height: 1.2.h),
                        _summaryRow('Restaurant', delivery.restaurantName),
                        _summaryRow(
                          'Distance',
                          '${delivery.distanceKm.toStringAsFixed(1)} km',
                        ),
                        _summaryRow(
                          'Payout',
                          '\$${delivery.amount.toStringAsFixed(2)}',
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 1.8.h),
                  _sectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionTitle('Order Items'),
                        SizedBox(height: 1.2.h),
                        ...delivery.items.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(top: 6),
                                  height: 8,
                                  width: 8,
                                  decoration: BoxDecoration(
                                    color: MyColors.primary,
                                    borderRadius: BorderRadius.circular(99),
                                  ),
                                ),
                                SizedBox(width: 3.w),
                                Expanded(
                                  child: text_widget(
                                    item,
                                    fontSize: 13.7.sp,
                                    color: const Color(0xff5F5F5F),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 12.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _sectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xffF1F1F1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _sectionTitle(String title) {
    return text_widget(
      title,
      fontWeight: FontWeight.w700,
      fontSize: 16.sp,
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: text_widget(
              label,
              color: const Color(0xff7A7A7A),
              fontSize: 13.4.sp,
            ),
          ),
          text_widget(
            value,
            fontWeight: FontWeight.w700,
            fontSize: 13.7.sp,
          ),
        ],
      ),
    );
  }
}
