part of 'levels_bloc.dart';

sealed class LevelsState extends Equatable {
  @override
  List<Object> get props => [];
}

final class LevelsInitial extends LevelsState {}


final class LevelsLoadedFromDb extends LevelsState {
  final List<LevelEntity> lvlList;

  LevelsLoadedFromDb({required this.lvlList});
  @override
  List<Object> get props => [lvlList];
}

final class LevelsStreamLoadedFromDb extends LevelsState {
  final Stream<List<LevelEntity>> lvlList;

  LevelsStreamLoadedFromDb({required this.lvlList});
  @override
  List<Object> get props => [lvlList];
}


final class LevelAndStagesLoadedFromDb extends LevelsState {
  final LevelEntity levelEntity;
  LevelAndStagesLoadedFromDb({required this.levelEntity});

  @override
  List<Object> get props => [levelEntity];
}

final class StagesStreamLoadedFromDb extends LevelsState {
  final Stream<List<StageEntity>> stagesList;

  StagesStreamLoadedFromDb({required this.stagesList});
  @override
  List<Object> get props => [stagesList];
}



