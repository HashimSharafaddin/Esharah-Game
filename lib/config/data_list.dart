import 'package:sign_lang_game/core/data/entities/question_options.dart';
import 'package:sign_lang_game/core/data/entities/questions.dart';
import '../core/data/entities/learning.dart';
import '../core/data/entities/level.dart';
import '../core/data/entities/quiz.dart';
import '../core/data/entities/stage.dart';

List<LevelEntity> generateLevelsList(){
  return [
    LevelEntity(levelName: 'الحروف', levelNo: 1, isOpenFlag: 1, isCurrentFlag: 1, levelImg: "assets/img/imgAlphabet.png", ),
    LevelEntity(levelName: 'الأرقام', levelNo: 2, isOpenFlag: 0, isCurrentFlag: 0, levelImg: "assets/img/imgNumbers.png", ),
    LevelEntity(levelName: 'كلمات أخرى', levelNo: 3, isOpenFlag: 0, isCurrentFlag: 0, levelImg: "assets/img/imgNumbers.png", ),
  ];
}

List<StageEntity> generateStagesList(){

  return [
    StageEntity(levelId: 1, stageNo: 1,  isOpenFlag: 1,    stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 2,   stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 3,   stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 4,   stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 5,   stageType: learningStageType ),

    StageEntity(levelId: 1, stageNo: 6,   stageType: quizStageType ),

    StageEntity(levelId: 1, stageNo: 7,   stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 8,   stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 9,   stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 10,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 11,  stageType: learningStageType ),

    StageEntity(levelId: 1, stageNo: 12,  stageType: quizStageType ),

    StageEntity(levelId: 1, stageNo: 13,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 14,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 15,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 16,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 17,  stageType: learningStageType ),

    StageEntity(levelId: 1, stageNo: 18, stageType: quizStageType,),

    StageEntity(levelId: 1, stageNo: 19,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 20,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 21,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 22,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 23,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 24,  stageType: learningStageType ),

    StageEntity(levelId: 1, stageNo: 25, stageType: quizStageType, ),

    StageEntity(levelId: 1, stageNo: 26,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 27,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 28,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 29,  stageType: learningStageType ),

    StageEntity(levelId: 1, stageNo: 30, stageType: quizStageType,),

    StageEntity(levelId: 1, stageNo: 31,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 32,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 33,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 34,  stageType: learningStageType ),
    StageEntity(levelId: 1, stageNo: 35,  stageType: learningStageType ),

    StageEntity(levelId: 1, stageNo: 36,  stageType: quizStageType, isLastStage: true),


///////////////////////////////////////////////////////////////////////////

    StageEntity(levelId: 2, stageNo: 101, stageType: learningStageType),
    StageEntity(levelId: 2, stageNo: 102, stageType: learningStageType),
    StageEntity(levelId: 2, stageNo: 103, stageType: learningStageType),
    StageEntity(levelId: 2, stageNo: 104, stageType: learningStageType),
    StageEntity(levelId: 2, stageNo: 105, stageType: learningStageType),

    StageEntity(levelId: 2, stageNo: 106, stageType: quizStageType, ),

    StageEntity(levelId: 2, stageNo: 107, stageType: learningStageType),
    StageEntity(levelId: 2, stageNo: 108, stageType: learningStageType),
    StageEntity(levelId: 2, stageNo: 109, stageType: learningStageType),
    StageEntity(levelId: 2, stageNo: 110, stageType: learningStageType),
    StageEntity(levelId: 2, stageNo: 111, stageType: learningStageType),

    StageEntity(levelId: 2, stageNo: 112, stageType: quizStageType, isLastStage: true ),

    // third level
    StageEntity(levelId: 3, stageNo: 201, stageImg: "aa",  stageType: learningStageType),
    StageEntity(levelId: 3, stageNo: 202, stageImg: "aa",  stageType: learningStageType),
    StageEntity(levelId: 3, stageNo: 203, stageImg: "aa",  stageType: learningStageType),
    StageEntity(levelId: 3, stageNo: 204, stageImg: "aa",  stageType: learningStageType),
  ];
}

 List<LearningEntity> generateLearningList(){
  return [
    LearningEntity(stageNo: 1, learningName: 'أ', learningValue: 'أ',  learningDesc : "حرف الألف",  learningImg: "assets/alphabet/alpha_1.png",  signLangImg: "aa",starsGrade: 0, ),
    LearningEntity(stageNo: 2, learningName: 'ب', learningValue: 'ب',  learningDesc : "حرف الباء", learningImg: "assets/alphabet/alpha_2.png", signLangImg: "aa",starsGrade: 0, ),
    LearningEntity(stageNo: 3, learningName: 'ت', learningValue: 'ت',  learningDesc : "حرف التاء", learningImg: "assets/alphabet/alpha_3.png", signLangImg: "aa",starsGrade: 0, ),
    LearningEntity(stageNo: 4, learningName: 'ث', learningValue: 'ث',  learningDesc : "حرف الثاء", learningImg: "assets/alphabet/alpha_4.png", signLangImg: "aa",starsGrade: 0, ),
    LearningEntity(stageNo: 5, learningName: 'ج', learningValue: 'ج',  learningDesc : "حرف الجيم", learningImg: "assets/alphabet/alpha_5.png", signLangImg: "aa",starsGrade: 0, ),
    // quiz 6
    LearningEntity(stageNo: 7, learningName: 'ح', learningValue: 'ح',  learningDesc : "حرف الحاء",  learningImg: "assets/alphabet/alpha_6.png", signLangImg: "aa",starsGrade: 0, ),
    LearningEntity(stageNo: 8, learningName: 'خ', learningValue: 'خ',  learningDesc : "حرف الخاء",  learningImg: "assets/alphabet/alpha_7.png", signLangImg: "aa",starsGrade: 0, ),
    LearningEntity(stageNo: 9,  learningName: 'د', learningValue: 'د', learningDesc: "حرف الدال",   learningImg: "assets/alphabet/alpha_8.png", signLangImg: "aa",starsGrade: 0, ),
    LearningEntity(stageNo: 10, learningName: 'ذ', learningValue: 'ذ', learningDesc: "حرف الذال",   learningImg: "assets/alphabet/alpha_9.png", signLangImg: "aa",starsGrade: 0, ),
    LearningEntity(stageNo: 11, learningName: 'ر', learningValue: 'ر', learningDesc: "حرف الراء",   learningImg: "assets/alphabet/alpha_10.png", signLangImg: "aa",starsGrade: 0, ),
    // quiz 12
    LearningEntity(stageNo: 13, learningName: 'ز', learningValue: 'ز', learningDesc: "حرف الزين",   learningImg: "assets/alphabet/alpha_11.png", signLangImg: "aa",starsGrade: 0, ),
    LearningEntity(stageNo: 14, learningName: 'س', learningValue: 'س', learningDesc: "حرف السين",   learningImg: "assets/alphabet/alpha_12.png", signLangImg: "aa",starsGrade: 0, ),
    LearningEntity(stageNo: 15, learningName: 'ش', learningValue: 'ش', learningDesc: "حرف الشين",   learningImg: "assets/alphabet/alpha_13.png", signLangImg: "aa",starsGrade: 0, ),
    LearningEntity(stageNo: 16, learningName: 'ص', learningValue: 'ص', learningDesc: "حرف الصاد",   learningImg: "assets/alphabet/alpha_14.png", signLangImg: "aa",starsGrade: 0, ),
    LearningEntity(stageNo: 17, learningName: 'ض', learningValue: 'ض', learningDesc: "حرف الضاد",   learningImg: "assets/alphabet/alpha_15.png", signLangImg: "aa",starsGrade: 0, ),
    // quiz 18
    LearningEntity(stageNo: 19, learningName: 'ط', learningValue: 'ط', learningDesc: "حرف الطاء",   learningImg: "assets/alphabet/alpha_16.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 20, learningName: 'ظ', learningValue: 'ظ', learningDesc: "حرف الظاء",   learningImg: "assets/alphabet/alpha_17.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 21, learningName: 'ع', learningValue: 'ع', learningDesc: "حرف العين",   learningImg: "assets/alphabet/alpha_18.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 22, learningName: 'غ', learningValue: 'غ', learningDesc: "حرف الغين",   learningImg: "assets/alphabet/alpha_19.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 23, learningName: 'ف', learningValue: 'ف', learningDesc: "حرف الفاء",   learningImg: "assets/alphabet/alpha_20.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 24, learningName: 'ق', learningValue: 'ق', learningDesc: "حرف القاف",   learningImg: "assets/alphabet/alpha_21.png", signLangImg: "aa" ),
    // quiz 25
    LearningEntity(stageNo: 26, learningName: 'ك', learningValue: 'ك', learningDesc: "حرف الكاف",   learningImg: "assets/alphabet/alpha_22.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 27, learningName: 'ل', learningValue: 'ل', learningDesc: "حرف اللام",    learningImg: "assets/alphabet/alpha_23.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 28, learningName: 'م', learningValue: 'م', learningDesc: "حرف الميم",   learningImg: "assets/alphabet/alpha_24.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 29, learningName: 'ن', learningValue: 'ن', learningDesc: "حرف النون",   learningImg: "assets/alphabet/alpha_25.png", signLangImg: "aa" ),
    // quiz 30
    LearningEntity(stageNo: 31, learningName: 'ه', learningValue: 'ه', learningDesc: "حرف الهاء",   learningImg: "assets/alphabet/alpha_26.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 32, learningName: 'و', learningValue: 'و', learningDesc: "حرف الواو",   learningImg: "assets/alphabet/alpha_27.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 33, learningName: 'ي', learningValue: 'ي', learningDesc: "حرف الياء",   learningImg: "assets/alphabet/alpha_28.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 34, learningName: 'ة', learningValue: 'ة', learningDesc: "التاء المربوطة",   learningImg: "assets/alphabet/alpha_29.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 35, learningName: 'لا', learningValue: 'لا', learningDesc: "حرف لا",   learningImg: "assets/alphabet/alpha_30.png", signLangImg: "aa" ),
    // quiz 36

  //  Second Level
    LearningEntity(stageNo: 101, learningName: '1', learningValue: '1', learningDesc: "رقم 1",   learningImg: "assets/alphabet/alpha_30.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 102, learningName: '2', learningValue: '1', learningDesc: "رقم 2",   learningImg: "assets/alphabet/alpha_30.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 103, learningName: '3', learningValue: '1', learningDesc: "رقم 3",   learningImg: "assets/alphabet/alpha_30.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 104, learningName: '4', learningValue: '1', learningDesc: "رقم 4",   learningImg: "assets/alphabet/alpha_30.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 105, learningName: '5', learningValue: '1', learningDesc: "رقم 5",   learningImg: "assets/alphabet/alpha_30.png", signLangImg: "aa" ),
    // quiz 106
    LearningEntity(stageNo: 107, learningName: '6', learningValue: '1', learningDesc: "رقم 6",   learningImg: "assets/alphabet/alpha_30.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 108, learningName: '7', learningValue: '1', learningDesc: "رقم 7",   learningImg: "assets/alphabet/alpha_30.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 109, learningName: '8', learningValue: '1', learningDesc: "رقم 8",   learningImg: "assets/alphabet/alpha_30.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 110, learningName: '9', learningValue: '1', learningDesc: "رقم 9",   learningImg: "assets/alphabet/alpha_30.png", signLangImg: "aa" ),
    LearningEntity(stageNo: 111, learningName: '10', learningValue: '1', learningDesc:"رقم 10",   learningImg: "assets/alphabet/alpha_30.png", signLangImg: "aa" ),

  ];
}

List<QuizEntity> generateQuizList() {
  return [

    QuizEntity(
        stageNo: 6,
        quizNo: 1,
        quizName: 'نشاط 1',
        questionsCount: 2,
        questionsOfQuizList: [
          QuestionEntity(
              questionNo: 101,
              quizNo : 1,
              questionType: optionsQuestionTypeOne,
              correctValue: "ت",
              questionDesc: "ت",
              isOpenFlag: 1,
              optionsList: [
                QuestionOptionsEntity(questionNo: 101, optionType: labelOption,  optionImg: "assets/alphabet/alpha_3.png",  optionValue: "ت",   ),
                QuestionOptionsEntity(questionNo: 101,  optionType:  labelOption, optionImg: "assets/alphabet/alpha_5.png", optionValue: "ج", ),
                QuestionOptionsEntity(questionNo: 101,  optionType:  labelOption, optionImg: "assets/alphabet/alpha_2.png", optionValue: "ب", ),
                // QuestionOptionsEntity(questionNo: 101,  optionType:  labelOption, optionImg: "assets/alphabet/alpha_1.png", optionValue: "أ", ),
              ]
          ),


          QuestionEntity(
              questionNo: 102,
              quizNo : 1,
              questionImg: "assets/alphabet/alpha_1.png",
              correctValue: "أ",
              questionDesc: "أ",
              questionType: signMotionQuestionType1,
              optionsList: []
          ),


          ]
    ),

/// ///////////////// /////////////////////////

    QuizEntity(
        stageNo: 12,
        quizNo: 2,
        quizName: 'نشاط 2',
        questionsCount: 3,
        questionsOfQuizList: [
          QuestionEntity(
              questionNo: 201,
              quizNo:  2,
              correctValue: "د", questionType: optionsQuestionTypeTwo,
              isOpenFlag: 1,
              questionImg: "assets/alphabet/alpha_8.png" ,
              optionsList: [
                QuestionOptionsEntity(questionNo: 201, optionType:   labelOption,  optionValue: "ث",   ),
                QuestionOptionsEntity(questionNo: 201,  optionType:  labelOption,  optionValue: "أ", ),
                QuestionOptionsEntity(questionNo: 201,  optionType:  labelOption,  optionValue: "د", ),
                QuestionOptionsEntity(questionNo: 201,  optionType:  labelOption,  optionValue: "ح", ),
              ]
          ),


          QuestionEntity(
              questionNo: 202,
              quizNo : 2,
              correctValue: "ذ",
              questionType: optionsQuestionTypeOne,
              questionDesc: "ذ",
              optionsList: [
                QuestionOptionsEntity(questionNo: 202,  optionType:  imageOption, optionImg: "assets/alphabet/alpha_7.png", optionValue: "ح", ),
                QuestionOptionsEntity(questionNo: 202,  optionType:  imageOption, optionImg: "assets/alphabet/alpha_10.png", optionValue: "ر", ),
                QuestionOptionsEntity(questionNo: 202,  optionType:  imageOption,  optionImg: "assets/alphabet/alpha_3.png",  optionValue: "ت",   ),
                QuestionOptionsEntity(questionNo: 202,  optionType:  imageOption, optionImg: "assets/alphabet/alpha_9.png", optionValue: "ذ", ),
              ]
          ),


          QuestionEntity(
              questionNo: 203,
              quizNo : 2,
              questionImg: "assets/alphabet/alpha_7.png",
              correctValue: "ح",
              questionDesc: "ح",
              questionType: signMotionQuestionType2,
              optionsList: []
          ),
      ]
    ),

/// ///////////////// /////////////////////////

    QuizEntity(
        stageNo: 18,
        quizNo: 3,
        quizName: 'نشاط 3',
        questionsCount: 1,
        questionsOfQuizList: [

          QuestionEntity(
              quizNo : 3,
              questionNo: 301,
              correctValue: "ز",
              questionType: optionsQuestionTypeOne,
              questionDesc: "ز",
              isOpenFlag: 1,
              optionsList: [
                QuestionOptionsEntity(questionNo: 301, optionType:  imageOption, optionImg: "assets/alphabet/alpha_12.png", optionValue: "س"),
                QuestionOptionsEntity(questionNo: 301, optionType:  imageOption, optionImg: "assets/alphabet/alpha_11.png", optionValue: "ز"),
                QuestionOptionsEntity(questionNo: 301, optionType:  imageOption,  optionImg: "assets/alphabet/alpha_10.png", optionValue: "ر"),
                QuestionOptionsEntity(questionNo: 301, optionType:  imageOption, optionImg: "assets/alphabet/alpha_9.png",  optionValue: "ذ"),
              ]
          ),


          QuestionEntity(
              questionNo: 302,
              quizNo : 3,
              questionImg: "assets/alphabet/alpha_12.png",
              correctValue: "س",
              questionDesc: "س",
              questionType: signMotionQuestionType1,
              optionsList: []
          ),




        ]
    ),

/// ///////////////// /////////////////////////

    QuizEntity(
        stageNo: 25,
        quizNo: 4,
        quizName: 'نشاط 4',
        questionsCount: 3,
        questionsOfQuizList: [
          QuestionEntity(
              quizNo:  4,
              questionNo: 401,
              questionType:  optionsQuestionTypeTwo,
              correctValue: "ط",
              questionImg: "assets/alphabet/alpha_16.png" ,
              isOpenFlag: 1,
              optionsList: [
                QuestionOptionsEntity(questionNo: 401,  optionType:  labelOption,  optionValue: 'ظ', ),
                QuestionOptionsEntity(questionNo: 401,  optionType:  labelOption,  optionValue: "ز", ),
                QuestionOptionsEntity(questionNo: 401,  optionType:  labelOption,  optionValue: "ط", ),
                QuestionOptionsEntity(questionNo: 401,  optionType:  labelOption,  optionValue: "ع", ),
              ]
          ),


          QuestionEntity(
              questionNo: 402,
              quizNo : 4,
              questionImg: "assets/alphabet/alpha_18.png",
              correctValue: "ع",
              questionDesc: "ع",
              questionType: signMotionQuestionType1,
              optionsList: []
          ),



          QuestionEntity(
              questionNo: 403,
              quizNo : 4,
              questionImg: "assets/alphabet/alpha_17.png",
              correctValue: "ظ",
              questionDesc: "ظ",
              questionType: signMotionQuestionType2,
              optionsList: []
          ),



          QuestionEntity(
              quizNo : 4,
              questionNo: 404,
              questionType: optionsQuestionTypeOne,
              correctValue: "ق",
              questionDesc: "ق",
              optionsList: [
                QuestionOptionsEntity(questionNo: 404,  optionType:  imageOption , optionImg: "assets/alphabet/alpha_7.png",  optionValue: "ح", ),
                QuestionOptionsEntity(questionNo: 404,  optionType:  imageOption , optionImg: "assets/alphabet/alpha_21.png", optionValue: "ق", ),
                QuestionOptionsEntity(questionNo: 404,  optionType:  imageOption , optionImg: "assets/alphabet/alpha_18.png", optionValue: "ع",   ),
                QuestionOptionsEntity(questionNo: 404,  optionType:  imageOption , optionImg: "assets/alphabet/alpha_20.png", optionValue: "ف", ),
              ]
          ),
      ]
    ),

/// ///////////////// /////////////////////////

    QuizEntity(
        stageNo: 30,
        quizNo: 5,
        quizName: 'نشاط 5',
        questionsCount: 1,
        questionsOfQuizList: [
          QuestionEntity(
            quizNo:  5,
            questionNo: 501,
            questionType:  optionsQuestionTypeTwo,
            correctValue: 'و',
            questionImg: "assets/alphabet/alpha_27.png" ,
            isOpenFlag: 1,
            optionsList: [
              QuestionOptionsEntity(questionNo: 501,  optionType:  labelOption,  optionValue: "ع", ),
              QuestionOptionsEntity(questionNo: 501,  optionType:  labelOption,  optionValue: 'ه', ),
              QuestionOptionsEntity(questionNo: 501,  optionType:  labelOption,  optionValue: 'غ', ),
              QuestionOptionsEntity(questionNo: 501,  optionType:  labelOption,  optionValue: 'و', ),
            ]
        ),

      ]

    ),

/// ///////////////// /////////////////////////

    QuizEntity(
        stageNo: 36,
        quizNo: 6,
        quizName: 'نشاط 6',
        questionsCount: 1,
        questionsOfQuizList: [
          QuestionEntity(
              quizNo:  6,
              questionNo: 601,
              questionType: optionsQuestionTypeOne,
              correctValue: 'ي',
              questionDesc: 'ي',
              optionsList: [
                QuestionOptionsEntity(questionNo: 601,  optionType:  imageOption , optionImg: "assets/alphabet/alpha_28.png", optionValue: 'ي', ),
                QuestionOptionsEntity(questionNo: 601,  optionType:  imageOption , optionImg: "assets/alphabet/alpha_21.png", optionValue: "ق", ),
                QuestionOptionsEntity(questionNo: 601,  optionType:  imageOption , optionImg: "assets/alphabet/alpha_26.png", optionValue: 'ه', ),
                QuestionOptionsEntity(questionNo: 601,  optionType:  imageOption , optionImg: "assets/alphabet/alpha_30.png", optionValue: 'لا', ),
              ]
          ),
        ]

    ),

    // QuizEntity(
    //     stageNo: 106,
    //     quizNo: 7,
    //     quizName: 'نشاط 1',
    //     questionsCount: 3),
    //
    // QuizEntity(
    //     stageNo: 112,
    //     quizNo: 8,
    //     quizName: 'نشاط 2',
    //     questionsCount: 3),

  ];
}

