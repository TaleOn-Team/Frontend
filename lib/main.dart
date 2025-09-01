// import 'package:flutter/material.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:hykaity/core/Helper_Functions/Routes.dart';
// import 'package:hykaity/core/Services/Shared-Prefrence_Singleton.dart';
// import 'package:hykaity/features/Splash/presentation/view/Splash_View.dart';
// import 'package:hykaity/generated/l10n.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Prefs.init();
//   runApp(const MyStory());
// }

// class MyStory extends StatelessWidget {
//   const MyStory({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       localizationsDelegates: [
//         S.delegate,
//         GlobalMaterialLocalizations.delegate,
//         GlobalWidgetsLocalizations.delegate,
//         GlobalCupertinoLocalizations.delegate,
//       ],
//       supportedLocales: S.delegate.supportedLocales,
//    home: SplashView(),
//       theme: ThemeData(
//         scaffoldBackgroundColor: Colors.white,
//       ),
//       locale: Locale('ar'),
//       debugShowCheckedModeBanner: false,
//       onGenerateRoute: onGeneratedRoute,
//       initialRoute: SplashView.routeName,
//     );
//   }
// }
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; 
import 'package:hykaity/core/Helper_Functions/Routes.dart';
import 'package:hykaity/core/Helper_Functions/bloc_observer.dart';
import 'package:hykaity/core/Services/Shared-Prefrence_Singleton.dart';
import 'package:hykaity/features/Auth/presentation/cubit/auth_cubit.dart';
import 'package:hykaity/features/Splash/presentation/view/Splash_View.dart';
import 'package:hykaity/generated/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Prefs.init();
  Bloc.observer = GlobalBlocObserver();

  runApp(const MyStory());
}

class MyStory extends StatelessWidget {
  const MyStory({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return BlocProvider(
          create: (context) => AuthCubit(Dio()),
          child: MaterialApp(
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            home: const SplashView(),
            theme: ThemeData(
              scaffoldBackgroundColor: Colors.white,
            ),
            locale: const Locale('ar'),
            debugShowCheckedModeBanner: false,
            onGenerateRoute: onGeneratedRoute,
            initialRoute: SplashView.routeName,
          ),
        );
      },
    );
  }
}
