import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import '../../core/data/entities/questions.dart';
import '../gaming/views/learning/learning_screen.dart';
import '../gaming/views/playing/playingScrn/playing_screen.dart';
import '../gaming/views/playing/questionsWithOp/question_screen.dart';
import '../gaming/views/playing/signMotionScrn/screen/sign_motion_screen.dart';
import '../gaming/views/playing/signMotionScrn/screen/video_camera_screen.dart';
import '../levels/views/levelsScreen/screen/levels_screen.dart';
import '../levels/views/stagesScreen/screen/stages_screen.dart';
import '../main/presentation/views/mainScreen/main_screen.dart';
import '../main/presentation/views/splash/screens/splash_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends _$AppRouter {

  AppRouter();
  @override
  List<AutoRoute> get routes => <AutoRoute>[

    CustomRoute(
      initial: true,
      path: '/splash',
      page: SplashRoute.page,
      keepHistory: false,
      durationInMilliseconds: 0,
      reverseDurationInMilliseconds: 1,
      transitionsBuilder: TransitionsBuilders.fadeIn,

    ),

    CustomRoute(
      initial: false,
      path: '/main',
      page: MainRoute.page,
      keepHistory: false,
      durationInMilliseconds: 0,
      reverseDurationInMilliseconds: 1,
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),

    CustomRoute(
      initial: false,
      path: '/levels',
      page: LevelsRoute.page,
      keepHistory: true,
      durationInMilliseconds: 0,
      reverseDurationInMilliseconds: 1,
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),

    CustomRoute(
      initial: false,
      path: '/stages',
      page: StageListRoute.page,
      keepHistory: true,
      durationInMilliseconds: 500,
      reverseDurationInMilliseconds: 500,
      transitionsBuilder: TransitionsBuilders.zoomIn,
    ),

    CustomRoute(
      initial: false,
      path: '/playing',
      page: PlayingRoute.page,
      keepHistory: true,
      durationInMilliseconds: 500,
      reverseDurationInMilliseconds: 500,
      transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      barrierDismissible: false,

    ),

    CustomRoute(
      initial: false,
      path: '/learn',
      page: LearningRoute.page,
      keepHistory: false,
      barrierDismissible: false,
      durationInMilliseconds: 700,
      reverseDurationInMilliseconds: 500,
      transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    ),

    CustomRoute(
      initial: false,
      path: '/signMotion',
      page: SignMotionRoute.page,
      keepHistory: true,
      barrierDismissible: false,
      durationInMilliseconds: 700,
      reverseDurationInMilliseconds: 500,
      transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
    ),

    CustomRoute(
      initial: false,
      path: '/videoCamera',
      page: VideoCameraRoute.page,
      keepHistory: true,
      barrierDismissible: false,
      durationInMilliseconds: 500,
      reverseDurationInMilliseconds: 500,
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),

    CustomRoute(
      initial: false,
      path: '/question',
      page: QuestionRoute.page,
      keepHistory: true,
      durationInMilliseconds: 500,
      reverseDurationInMilliseconds: 500,
      transitionsBuilder: TransitionsBuilders.slideRightWithFade,
    ),

  ];
}
