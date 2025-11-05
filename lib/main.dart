import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:ai_native/l10n/app_localizations.dart';
import 'blocs/product/product_bloc.dart';
import 'blocs/order/order_bloc.dart';
import 'di/injector.dart';
import 'repositories/product_repository.dart';
import 'repositories/ai_repository.dart';
import 'screens/home_screen.dart';
import 'utils/env_error_overlay.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock screen orientation to portrait mode
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Load environment variables
  String? envError;
  try {
    const envFile = String.fromEnvironment('ENV_FILE', defaultValue: '.env');
    await dotenv.load(fileName: envFile);
  } catch (e) {
    envError = e.toString();
    debugPrint('Error loading environment file: $e');
  }

  // Setup dependency injection
  setupDI();

  runApp(MyApp(envLoadError: envError));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.envLoadError});

  final String? envLoadError;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => ProductBloc(
              getIt<IProductRepository>(),
            ),
          ),
          BlocProvider(
            create: (context) => OrderBloc(
              getIt<IAIRepository>(),
            ),
          ),
        ],
        child: MaterialApp(
        title: 'AI Product Manager',
        debugShowCheckedModeBanner: false,
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('pl'),
          Locale('en'),
        ],
        locale: const Locale('pl'),
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
        ),
        darkTheme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
        ),
        themeMode: ThemeMode.system,
          home: EnvErrorOverlay(
            errorMessage: envLoadError,
            child: const HomeScreen(),
          ),
        ),
      );
  }
}
