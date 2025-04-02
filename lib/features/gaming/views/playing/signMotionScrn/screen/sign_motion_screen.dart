import 'package:auto_route/annotations.dart';
import 'package:camera/camera.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:sign_lang_game/config/colors.dart';
import 'dart:io';
import '../../../../../../config/strings.dart';
import '../../../../../../core/presentation/app_texts.dart';
import '../camera/yolovideo .dart';

@RoutePage()
class SignMotionScreen extends StatefulWidget {

  const SignMotionScreen({super.key});

  @override
  State<SignMotionScreen> createState() => _SignMotionScreenState();
}

class _SignMotionScreenState extends State<SignMotionScreen> {
  late CameraDescription cameraDescription;
  bool cameraIsAvailable = Platform.isAndroid || Platform.isIOS;
  Widget _currentScreen = Text("Press the button to start the camera.");
  String currentScreenName = "initial";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => initCamera());
  }

  Future<void> initCamera() async {
    try {
      if (cameraIsAvailable) {
        final List<CameraDescription> cameras = await availableCameras();
        if (cameras.isNotEmpty) {
          cameraDescription = cameras.first;
        } else {
          debugPrint("No cameras available.");
        }
      }
    } catch (e) {
      debugPrint("Failed to get available cameras: $e");
    }
  }

  void openYoloVideo() {
    if (!cameraIsAvailable) {
      debugPrint("Camera feature is not supported on your current platform");
      return;
    }
    setState(() {
      currentScreenName = "YOLO";
      _currentScreen = const YoloVideo();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        centerTitle: true,
        backgroundColor: colorPrimary,
        title: AppText(text: Strings.app_name.tr(), color: Colors.white, size: 24),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      backgroundColor: colorPrimary,
      body: Center(child:
      currentScreenName=="initial"?
          initialScreen() :
       YoloVideo()
      )
    );
  }

  Widget initialScreen(){
    return Visibility(
      visible: currentScreenName == "initial",
      child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text( "Open Camera", style: TextStyle(fontSize: 25,color: Colors.black ),),

            SizedBox(height: 50,),

            ElevatedButton(
              style: ButtonStyle(
                shape: MaterialStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                backgroundColor: MaterialStateProperty.all(colorPrimaryDark),
                padding: MaterialStateProperty.all(EdgeInsets.symmetric(horizontal: 15,vertical: 15)),),
              child:
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.camera_alt,size: 50,color: Colors.white,)
                ],
              ),
              onPressed: () {

                openYoloVideo();
              },
            )


          ],
        ),
    );
  }




}
