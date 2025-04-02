import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sign_lang_game/features/levels/bloc/levels_bloc.dart';
import 'package:sign_lang_game/features/main/presentation/bloc/main_bloc.dart';

import '../../../../config/theme.dart';
import '../../../features/gaming/bloc/gaming_bloc.dart';
import '../../../features/routes/app_router.dart';
import '../../../../../injection_container.dart' as di;

class GameApp extends StatefulWidget {

  const GameApp({super.key});
  @override
  State<GameApp> createState() => GameAppState();
}

class GameAppState extends State<GameApp> {

  var appRouter = AppRouter();

  @override
  Widget build(BuildContext context)  {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => di.locator<MainBloc>()),
          BlocProvider(create: (_) => di.locator<LevelsBloc>()),
          BlocProvider(create: (_) => di.locator<GamingBloc>()),
        ],
        child: MyApp()
    );
  }
}


class MyApp extends StatelessWidget {

  MyApp({super.key});

  final appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainBloc, MainState>(
      builder: (context, state) {
        return
          MaterialApp.router(
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            // locale:  const Locale('ar', 'SA'),
            // locale:  const Locale('en', 'US'),
            debugShowCheckedModeBanner: false,
            title: 'Sign Game',
            theme: AppTheme.themeData(context),
            routerDelegate: appRouter.delegate(),
            routeInformationParser: appRouter.defaultRouteParser(),
            routeInformationProvider: appRouter.routeInfoProvider(),
            // routerConfig: _appRouter.config( ),

          );
      },
    );
  }
}
