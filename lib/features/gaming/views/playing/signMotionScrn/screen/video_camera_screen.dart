import 'dart:async';
import 'dart:ui';
import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sign_lang_game/core/data/entities/questions.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;
import '../../../../../../config/app_dimensions.dart';
import '../../../../../../config/strings.dart';
import 'dart:io';
import '../../../../../../config/theme/gen/assets.gen.dart';
import '../../../../../../core/presentation/app_texts.dart';
import '../../../../bloc/gaming_bloc.dart';


@RoutePage()
class VideoCameraScreen extends StatefulWidget {
  final QuestionEntity questionEntity;
  const VideoCameraScreen({required this.questionEntity, super.key});

  @override
  State<VideoCameraScreen> createState() => _VideoCameraScreenState();
}

class _VideoCameraScreenState extends State<VideoCameraScreen> {
  static const handLandmarkChannel = MethodChannel('com.example.sign_lang_game/hand_landmark_channel');
  static const mainChannel = MethodChannel('com.example.sign_lang_game/main_channel');


  late CameraDescription cameraDescription;
  bool cameraIsAvailable = Platform.isAndroid || Platform.isIOS;
  String currentScreenName = "initial";

  late CameraController _cameraController;
  late Interpreter? _interpreter;
  late List<String> _labels;
  bool _isDetecting = false;
  String screenTitle = '';
  bool hintImageShow = false;
  String _permissionStatus = 'Not Requested';


  @override
  void initState()  {
    super.initState();
    _loadModel();
    _checkCameraPermission();
    mainChannel.setMethodCallHandler(_handleMainChannelMethodCall);
    handLandmarkChannel.setMethodCallHandler(_handlePlatformMethodCall);

  }

  Future<void> _checkCameraPermission() async {
    final status = await Permission.camera.status;
    setState(() {
      if (status.isGranted) {
        _permissionStatus = 'Granted';
        _initCamera();
      } else if (status.isDenied || status.isPermanentlyDenied) {
        _permissionStatus = 'Denied';
        _requestCameraPermission();
      }
      else {
        _permissionStatus = 'Not Requested';
        _requestCameraPermission();
      }
    });
  }

  Future<void> _requestCameraPermission() async {
    final status = await Permission.camera.request();
    setState(() {
      if (status.isGranted) {
        _permissionStatus = 'Granted';
        _initCamera();
      }
      else if (status.isDenied) {
        _permissionStatus = 'Denied';
        Navigator.of(context).pop();
      }
      else if (status.isPermanentlyDenied) {
        _permissionStatus = 'Permanently Denied';
        openAppSettings(); // Option to open app settings
      }
    });
  }




  @override
  void dispose() {
    currentScreenName = "initial";
    _cameraController.dispose();
    _stopDetection();
    print("Camera Controller disposed");
    if (_interpreter != null) {
      _interpreter!.close();
      print("Interpreter closed");
    }
    else print("Interpreter was null in dispose");
    super.dispose();
  }





  Future<void> _loadModel() async {
    try {
      final interpreterOptions = InterpreterOptions();
      interpreterOptions.threads = 1; // Adjust threads for optimal performance
      interpreterOptions.useNnApiForAndroid = true;
      _interpreter = await Interpreter.fromAsset('model/detection_model.tflite', options: interpreterOptions);

      if (_interpreter == null) throw Exception("Interpreter is null after loading model.");
      _interpreter!.allocateTensors();

      _loadLabels();
      debugPrint("Model loaded successfully.");
    }
    catch (e) { debugPrint("Error loading model: $e"); }
  }

  _loadLabels() async {
    try {
      final labelsTxt = await DefaultAssetBundle.of(context).loadString('assets/model/labels.txt');
      _labels = labelsTxt.split('\n');
    }
    catch (e) { debugPrint("Error loading labels: $e"); }
  }






  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.tryLbl.tr()),
        leading: Container(margin: EdgeInsets.all(8),
          decoration: BoxDecoration(color: Color(0xFF6CCE83), borderRadius: BorderRadius.circular(30)),
          child: IconButton(padding: EdgeInsets.zero,
            icon: Icon(Icons.arrow_back, color: Colors.white, ),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
      ),
      body:

      SafeArea(
        child:

        _permissionStatus != "Granted" ?  const Center(child: CircularProgressIndicator()) :
        Stack(
          alignment: Alignment.center,
          children: [
            Column(
                children: [
                  Expanded(
                    child: Container(
                      width: AppDimensions.getWidth(context, 100),
                      child:
                      AndroidView(
                        viewType: 'hand_detection_view',
                        creationParams: {},
                        creationParamsCodec: const StandardMessageCodec(),
                      ),
                    ),
                  )
                ]
            ) ,

            _hintWidget(),

            // Center(
            //   child:
            //   Column (
            //     children:
            //     [
            //       Container(
            //           decoration: BoxDecoration(border: Border.all(color: Colors.red, width: 2),),
            //           child:
            //           Text(
            //             '$_detectedSign ${(_confidence * 100).toStringAsFixed(0)}%',
            //             style: TextStyle(backgroundColor: Colors.red, color: Colors.white, fontSize: 16),
            //           ),
            //         )
            //    ]
            //   ),
            // ),

            correctAnswerDetected ? _correctDetectionWidget() : Container()

          ],
        ),
      ),
    );
  }



  _hintWidget(){
    return
      ! hintImageShow ?
      Positioned(
        right: AppDimensions.getWidth(context, 5),
        bottom: AppDimensions.getHeight(context, 80),
        child:
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: IconButton( padding: EdgeInsets.zero,
            icon: Icon(Icons.info_outline, color: Colors.black, size: 40, ),
            onPressed: () { _showHideHint(); },
          ),
        )
      ) :
      Positioned(
          right: AppDimensions.getWidth(context, 5),
          bottom: AppDimensions.getHeight(context, 70),
          child:
          Container(
              margin: EdgeInsets.all(8),
              padding: const EdgeInsets.all(5),
              width: AppDimensions.getWidth(context, 35),
              height: AppDimensions.getWidth(context, 35),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color:  Colors.white),
              child: Center(child:
                  widget.questionEntity.questionType! == signMotionQuestionType2 ?
                  AppText(text: widget.questionEntity.questionDesc, size: 30, fontType: 2, color: Colors.black,) :
                  Image.asset(widget.questionEntity.questionImg!)
              )
          )
      );

  }

  _showHideHint(){
    setState(() {hintImageShow = true;});
    Timer(const Duration(seconds: 3), () {
      setState(() { hintImageShow = false;});
    });
  }
/////////////////////////////////////////////////

  _correctDetectionWidget(){
    return
      SafeArea(
        child: Container(
          width: AppDimensions.getWidth(context, 100),
          height: AppDimensions.getHeight(context, 100),
          color: Colors.grey.withOpacity(0.3),
          child:
          Center(
            child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                width: AppDimensions.getWidth(context, 70),
                height: AppDimensions.getWidth(context, 80),
                child: Image.asset(ProjectAssets.img.imgRight.path,height: 25, width: 25,)
            ),
          ),
        ),
      ) ;
  }






///////////////////////////////////////////////////////

  List<CameraDescription>? _cameras;

  Future<void> _initCamera() async {
    if (await Permission.camera.request().isGranted) {
    _cameras = await availableCameras();
    if (_cameras != null && _cameras!.isNotEmpty) {

      var frontCam = _cameras!.firstWhere((q) => q.lensDirection == CameraLensDirection.front, orElse: () => _cameras!.first,);


      _cameraController = CameraController(
        _cameras![0],
        ResolutionPreset.high,
        enableAudio: false,
      );
      try {
        await _cameraController.initialize();
        if (!mounted) return;


        await _startDetection();

        currentScreenName = "Video";
        setState(() {});

      } catch (e) {
        print('Error initializing camera: $e');
      }
    }
    } else {
      print('Camera permission not granted');
    }
  }



  Future<void> _startDetection() async {
    if (_permissionStatus == 'Granted') {
      try {
        await handLandmarkChannel.invokeMethod('startDetection');
        setState(() {_isDetecting = true;});
      }
      on PlatformException catch (e) {
        print("Error starting detection: '${e.message}'");
      }
    } else {
      _requestCameraPermission();
    }
  }


  Future<void> _stopDetection() async {
    try {
      setState(() {
        _isDetecting = false;
      });
      await handLandmarkChannel.invokeMethod('stopDetection');
    } on PlatformException catch (e) {
      print("Error stopping detection: '${e.message}'");
    }
  }





  Future<void> _handlePlatformMethodCall(MethodCall call) async {
    switch (call.method) {
      case 'onHandLandmarksDetected':

        final landmarks = List<List<Map<String, double>>>.from(
            (call.arguments as List).map((hand) =>
            List<Map<String, double>>.from(hand.map((point) => Map<String, double>.from(point)))
            )
        );
        _runInference(landmarks.first); // Assuming single hand for now
        break;


      case 'cameraPermissionGranted':
        setState(() { _permissionStatus = 'Granted';});
        _initCamera();

        // _startDetection();
        if (!_isDetecting) {_startDetection();} // Auto-start after permission if needed
        break;
      case 'cameraPermissionDenied':
        setState(() {
          _permissionStatus = 'Denied';
        });
        // Handle permission denied UI
        break;

      case 'onError':
        final String? error = call.arguments as String?;
        if (error != null) {
          print('Android error: $error');
        }
        break;
      default:
        print('Received unknown method call: ${call.method}');
    }
  }

  Future<void> _handleMainChannelMethodCall(MethodCall call) async {
    switch (call.method) {
      case 'cameraPermissionGranted':
        print("_handleMainChannelMethodCall :cameraPermissionGranted");

        setState(() { _permissionStatus = 'Granted';});
        _startDetection();
        if (!_isDetecting) {_startDetection();} // Auto-start after permission if needed
        break;
      case 'cameraPermissionDenied':
        print("_handleMainChannelMethodCall :cameraPermissionDenied");

        setState(() {
          _permissionStatus = 'Denied';
        });
        // Handle permission denied UI
        break;

      case 'onError':
        final String? error = call.arguments as String?;
        if (error != null) {
          print('Android error: $error');
        }
        break;
      default:
        print('Received unknown method call: ${call.method}');
    }
  }





  void _runInference(List<Map<String, double>> landmarks) {
    if (_interpreter == null || landmarks.isEmpty || landmarks.length != 21) {
      print('Interpreter not loaded or invalid landmark data');
      return;
    }

    // 1. Prepare Input Data
    // Flatten the landmark coordinates into a single List<double>
    List<double> inputList = [];
    for (var landmark in landmarks) {
      inputList.add(landmark['x']!);
      inputList.add(landmark['y']!);
      inputList.add(landmark.containsKey('z') ? landmark['z']! : 0.0); // Handle optional 'z'
    }

    // Reshape the input to match the model's expected input shape [-1, 63]
    var inputTensor = inputList.reshape([1, 63]);

    // 2. Prepare Output Buffer
    // Create a buffer to hold the model's output (shape [-1, 38])
    var outputTensor = List.filled(1 * 38, 0.0).reshape([1, 38]);

    // 3. Run Inference
    _interpreter!.run(inputTensor, outputTensor);

    // 4. Process Output
    setState(() {
      final modelOutput = outputTensor.first.cast<double>().toList();
      _processOutput(modelOutput!); // Call the function to get the label
    });
  }


  String _detectedSign = 'Waiting for Sign'; // Add a variable to hold the detected sign



  double _confidence = 0.0; // Variable to store the confidence

  void _processOutput(List<double> output) {
    if (_labels.isEmpty || output.isEmpty) {
      print('Labels not loaded or empty output');
      return;
    }

    double maxProbability = 0.0;
    int predictedIndex = -1;
    for (int i = 0; i < output.length; i++) {
      if (output[i] > maxProbability) {
        maxProbability = output[i];
        predictedIndex = i;
      }
    }

    setState(() {
      if (predictedIndex != -1 && predictedIndex < _labels.length) {
        _detectedSign = _labels[predictedIndex];
        _confidence = maxProbability; // Store the confidence

        if(_confidence>=0.99){
          _checkCorrectValue(_detectedSign);
        }

        print('Detected Sign: $_detectedSign (Confidence: $_confidence)');
      } else {
        _detectedSign = 'Unknown Sign';
        _confidence = 0.0;
        print('Could not determine sign label.');
      }
    });
  }

//////////////////////////////////////////////////////////////////////////////////////


  bool correctAnswerDetected = false;

  _checkCorrectValue(String detectedLabel){
    if(detectedLabel.trim()==widget.questionEntity.correctValue!.trim()){
      _stopDetection();
      correctAnswerDetected = true;
      setState(() {});
      Timer(const Duration(milliseconds: 1500), () {
        debugPrint("✅ Correct Answer $detectedLabel");
        widget.questionEntity.starsGrade = 1;
        BlocProvider.of<GamingBloc>(context).add(SignMotionSuccessEvent(entity: widget.questionEntity));
        context.router.popUntilRouteWithName('PlayingRoute');
      });

    }
  }

}



