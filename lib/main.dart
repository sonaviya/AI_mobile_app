import 'dart:async';
import 'dart:ui';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';
import 'package:ir_mobile_app/routes.dart';
import 'package:ir_mobile_app/shared_preferences/preference_key.dart';
import 'package:ir_mobile_app/shared_preferences/preference_manager.dart';
import 'package:ir_mobile_app/splash_screen.dart';
import 'package:ir_mobile_app/view/on_boarding/login_screen.dart';
import 'package:ir_mobile_app/view/onboarding/on_boarding_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PreferencesManager.getInstance();
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  runApp(const ProviderScope(child: MyApp())
      );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.

  @override
  Widget build(BuildContext context, ref) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return const ParentApp();
      },
    );
  }
}

class ParentApp extends StatefulWidget {
  const ParentApp({super.key});

  @override
  State<StatefulWidget> createState() => _ParentAppState();
}

class _ParentAppState extends State<ParentApp> with WidgetsBindingObserver {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey();
  bool isFirstTime = false;
  Map<String, dynamic>? loginData;
  bool isLoading =
      true; // To show a loading indicator while data is being fetched

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    // await Future.delayed(const Duration(seconds: 1));
    isFirstTime = PreferencesManager.getBool(PreferenceKey.isFirstTime, false);
    loginData = await PreferencesManager.getLoginData(PreferenceKey.loginModel);

    setState(() {
      isLoading = false; // Ensure the state updates after data is loaded
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    if (isLoading) {
      return const GetMaterialApp(
        home: Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    Widget homeScreen;
    if (!isFirstTime && loginData == null) {
      homeScreen = const OnboardingScreen();
    } else if (loginData != null) {
      homeScreen = const SplashScreen();
    } else {
      // Default to login screen
      homeScreen = const LoginScreen();
    }

    return GetMaterialApp(
      // useInheritedMediaQuery: true,
      // locale: DevicePreview.locale(context),
      // builder: DevicePreview.appBuilder,
      navigatorKey: navigatorKey,
      theme: ThemeData(
        useMaterial3: false,
        fontFamily: 'PlusJakartaSans',
      ),
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: {
          PointerDeviceKind.mouse,
          PointerDeviceKind.touch,
          PointerDeviceKind.stylus,
          PointerDeviceKind.unknown,
        },
      ),
      title: "IR",
      debugShowCheckedModeBanner: false,
      home: homeScreen,
      routes: getRoutes(),
    );
  }
}
