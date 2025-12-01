import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:talabat/data/datasources/remote/FirebaseAuthdatasource.dart';
import 'package:talabat/data/repositories/Auth_repository_im.dart';
import 'package:talabat/presentation/cubits/AuthCubit/Auth_cubit.dart';
import 'package:talabat/presentation/cubits/MediaCubit/media_cubit.dart';
import 'package:talabat/presentation/pages/AccessLoaction.dart';
import 'package:talabat/presentation/pages/Locaion.dart';
import 'package:talabat/presentation/pages/Login/Forgot%20Password.dart';
import 'package:talabat/presentation/pages/Login/SignUp.dart';
import 'package:talabat/presentation/pages/Login/Verification.dart';
import 'package:talabat/presentation/pages/Login/login.dart';
import 'package:talabat/presentation/pages/OnboardingPages/Onboarding_01.dart';
import 'package:talabat/presentation/pages/OnboardingPages/Onboarding_02.dart';
import 'package:talabat/presentation/pages/OnboardingPages/Onboarding_03.dart';
import 'package:talabat/presentation/pages/OnboardingPages/Onboarding_04.dart';
import 'package:talabat/presentation/pages/splash_screens/splash1.dart';
import 'package:talabat/presentation/pages/splash_screens/splash2.dart';

import 'data/datasources/local/media_local_data_source.dart';
import 'data/datasources/location_local_data_source.dart';
import 'data/repositories/media_repository_impl.dart';
import 'domain/repositories/MediaRepository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  var data = FirebaseAuthdatasource();
  var repo = FirebaseAuthRepository(data);
  final BaseLocationLocalDataSource dataSource = LocationLocalDataSource();

  // ب. تجهيز الـ Bridge (الـ Repository Impl) وحقن الـ Data Source بداخله
  final BaseLocationRepository repository = LocationRepositoryImpl(dataSource);



  runApp(
    MultiBlocProvider(providers: [
      BlocProvider(create:(_) => LoginCubit(repo)),
      BlocProvider(create:(_) => LocationCubit(repository)),
    ], child: MyApp())
  );
}

class MyApp extends StatelessWidget {
  MyApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash1',
      routes: {
        '/splash1': (context) => splashscreen1(),
        '/splash2': (context) => SplashScreen2(),
        'Onboardingpage1': (context) => Onboarding1Screen(),
        'Onboardingpage2': (context) => Onboarding2Screen(),
        'Onboardingpage3': (context) => Onboarding3Screen(),
        'Onboardingpage4': (context) => Onboarding4Screen(),
        'LoginScreen': (context) => LoginScreen(),
        'ForgetPasswordScreen': (context) => ForgetPasswordpage(),
        'SignUPScreen': (context) => SignUppage(),
        'VerificationScreen': (context) => VerificationPage(),
        'AccessLocation':(context)=>SimpleRouteTrackingScreen(),
      },
    );
  }
}
