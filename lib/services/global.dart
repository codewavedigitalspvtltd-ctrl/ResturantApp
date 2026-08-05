import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:foodapp/controllers/auth.dart';
import 'package:foodapp/controllers/cart.dart';
import 'package:foodapp/controllers/rider_demo.dart';
import 'package:foodapp/controllers/search.dart';
import 'package:foodapp/models/user.dart';
import 'package:foodapp/page/home/custoemr/user_nav.dart';
import 'package:foodapp/page/home/resturant/resturant_nav.dart';
import 'package:foodapp/services/api.dart';
import 'package:foodapp/services/auth.dart';
import 'package:foodapp/services/firebase_storage.dart';
import 'package:foodapp/services/firestore.dart';
import 'package:foodapp/services/stripe.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

UserModel currentUser = UserModel();
bool currentOrderIsDelivery = true;

Future<void> onInit() async {
  // WidgetsFlutterBinding.ensureInitialized();

  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );

  // EasyLoading config
  EasyLoading.instance
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..toastPosition = EasyLoadingToastPosition.top
    ..dismissOnTap = false
    ..displayDuration = const Duration(seconds: 3);

  // Controllers and services
  Get.put(NavControllerD1());
  Get.put(NavControllerD());
  Get.put(AuthServices());
  Get.put(FireStorageServices());
  Get.put(FirestoreServices());
  Get.put(AuthController());
  Get.put(StripeServices());
  Get.find<StripeServices>().init();
  Get.put(CartController());
  Get.put(SearchFilterController());
  Get.put(RiderDemoController());
  FirestoreApi.init();

  await Get.find<AuthServices>().checkUser();

  if (currentUser.id != "") {
    currentUser =
        (await Get.find<FirestoreServices>().getUser(currentUser.id)) ??
            UserModel();
  }

  // UI config
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );
}

// String kGoogleApiKey = GetPlatform.isAndroid
//     ? "AIzaSyBuV7Q-c1yspAV4LpwKdUqssl4nCM0mSQs"
//     : "AIzaSyDLRt7r36ovJdIhsn4GeUV267P_taJaWpY";

String kGoogleApiKey = GetPlatform.isAndroid
    ? "AIzaSyBuV7Q-c1yspAV4LpwKdUqssl4nCM0mSQs"
    : "AIzaSyDLRt7r36ovJdIhsn4GeUV267P_taJaWpY";

Future<void> openMap(double lat, double lng) async {
  final Uri googleMapsUrl = Uri.parse(
    "https://www.google.com/maps/search/?api=1&query=$lat,$lng",
  );

  try {
    if (await canLaunchUrl(googleMapsUrl)) {
      await launchUrl(
        googleMapsUrl,
        mode: LaunchMode.externalApplication,
      );
    } else {
      EasyLoading.showError("Could not open maps");
    }
  } catch (e) {
    EasyLoading.showError("Failed to open map");
  }
}
