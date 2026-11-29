import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart' as fl;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app_utils/app_consts.dart';
import 'app_utils/app_routes.dart';
import 'app_utils/app_theme.dart';
import 'cubits/app_settings_cubit.dart';
import 'l10n/app_localizations.dart';
import 'screens/authentication/authentication_view_model.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AppSettingsCubit()),
        BlocProvider(create: (_) => AuthenticationViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppSettingsCubit, AppSettingsState>(
      builder: (context, settingsState) {
        return MaterialApp(
          title: AppConsts.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: settingsState.themeMode,
          locale: settingsState.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          // localizationsDelegates: AppLocalizations.localizationsDelegates, //todo: check for updates for flutter_localization
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            fl.GlobalWidgetsLocalizations.delegate,
          ],
          initialRoute: AppRoutes.mainApp,
          routes: AppRoutes.routes,
        );
      },
    );
  }
}
