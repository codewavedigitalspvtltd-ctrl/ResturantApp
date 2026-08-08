import 'package:flutter/material.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 14.w,
        leading: Padding(
          padding: const EdgeInsets.only(left: 17.0),
          child: onPress(
            ontap: () {
              Get.back();
            },
            child: Image.asset("assets/icons/back.png", height: 6.h),
          ),
        ),
        title: text_widget(
          "Privacy & Terms",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 34),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              _PolicySection(
                title: 'Privacy Policy',
                body: 'Effective date: August 5, 2026\n\n'
                    'Snag A Meal collects only the information needed to provide food ordering, restaurant management, delivery, support, safety, and account services. This may include your name, email address, phone number, profile or restaurant photos, restaurant details, order details, delivery or pickup address, approximate location when you allow location access, reviews, support messages, payment method label, payment identifier, device information, and app activity needed for security and service operation.\n\n'
                    'Payment card details are processed by our payment provider and are not stored by Snag A Meal. Google Sign-In, Firebase, Stripe, and similar service providers may process data on our behalf to operate authentication, cloud storage, database, notifications, analytics, crash reporting, payments, fraud prevention, and support features.\n\n'
                    'We use data to create and secure accounts, show nearby restaurants and deals, place and manage orders, process payments, send order notifications, support users, prevent abuse, improve app reliability, and comply with legal obligations. We do not sell personal information.\n\n'
                    'You can update your profile in the app. You can delete your account from Profile > Delete Account. Account deletion removes your account profile and associated personal data from active records. Completed order, payment, payout, fraud-prevention, tax, accounting, or legal records may be retained only as required or permitted by law, and are minimized where possible.\n\n'
                    'You can revoke location permission in iOS Settings at any time. For privacy questions or data requests, contact support from the Contact Us screen.',
              ),
              _PolicySection(
                title: 'Terms of Use',
                body:
                    'By using Snag A Meal, you agree to use the app lawfully and to provide accurate account, restaurant, order, delivery, and payment information. You are responsible for activity on your account and for keeping your login information secure.\n\n'
                    'Customers are responsible for reviewing restaurant details, menu items, add-ons, prices, pickup or delivery information, and order totals before placing an order. Restaurants are responsible for keeping menu items, deals, prices, availability, preparation times, business information, and order status accurate.\n\n'
                    'Orders may be accepted, prepared, completed, cancelled, or refunded according to restaurant availability, payment-provider rules, and applicable law. Snag A Meal may restrict accounts, remove content, cancel transactions, or refuse service when needed for safety, fraud prevention, legal compliance, or misuse of the service.\n\n'
                    'You may not misuse the app, post unlawful or misleading content, interfere with service operation, attempt unauthorized access, or use restaurant, customer, or rider information outside the intended ordering workflow.\n\n'
                    'Snag A Meal is provided as available. To the fullest extent permitted by law, we are not liable for indirect, incidental, or consequential losses related to app availability, restaurant actions, delivery delays, incorrect restaurant content, or third-party payment services.',
              ),
              _PolicySection(
                title: 'Support',
                body:
                    'For order help, privacy questions, account deletion questions, restaurant onboarding, refunds, or technical support, use the Contact Us screen in the app or the support link provided on the App Store product page.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PolicySection extends StatelessWidget {
  final String title;
  final String body;

  const _PolicySection({
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: const Color(0xffFFB823),
              fontSize: 17.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 1.1.h),
          Text(
            body,
            style: TextStyle(
              color: const Color(0xff5F5F5F),
              fontSize: 14.2.sp,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}
