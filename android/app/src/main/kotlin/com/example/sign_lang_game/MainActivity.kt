package com.example.sign_lang_game

import android.Manifest
import android.content.pm.PackageManager
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.plugin.common.MethodChannel
import io.flutter.embedding.engine.FlutterEngine
import androidx.annotation.NonNull


private const val MAIN_CHANNEL = "com.example.sign_lang_game/main_channel" // Optional channel for MainActivity
//private const val CHANNEL = "com.example.sign_lang_game/hand_landmark_channel"



private const val TAG = "MainActivity"
class MainActivity : FlutterActivity() {

    companion object {
        private const val CAMERA_PERMISSION_REQUEST_CODE = 1001
    }
    private var methodChannel: MethodChannel? = null
    private var mainMethodChannel: MethodChannel? = null



    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        flutterEngine
            .platformViewsController
            .registry
            .registerViewFactory(
                "hand_detection_view",
                HandDetectionViewFactory(this, flutterEngine.dartExecutor.binaryMessenger)
            )





        mainMethodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, MAIN_CHANNEL)
        mainMethodChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "requestCameraPermission" -> {
                    startPermissionCheck()
                    result.success(null)
                }
                // You can add other methods here if MainActivity needs to handle other Flutter calls
                else -> result.notImplemented()
            }
        }
    }



    private fun startPermissionCheck() {
        if (ContextCompat.checkSelfPermission(this, Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED) {
            mainMethodChannel?.invokeMethod("cameraPermissionGranted", null)

        } else {
            ActivityCompat.requestPermissions(this, arrayOf(Manifest.permission.CAMERA), CAMERA_PERMISSION_REQUEST_CODE);
        }
    }


    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == CAMERA_PERMISSION_REQUEST_CODE &&
            grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
            mainMethodChannel?.invokeMethod("cameraPermissionGranted", null)
        }
        else {
            mainMethodChannel?.invokeMethod("cameraPermissionDenied", null)
            // Handle denial
        }
    }


}
