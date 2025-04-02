import 'dart:async';
import 'dart:typed_data';
import 'dart:ui';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tts/flutter_tts.dart';
// import 'package:flutter_vision/flutter_vision.dart';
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

  late CameraDescription cameraDescription;
  bool cameraIsAvailable = Platform.isAndroid || Platform.isIOS;
  Widget _currentScreen = Text("Press the button to start the camera.");
  String currentScreenName = "initial";


  late CameraController _cameraController;
  late Interpreter? _interpreter;
  late List<String> _labels;
  bool _isDetecting = false;
  List<Detection> _results = [];

  String screenTitle = '';
  bool hintImageShow = false;

  @override
  void initState() {
    super.initState();
    _loadModel();
    WidgetsBinding.instance.addPostFrameCallback((_) => initCamera());
  }


  @override
  void dispose() {

    currentScreenName = "initial";
    _cameraController.stopImageStream();
    _cameraController.dispose();
    print("Camera Controller disposed");
    if (_interpreter != null) {
      _interpreter!.close();
      print("Interpreter closed");
    }
    else print("Interpreter was null in dispose");
    super.dispose();
  }




  Future<void> initCamera() async {
    try {
      if (cameraIsAvailable) {
        final List<CameraDescription> cameras = await availableCameras();
        if (cameras.isNotEmpty) {
          cameraDescription = cameras.firstWhere((q) => q.lensDirection == CameraLensDirection.front, orElse: () => cameras.first,);
          _initializeCamera();
        }
        else debugPrint("No cameras available.");
      }
    } catch (e) {
      debugPrint("Failed to get available cameras: $e");
    }
  }


  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    var frontCam = cameras.firstWhere((q) => q.lensDirection == CameraLensDirection.front, orElse: () => cameras.first,);
    _cameraController = CameraController(
      frontCam,
      ResolutionPreset.high,
    );

    await _cameraController.initialize();
    if (!mounted) return;

    currentScreenName = "Video";
    setState(() {});

    if (_interpreter != null) {
      _cameraController.startImageStream((CameraImage image) {
        if (!_isDetecting && !correctAnswerDetected) {
          // _isDetecting = true;
          _runModelOnFrame(image);
        }
      });
    }
    else {
      debugPrint("Error: Interpreter is still null after loading.");
    }
  }


  Future<void> _loadModel() async {
    try {
      final interpreterOptions = InterpreterOptions();
      interpreterOptions.threads = 1; // Adjust threads for optimal performance
      interpreterOptions.useNnApiForAndroid = true;
      _interpreter = await Interpreter.fromAsset('model/arabic_sign_language_model.tflite', options: interpreterOptions);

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


  void _runModelOnFrame(CameraImage image) async {
    if (_interpreter == null) {
      return;
    }

    Float32List input = await preprocessImage(image);     // Get preprocessed image
    var inputTensor = input.reshape([1, 224, 224, 3]); // Prepare input tensor (1, 224, 224, 3)
    var output = List.filled(43, 0.0).reshape([1, 43]); // Define output tensor (1, 43)

    _interpreter!.run(inputTensor, output);  // Run inference

    List<double> outputList = output.reshape([43]).cast<double>().toList();

    final results = _postProcess(outputList);
    if(results.isNotEmpty){
      debugPrint("✅ Model Output: ${results.first.label}");
      _checkCorrectValue(results.first.label);
    }
    setState(() { _results = results; });

    // _isDetecting = false;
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

        currentScreenName == "initial" ? Container() :
        Stack(
          alignment: Alignment.center,
          children: [
            _cameraController.value.isInitialized ? CameraPreview(_cameraController) : Container(),

            _hintWidget(),

            Center(
              child:
              Column (
                children:
                List.generate(_results.length, (index) {
                  var detection = _results[index];
                  return
                    Container(
                      decoration: BoxDecoration(border: Border.all(color: Colors.red, width: 2),),
                      child:
                      Text(
                        '${detection.label} ${(detection.confidence * 100).toStringAsFixed(0)}%',
                        style: TextStyle(backgroundColor: Colors.red, color: Colors.white, fontSize: 16),
                      ),
                    );
                }),
              ),
            ),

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



///////////////////////////////////////////////////////////////////////////////////////////////////////////////




  Future<Float32List> preprocessImage(CameraImage image) async {
    try {
      // Convert CameraImage to RGB format
      img.Image convertedImage = convertCameraImage(image);
      // Resize to 224x224 (as required by the model)
      img.Image resizedImage = img.copyResize(convertedImage, width: 224, height: 224);
      // Convert to Float32List and normalize values between [0,1]
      Float32List imageAsList = Float32List(224 * 224 * 3);
      int index = 0;

      for (int y = 0; y < 224; y++) {
        for (int x = 0; x < 224; x++) {
          int pixel = resizedImage.getPixel(x, y);
          int r = img.getRed(pixel);
          int g = img.getGreen(pixel);
          int b = img.getBlue(pixel);
          //
          // imageAsList[index++] = r / 255.0; // Normalize R
          // imageAsList[index++] = g / 255.0; // Normalize G
          // imageAsList[index++] = b / 255.0; // Normalize B

          imageAsList[index++] = (r / 127.5) - 1.0; // Normalize to [-1,1]
          imageAsList[index++] = (g / 127.5) - 1.0;
          imageAsList[index++] = (b / 127.5) - 1.0;
        }
      }

      return imageAsList;
    }
    catch (e) {
      debugPrint("Error in preprocessing image: $e");
      return Float32List(0);
    }
  }


  img.Image convertCameraImage(CameraImage image) {
    final int width = image.width;
    final int height = image.height;
    final img.Image imgBuffer = img.Image(width, height);

    Plane yPlane = image.planes[0];
    Plane uPlane = image.planes[1];
    Plane vPlane = image.planes[2];

    final int yRowStride = yPlane.bytesPerRow;
    final int uvRowStride = uPlane.bytesPerRow;
    final int uvPixelStride = uPlane.bytesPerPixel!;

    for (int y = 0; y < height; y++) {
      for (int x = 0; x < width; x++) {
        final int uvIndex = (y >> 1) * uvRowStride + (x >> 1) * uvPixelStride;
        final int yIndex = y * yRowStride + x;

        final int yValue = yPlane.bytes[yIndex] & 0xFF;
        final int uValue = uPlane.bytes[uvIndex] & 0xFF;
        final int vValue = vPlane.bytes[uvIndex] & 0xFF;

        int r = (yValue + 1.402 * (vValue - 128)).toInt();
        int g = (yValue - 0.344136 * (uValue - 128) - 0.714136 * (vValue - 128)).toInt();
        int b = (yValue + 1.772 * (uValue - 128)).toInt();

        r = r.clamp(0, 255);
        g = g.clamp(0, 255);
        b = b.clamp(0, 255);
        imgBuffer.setPixel(x, y, img.getColor(r, g, b));
      }
    }
    return imgBuffer;
  }


  List<Detection> _postProcess(List<double> output) {
    List<Detection> detections = [];
    List<double> scores = output;
    int predictedClassIndex = scores.indexOf(scores.reduce((curr, next) => curr > next ? curr : next));
    // Create a Detection object with the predicted class and score
    if (scores[predictedClassIndex] > 0.9) { // Adjust confidence threshold
      detections.add(
          Detection(
            label: _labels[predictedClassIndex], // Use the label from the list
            confidence: scores[predictedClassIndex],
            x: 0, // Placeholder values, adjust if needed
            y: 0,
            width: 0,
            height: 0,
          ));
    }
    return detections;
  }


///////////////////////////////////////////////////////

  bool correctAnswerDetected = false;

  _checkCorrectValue(String detectedLabel){
    if(detectedLabel.trim()==widget.questionEntity.correctValue!.trim()){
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



class Detection {
  final String label;
  final double confidence;
  final double x;
  final double y;
  final double width;
  final double height;

  Detection({
    required this.label,
    required this.confidence,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });
}

