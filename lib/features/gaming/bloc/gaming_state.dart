part of 'gaming_bloc.dart';

abstract class GamingState extends Equatable {
  const GamingState();

  @override
  List<Object> get props => [];
}

final class GamingInitial extends GamingState {}



final class StageDetailsLoadedFromDb extends GamingState {

  final StageEntity stageEntity;
  const StageDetailsLoadedFromDb({required this.stageEntity});

  @override
  List<Object> get props => [stageEntity];
}



final class QuizDetailsLoadedFromDb extends GamingState {

  final QuizEntity quizEntity;
  final StageEntity stageEntity;
  const QuizDetailsLoadedFromDb({required this.quizEntity,required this.stageEntity});

  @override
  List<Object> get props => [quizEntity];
}

final class NextLevelIsOpened extends GamingState {

  final bool isOpened;
  const NextLevelIsOpened({required this.isOpened});

  // @override
  // List<Object> get props => [quizEntity];
}





final class SignMotionSuccessState extends GamingState {
  final QuestionEntity questionEntity;
  const SignMotionSuccessState({required this.questionEntity});

  @override
  List<Object> get props => [questionEntity];
}



