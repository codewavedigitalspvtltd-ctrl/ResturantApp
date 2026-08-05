import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/rider_demo.dart';
import 'package:foodapp/page/home/rider/rider_delivery_detail.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RiderHomePage extends StatelessWidget {
  const RiderHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RiderDemoController>(
      builder: (controller) => Scaffold(
        backgroundColor: const Color(0xffFFF8F2),
        appBar: AppBar(
          backgroundColor: const Color(0xffFFF8F2),
          elevation: 0,
          surfaceTintColor: const Color(0xffFFF8F2),
          title: const Text(
            'Rider Dashboard',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 18),
              child: Row(
                children: [
                  Text(
                    controller.isOnline ? 'Online' : 'Offline',
                    style: TextStyle(
                      color: controller.isOnline
                          ? const Color(0xff1B8A4B)
                          : Colors.grey.shade600,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Switch(
                    value: controller.isOnline,
                    activeColor: MyColors.primary,
                    onChanged: controller.toggleOnline,
                  ),
                ],
              ),
            )
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        MyColors.primary,
                        MyColors.primary.withOpacity(0.78),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Assigned restaurant',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.85),
                          fontSize: 15.sp,
                        ),
                      ),
                      SizedBox(height: 0.8.h),
                      Text(
                        controller.assignedRestaurantName,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 1.2.h),
                      Text(
                        controller.isOnline
                            ? 'You are live and ready to accept deliveries.'
                            : 'Turn your shift online to receive new delivery requests.',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.92),
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2.2.h),
                Row(
                  children: [
                    Expanded(
                      child: _statCard(
                        title: 'Active Trip',
                        value: controller.hasActiveDelivery ? '1' : '0',
                        subtitle: 'In progress',
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: _statCard(
                        title: 'Completed',
                        value: '${controller.completedTrips}',
                        subtitle: 'Trips today',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.4.h),
                _statCard(
                  title: 'Today Earnings',
                  value: '\$${controller.todayEarnings.toStringAsFixed(2)}',
                  subtitle: 'Updated from completed trips',
                  isWide: true,
                ),
                SizedBox(height: 2.4.h),
                Text(
                  'Current delivery',
                  style: TextStyle(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 1.4.h),
                if (controller.activeDelivery != null)
                  _activeDeliveryCard(controller)
                else
                  _emptyState(
                    title: 'No delivery in progress',
                    subtitle:
                        'Accept one of the available requests below to start riding.',
                  ),
                SizedBox(height: 2.4.h),
                Text(
                  'Available requests',
                  style: TextStyle(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 1.4.h),
                if (controller.availableDeliveries.isEmpty)
                  _emptyState(
                    title: 'No pending requests',
                    subtitle: 'New delivery requests will appear here.',
                  )
                else
                  ...controller.availableDeliveries
                      .map((delivery) => _availableCard(controller, delivery)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _statCard({
    required String title,
    required String value,
    required String subtitle,
    bool isWide = false,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 14.sp,
            ),
          ),
          SizedBox(height: 0.6.h),
          Text(
            value,
            style: TextStyle(
              color: Colors.black,
              fontSize: isWide ? 22.sp : 20.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 0.4.h),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 13.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _activeDeliveryCard(RiderDemoController controller) {
    final delivery = controller.activeDelivery!;
    final nextAction = delivery.status == 'picked'
        ? 'Mark Picked Up'
        : delivery.status == 'on_the_way'
            ? 'Mark Delivered'
            : 'Completed';

    return InkWell(
      onTap: () => Get.to(() => RiderDeliveryDetailPage(delivery: delivery)),
      borderRadius: BorderRadius.circular(22),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _deliveryHeader(delivery, const Color(0xffEAF8EF), 'Active'),
            SizedBox(height: 1.2.h),
            Text(
              delivery.customerName,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 0.6.h),
            Text(
              delivery.address,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 13.8.sp,
              ),
            ),
            SizedBox(height: 0.6.h),
            Text(
              delivery.customerPhone,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 13.4.sp,
              ),
            ),
            SizedBox(height: 1.2.h),
            Text(
              delivery.items.join(', '),
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 13.5.sp,
              ),
            ),
            SizedBox(height: 1.6.h),
            Row(
              children: [
                _metaChip('${delivery.distanceKm.toStringAsFixed(1)} km'),
                SizedBox(width: 2.w),
                _metaChip('\$${delivery.amount.toStringAsFixed(2)}'),
                SizedBox(width: 2.w),
                _metaChip(
                  delivery.status == 'picked' ? 'To Restaurant' : 'To Customer',
                ),
              ],
            ),
            SizedBox(height: 2.h),
            gradientButton(
              nextAction,
              font: 15,
              txtColor: Colors.white,
              ontap: () {
                if (delivery.status == 'picked') {
                  controller.markPickedUp();
                } else if (delivery.status == 'on_the_way') {
                  controller.markDelivered();
                }
              },
              width: 100,
              height: 5.5,
              radius: BorderRadius.circular(16),
              isColor: true,
              isGrediant: false,
              clr: MyColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _availableCard(RiderDemoController controller, RiderDelivery delivery) {
    return InkWell(
      onTap: () => Get.to(() => RiderDeliveryDetailPage(delivery: delivery)),
      borderRadius: BorderRadius.circular(22),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _deliveryHeader(delivery, const Color(0xffFFF1E9), 'New'),
            SizedBox(height: 1.1.h),
            Text(
              delivery.customerName,
              style: TextStyle(
                fontSize: 17.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 0.6.h),
            Text(
              delivery.address,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 13.6.sp,
              ),
            ),
            SizedBox(height: 0.6.h),
            Text(
              delivery.customerPhone,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 13.2.sp,
              ),
            ),
            SizedBox(height: 1.1.h),
            Text(
              delivery.items.join(', '),
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 13.2.sp,
              ),
            ),
            SizedBox(height: 1.5.h),
            Row(
              children: [
                _metaChip('${delivery.distanceKm.toStringAsFixed(1)} km'),
                SizedBox(width: 2.w),
                _metaChip('\$${delivery.amount.toStringAsFixed(2)}'),
              ],
            ),
            SizedBox(height: 1.8.h),
            gradientButton(
              controller.isOnline && !controller.hasActiveDelivery
                  ? 'Accept Delivery'
                  : controller.hasActiveDelivery
                      ? 'Finish Current Delivery First'
                      : 'Go Online to Accept',
              font: 15,
              txtColor: Colors.white,
              ontap: controller.isOnline && !controller.hasActiveDelivery
                  ? () => controller.acceptDelivery(delivery)
                  : () {},
              width: 100,
              height: 5.5,
              radius: BorderRadius.circular(16),
              isColor: true,
              isGrediant: false,
              clr: controller.isOnline && !controller.hasActiveDelivery
                  ? MyColors.primary
                  : Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }

  Widget _deliveryHeader(
    RiderDelivery delivery,
    Color bgColor,
    String label,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: MyColors.primary,
              fontWeight: FontWeight.w700,
              fontSize: 12.8.sp,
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
    );
  }

  Widget _metaChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xffF5F5F5),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.grey.shade800,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _emptyState({
    required String title,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Icon(
            Icons.delivery_dining_outlined,
            size: 32,
            color: Colors.grey.shade500,
          ),
          SizedBox(height: 1.1.h),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 0.6.h),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
