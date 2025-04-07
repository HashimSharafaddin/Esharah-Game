part of 'levels_bloc.dart';

sealed class LevelsEvent extends Equatable {
  const LevelsEvent();

  @override
  List<Object> get props => [];
}



class FirstAppOpenEvent extends LevelsEvent {}
class StartPlayingEvent extends LevelsEvent {}

class LevelsScreenStarted extends LevelsEvent {}




class GetLevelsFromDb extends LevelsEvent {
  @override
  List<Object> get props => [];
}





class StagesScreenStarted extends LevelsEvent {}




class GetStagesByLevelEvent extends LevelsEvent {
  final int? level_id;

  const GetStagesByLevelEvent({this.level_id});

  @override
  List<Object> get props => [level_id! ];

  @override
  String toString() => 'GetDetailsEvent { searchValue: $level_id }';
}


class UpdateStageEvent extends LevelsEvent {

  final StageEntity entity;
  const UpdateStageEvent({required this.entity});
}