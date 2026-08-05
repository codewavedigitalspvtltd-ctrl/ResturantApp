import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/rider_demo.dart';
import 'package:foodapp/page/home/rider/rider_delivery_detail.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RiderDeliveriesPage extends StatelessWidget {
  const RiderDeliveriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RiderDemoController>(
      builder: (controller) => Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          elevation: 0,
          title: const Text(
            'Deliveries',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 120),
            children: [
              _sectionTitle('Active delivery'),
              SizedBox(height: 1.2.h),
              if (controller.activeDelivery != null)
                _deliveryTile(
                  controller.activeDelivery!,
                  accent: const Color(0xffEAF8EF),
                  tag: controller.activeDelivery!.status == 'picked'
                      ? 'Heading to restaurant'
                      : 'Heading to customer',
                )
              else
                _emptyBlock('No active delivery right now.'),
              SizedBox(height: 2.2.h),
              _sectionTitle('Available'),
              SizedBox(height: 1.2.h),
              if (controller.availableDeliveries.isEmpty)
                _emptyBlock('No new delivery requests available.')
              else
                ...controller.availableDeliveries.map(
                  (delivery) => _deliveryTile(
                    delivery,
                    accent: const Color(0xffFFF1E9),
                    tag: 'Ready to accept',
                  ),
                ),
              SizedBox(height: 2.2.h),
              _sectionTitle('Completed'),
              SizedBox(height: 1.2.h),
              if (controller.completedDeliveries.isEmpty)
                _emptyBlock('Completed deliveries will appear here.')
              else
                ...controller.completedDeliveries.map(
                  (delivery) => _deliveryTile(
                    delivery,
                    accent: const Color(0xffF4F4F4),
                    tag: 'Delivered',
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 17.sp,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _deliveryTile(
    RiderDelivery delivery, {
    required Color accent,
    required String tag,
  }) {
    return InkWell(
      onTap: () {
        Get.to(() => RiderDeliveryDetailPage(delivery: delivery));
      },
      borderRadius: BorderRadius.circular(22),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xffF1F1F1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: accent,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    tag,
                    style: TextStyle(
                      color: MyColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  delivery.id,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 1.2.h),
            Text(
              delivery.customerName,
              style: TextStyle(
                fontSize: 17.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 0.5.h),
            Text(
              delivery.address,
              style: TextStyle(
                color: Colors.grey.shade700,
              ),
            ),
            SizedBox(height: 0.6.h),
            Text(
              delivery.customerPhone,
              style: TextStyle(
                color: Colors.grey.shade700,
              ),
            ),
            SizedBox(height: 0.9.h),
            Text(
              '${delivery.restaurantName} • ${delivery.items.join(', ')}',
              style: TextStyle(
                color: Colors.grey.shade700,
              ),
            ),
            SizedBox(height: 1.1.h),
            Row(
              children: [
                _chip('${delivery.distanceKm.toStringAsFixed(1)} km'),
                SizedBox(width: 2.w),
                _chip('\$${delivery.amount.toStringAsFixed(2)}'),
                const Spacer(),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: Colors.grey.shade500,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xffF6F6F6),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _emptyBlock(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xffFBFBFB),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xffF2F2F2)),
      ),
      child: Text(
        message,
        style: TextStyle(
          color: Colors.grey.shade700,
        ),
      ),
    );
  }
}
