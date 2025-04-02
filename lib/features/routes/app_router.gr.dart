// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

abstract class _$AppRouter extends RootStackRouter {
  // ignore: unused_element
  _$AppRouter({super.navigatorKey});

  @override
  final Map<String, PageFactory> pagesMap = {
    LearningRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<LearningRouteArgs>(
          orElse: () => LearningRouteArgs(
                levelId: queryParams.optInt('levelID'),
                stageId: queryParams.optInt('stageID'),
              ));
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: LearningScreen(
          levelId: args.levelId,
          stageId: args.stageId,
          key: args.key,
        ),
      );
    },
    LevelsRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const LevelsScreen(),
      );
    },
    MainRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const MainScreen(),
      );
    },
    PlayingRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<PlayingRouteArgs>(
          orElse: () => PlayingRouteArgs(
                levelId: queryParams.optInt('levelID'),
                stageId: queryParams.optInt('stageID'),
              ));
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: PlayingScreen(
          levelId: args.levelId,
          stageId: args.stageId,
          key: args.key,
        ),
      );
    },
    QuestionRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<QuestionRouteArgs>(
          orElse: () => QuestionRouteArgs(
                levelId: queryParams.optInt('levelID'),
                stageId: queryParams.optInt('stageID'),
              ));
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: QuestionScreen(
          levelId: args.levelId,
          stageId: args.stageId,
          key: args.key,
        ),
      );
    },
    SignMotionRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const SignMotionScreen(),
      );
    },
    SplashRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const SplashScreen(),
      );
    },
    StageListRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<StageListRouteArgs>(
          orElse: () =>
              StageListRouteArgs(levelId: queryParams.optInt('levelID')));
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: StageListScreen(
          levelId: args.levelId,
          key: args.key,
        ),
      );
    },
    VideoCameraRoute.name: (routeData) {
      final args = routeData.argsAs<VideoCameraRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: VideoCameraScreen(
          questionEntity: args.questionEntity,
          key: args.key,
        ),
      );
    },
  };
}

/// generated route for
/// [LearningScreen]
class LearningRoute extends PageRouteInfo<LearningRouteArgs> {
  LearningRoute({
    int? levelId,
    int? stageId,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          LearningRoute.name,
          args: LearningRouteArgs(
            levelId: levelId,
            stageId: stageId,
            key: key,
          ),
          rawQueryParams: {
            'levelID': levelId,
            'stageID': stageId,
          },
          initialChildren: children,
        );

  static const String name = 'LearningRoute';

  static const PageInfo<LearningRouteArgs> page =
      PageInfo<LearningRouteArgs>(name);
}

class LearningRouteArgs {
  const LearningRouteArgs({
    this.levelId,
    this.stageId,
    this.key,
  });

  final int? levelId;

  final int? stageId;

  final Key? key;

  @override
  String toString() {
    return 'LearningRouteArgs{levelId: $levelId, stageId: $stageId, key: $key}';
  }
}

/// generated route for
/// [LevelsScreen]
class LevelsRoute extends PageRouteInfo<void> {
  const LevelsRoute({List<PageRouteInfo>? children})
      : super(
          LevelsRoute.name,
          initialChildren: children,
        );

  static const String name = 'LevelsRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [MainScreen]
class MainRoute extends PageRouteInfo<void> {
  const MainRoute({List<PageRouteInfo>? children})
      : super(
          MainRoute.name,
          initialChildren: children,
        );

  static const String name = 'MainRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [PlayingScreen]
class PlayingRoute extends PageRouteInfo<PlayingRouteArgs> {
  PlayingRoute({
    int? levelId,
    int? stageId,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          PlayingRoute.name,
          args: PlayingRouteArgs(
            levelId: levelId,
            stageId: stageId,
            key: key,
          ),
          rawQueryParams: {
            'levelID': levelId,
            'stageID': stageId,
          },
          initialChildren: children,
        );

  static const String name = 'PlayingRoute';

  static const PageInfo<PlayingRouteArgs> page =
      PageInfo<PlayingRouteArgs>(name);
}

class PlayingRouteArgs {
  const PlayingRouteArgs({
    this.levelId,
    this.stageId,
    this.key,
  });

  final int? levelId;

  final int? stageId;

  final Key? key;

  @override
  String toString() {
    return 'PlayingRouteArgs{levelId: $levelId, stageId: $stageId, key: $key}';
  }
}

/// generated route for
/// [QuestionScreen]
class QuestionRoute extends PageRouteInfo<QuestionRouteArgs> {
  QuestionRoute({
    int? levelId,
    int? stageId,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          QuestionRoute.name,
          args: QuestionRouteArgs(
            levelId: levelId,
            stageId: stageId,
            key: key,
          ),
          rawQueryParams: {
            'levelID': levelId,
            'stageID': stageId,
          },
          initialChildren: children,
        );

  static const String name = 'QuestionRoute';

  static const PageInfo<QuestionRouteArgs> page =
      PageInfo<QuestionRouteArgs>(name);
}

class QuestionRouteArgs {
  const QuestionRouteArgs({
    this.levelId,
    this.stageId,
    this.key,
  });

  final int? levelId;

  final int? stageId;

  final Key? key;

  @override
  String toString() {
    return 'QuestionRouteArgs{levelId: $levelId, stageId: $stageId, key: $key}';
  }
}

/// generated route for
/// [SignMotionScreen]
class SignMotionRoute extends PageRouteInfo<void> {
  const SignMotionRoute({List<PageRouteInfo>? children})
      : super(
          SignMotionRoute.name,
          initialChildren: children,
        );

  static const String name = 'SignMotionRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [SplashScreen]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
      : super(
          SplashRoute.name,
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [StageListScreen]
class StageListRoute extends PageRouteInfo<StageListRouteArgs> {
  StageListRoute({
    int? levelId,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          StageListRoute.name,
          args: StageListRouteArgs(
            levelId: levelId,
            key: key,
          ),
          rawQueryParams: {'levelID': levelId},
          initialChildren: children,
        );

  static const String name = 'StageListRoute';

  static const PageInfo<StageListRouteArgs> page =
      PageInfo<StageListRouteArgs>(name);
}

class StageListRouteArgs {
  const StageListRouteArgs({
    this.levelId,
    this.key,
  });

  final int? levelId;

  final Key? key;

  @override
  String toString() {
    return 'StageListRouteArgs{levelId: $levelId, key: $key}';
  }
}

/// generated route for
/// [VideoCameraScreen]
class VideoCameraRoute extends PageRouteInfo<VideoCameraRouteArgs> {
  VideoCameraRoute({
    required QuestionEntity questionEntity,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          VideoCameraRoute.name,
          args: VideoCameraRouteArgs(
            questionEntity: questionEntity,
            key: key,
          ),
          initialChildren: children,
        );

  static const String name = 'VideoCameraRoute';

  static const PageInfo<VideoCameraRouteArgs> page =
      PageInfo<VideoCameraRouteArgs>(name);
}

class VideoCameraRouteArgs {
  const VideoCameraRouteArgs({
    required this.questionEntity,
    this.key,
  });

  final QuestionEntity questionEntity;

  final Key? key;

  @override
  String toString() {
    return 'VideoCameraRouteArgs{questionEntity: $questionEntity, key: $key}';
  }
}
