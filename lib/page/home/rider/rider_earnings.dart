import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/rider_demo.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RiderEarningsPage extends StatelessWidget {
  const RiderEarningsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RiderDemoController>(
      builder: (controller) => Scaffold(
        backgroundColor: const Color(0xffFFF8F2),
        appBar: AppBar(
          backgroundColor: const Color(0xffFFF8F2),
          surfaceTintColor: const Color(0xffFFF8F2),
          elevation: 0,
          title: const Text(
            'Earnings',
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
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xff20252B),
                      const Color(0xff20252B).withOpacity(0.86),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Available payout',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.78),
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: 0.8.h),
                    Text(
                      '\$${controller.weekEarnings.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 1.2.h),
                    Text(
                      'Track your completed trips and payout activity here.',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 2.2.h),
              Row(
                children: [
                  Expanded(
                    child: _summaryCard(
                      title: 'Today',
                      value: '\$${controller.todayEarnings.toStringAsFixed(2)}',
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: _summaryCard(
                      title: 'Trips',
                      value: '${controller.completedTrips}',
                    ),
                  ),
                ],
              ),
              SizedBox(height: 1.4.h),
              _summaryCard(
                title: 'Restaurant',
                value: controller.assignedRestaurantName,
                isWide: true,
              ),
              SizedBox(height: 2.2.h),
              Text(
                'Recent payout activity',
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 1.2.h),
              ...controller.completedDeliveries.map(
                (delivery) => Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 46,
                        width: 46,
                        decoration: BoxDecoration(
                          color: const Color(0xffFFF1E9),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          Icons.payments_outlined,
                          color: MyColors.primary,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              delivery.customerName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 0.4.h),
                            Text(
                              '${delivery.id} • ${delivery.items.join(', ')}',
                              style: TextStyle(
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '+\$${delivery.amount.toStringAsFixed(2)}',
                        style: TextStyle(
                          color: MyColors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _summaryCard({
    required String title,
    required String value,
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
          SizedBox(height: 0.7.h),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: isWide ? 18.sp : 21.sp,
            ),
          ),
        ],
      ),
    );
  }
}
