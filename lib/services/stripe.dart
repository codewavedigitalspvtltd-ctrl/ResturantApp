import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:foodapp/config/colors.dart';

class StripeServices {
  init() async {
    Stripe.publishableKey =
        'pk_test_51SZWbgBNNJVjBGoEvcD0yDsqTbskJOesBEvQrTMNznWsko4MHyjrFYHtLVXVdmfYRygJbS4WzICuhJnqHes6L2WB00AweV0QHx';
    Stripe.merchantIdentifier = const String.fromEnvironment(
      'STRIPE_MERCHANT_ID',
      defaultValue: 'merchant.com.appcrew.snagameal',
    );
    await Stripe.instance.applySettings();
  }

  Future<String> paymentSheet(
    BuildContext context,
    String email,
    double amount,
  ) async {
    try {
      // 1. create payment intent on the server
      EasyLoading.show();
      final response = await Dio().post(
        'https://us-central1-collabio-a09d6.cloudfunctions.net/stripePaymentIntentRequest',
        data: {'email': email, 'amount': (amount * 100).toInt()},
      );

      //2. initialize the payment sheet
      EasyLoading.dismiss();
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: response.data['paymentIntent'],
          merchantDisplayName: 'Snag a Meal',
          customerId: response.data['customer'],
          allowsDelayedPaymentMethods: true,
          applePay: const PaymentSheetApplePay(
            merchantCountryCode: 'US',
          ),
          googlePay: const PaymentSheetGooglePay(
            merchantCountryCode: 'US',
            testEnv: true,
          ),
          appearance: PaymentSheetAppearance(
            colors: PaymentSheetAppearanceColors(
              placeholderText: Colors.black,
              secondaryText: Colors.black,
              componentBackground: Colors.white,
              primaryText: Colors.black,
              background: Colors.white,
              primary: MyColors.primary,
              componentText: Colors.black,
            ),
          ),
          customerEphemeralKeySecret: response.data['ephemeralKey'],
        ),
      );
      await Stripe.instance.presentPaymentSheet();
      return response.data['paymentId'] ?? "";
    } catch (e) {
      EasyLoading.dismiss();
      print(e);
    }
    return '';
  }
}
