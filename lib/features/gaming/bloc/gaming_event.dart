part of 'gaming_bloc.dart';

abstract class GamingEvent extends Equatable {
  const GamingEvent();

  @override
  List<Object> get props => [];
}




class StartPlayingEvent extends GamingEvent {}

// class LevelsScreenStarted extends GamingEvent {}



class GetStagesByNumberEvent extends GamingEvent {
  final int? stageNo;

  const GetStagesByNumberEvent({this.stageNo});
  @override
  List<Object> get props => [stageNo! ];
}


class GetQuizQuestionsEvent extends GamingEvent {
  final int? levelNo;
  final int? stageNo;

  const GetQuizQuestionsEvent({this.stageNo,this.levelNo});
  @override
  List<Object> get props => [stageNo! ];
}


class UpdateDoneLearningStageEvent extends GamingEvent {
  final StageEntity entity;
  const UpdateDoneLearningStageEvent({required this.entity});
}

class UpdateDoneQuestionEvent extends GamingEvent {
  final QuestionEntity entity;
  // final bool updateQuizGrade;
  const UpdateDoneQuestionEvent({required this.entity,});
  // const UpdateDoneQuestionEvent({required this.entity,required this.updateQuizGrade,});

}

class UpdateDoneQuizEvent extends GamingEvent {
  final QuizEntity entity;
  const UpdateDoneQuizEvent({required this.entity});
}

class UpdateNextLevelEvent extends GamingEvent {
  final int currentLevelId;
  const UpdateNextLevelEvent({required this.currentLevelId});
}


class UpdateStageEvent extends GamingEvent {

  final StageEntity entity;
  const UpdateStageEvent({required this.entity});
}



class SignMotionSuccessEvent extends GamingEvent {
  final QuestionEntity entity;
  const SignMotionSuccessEvent({required this.entity,});
}