import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_lang_game/features/gaming/bloc/gaming_bloc.dart';
import 'package:sign_lang_game/features/levels/bloc/levels_bloc.dart';

import 'core/data/db/database.dart';
import 'features/main/presentation/bloc/main_bloc.dart';


final locator = GetIt.instance;
Future<void> init() async {

  final sharedPreferences = await SharedPreferences.getInstance();
  locator.registerLazySingleton(() => sharedPreferences);

  AppDatabase db = AppDatabase.instance();
  locator.registerLazySingleton(() => db);




  //
  locator.registerLazySingleton(    () => MainBloc(    ), );

  locator.registerLazySingleton(() => LevelsBloc(database: locator(),));
  locator.registerLazySingleton(() => GamingBloc(database: locator(),));



}
