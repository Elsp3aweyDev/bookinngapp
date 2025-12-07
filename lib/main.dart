import 'package:bookingapp/core/blocs/on_boarding_cubit.dart';
import 'package:bookingapp/core/blocs/theme_Cubit/theme_cubit.dart';
import 'package:bookingapp/core/functions/on_generate_route.dart';
import 'package:bookingapp/core/utils/constants.dart';
import 'package:bookingapp/features/presentation/home/home_page.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Hive.initFlutter();
  var box = await Hive.openBox(ksettingsBox);
  // GetBooking(Dio()).getBookingDef();
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      saveLocale: true,
      // startLocale: Locale("ar"),
      child: BookApp(settingsBox: box),
    ),
  );
}

class BookApp extends StatelessWidget {
  final Box settingsBox;

  const BookApp({super.key, required this.settingsBox});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => OnBoardingCubit()),
        BlocProvider(create: (context) => OnBoardingPageCubit()),
        BlocProvider(create: (context) => ThemeCubit(settingsBox)),
      ],

      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            debugShowCheckedModeBanner: false,
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            themeMode: themeMode,
            home: const HomePage(),
            onGenerateRoute: onGenerateRoute,
          );
        },
      ),
    );
  }
}
