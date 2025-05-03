package com.example.sign_lang_game


import android.Manifest
import android.annotation.SuppressLint
import android.app.Activity
import android.content.Context
import android.content.pm.PackageManager
import android.util.Log
import android.view.LayoutInflater
import android.view.View
import android.widget.FrameLayout
import android.widget.Toast
import androidx.camera.core.AspectRatio
import androidx.camera.core.Camera
import androidx.camera.core.CameraSelector
import androidx.camera.core.ImageAnalysis
import androidx.camera.core.ImageProxy
import androidx.camera.core.Preview
import androidx.camera.lifecycle.ProcessCameraProvider
import androidx.camera.view.PreviewView
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import androidx.lifecycle.LifecycleOwner
import com.google.mediapipe.tasks.vision.core.RunningMode
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.platform.PlatformView
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors


private const val TAG = "HandDetectionView"
private const val CHANNEL = "com.example.sign_lang_game/hand_landmark_channel"
class HandDetectionView(context: Context,
                        messenger: BinaryMessenger,
                        private val lifecycleOwner: LifecycleOwner) : FrameLayout(context), PlatformView {

    private val CAMERA_PERMISSION_REQUEST_CODE = 1001

    private val mActivity: Activity? = context as? Activity

    private val overlay: OverlayView
    private var handLandmarkerHelper: HandLandmarkerHelper? = null
    private var cameraExecutor: ExecutorService
    private var previewView: PreviewView
    private var imageAnalysis: ImageAnalysis? = null
    private var cameraProvider: ProcessCameraProvider? = null
    private var camera: Camera? = null
    private val methodChannel: MethodChannel = MethodChannel(messenger, CHANNEL)



    init {
        LayoutInflater.from(context).inflate(R.layout.detection_view, this, true)
        overlay = findViewById(R.id.overlay)
        previewView = findViewById(R.id.previewView) // Make sure you have this in your layout
        previewView.implementationMode = PreviewView.ImplementationMode.COMPATIBLE
        cameraExecutor = Executors.newSingleThreadExecutor()
        setupMethodChannel()
    }


    private fun setupMethodChannel() {
        methodChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "startDetection" -> {
                    startHandDetection()
                    result.success(null)
                }

                "stopDetection" -> {
                    stopHandDetection()
                    result.success(null)
                }

                else -> result.notImplemented()
            }
        }
        setupHandLandMarker()

    }




    private fun startHandDetection() {
        if (ContextCompat.checkSelfPermission(mActivity!!, Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED) {
            setUpCamera()
        }
        else {
            ActivityCompat.requestPermissions(
                mActivity, arrayOf(Manifest.permission.CAMERA),
                CAMERA_PERMISSION_REQUEST_CODE
            );
        }
    }


    private fun stopHandDetection() {
        imageAnalysis?.clearAnalyzer()
    }



    private fun setupHandLandMarker() {

        cameraExecutor = Executors.newSingleThreadExecutor()


        cameraExecutor.execute {
            handLandmarkerHelper = HandLandmarkerHelper(
                context = context,
                runningMode = RunningMode.LIVE_STREAM,
                handLandmarkerHelperListener = object : HandLandmarkerHelper.LandmarkerListener {
                    override fun onError(error: String, errorCode: Int) {

                        mActivity?.runOnUiThread {
                            Toast.makeText(mActivity, error, Toast.LENGTH_SHORT).show()
                            if (errorCode == HandLandmarkerHelper.GPU_ERROR) {

                            }
                        }
                    }

                    override fun onResults(resultBundle: HandLandmarkerHelper.ResultBundle) {

                        val result = resultBundle.results.firstOrNull() ?: return
                        val handLandmarks = result.landmarks()
                        // Format landmarks into List<List<Map<String, Double>>>
                        val landmarksList = handLandmarks.map { hand ->
                            hand.map { landmark ->
                                mapOf(
                                    "x" to landmark.x().toDouble(),
                                    "y" to landmark.y().toDouble(),
                                    "z" to landmark.z().toDouble()
                                )
                            }
                        }

                        mActivity?.runOnUiThread {
//                            Pass necessary information to OverlayView for drawing on the canvas
                            overlay.setResults(
                                resultBundle.results.first(),
                                resultBundle.inputImageHeight,
                                resultBundle.inputImageWidth,
                                RunningMode.LIVE_STREAM
                            )
//                             Force a redraw
                            overlay.bringToFront()
                            overlay.invalidate()
                            methodChannel.invokeMethod("onHandLandmarksDetected",  landmarksList)


                        }
                    }

                }
            )
        }


    }


    private fun setUpCamera() {
        val cameraProviderFuture = ProcessCameraProvider.getInstance(mActivity!!)
        cameraProviderFuture.addListener(
            {
                cameraProvider = cameraProviderFuture.get()
                // Build and bind the camera use cases
                bindCameraUseCases()
            }, ContextCompat.getMainExecutor(mActivity)
        )
    }

    // Declare and bind preview, capture and analysis use cases
    @SuppressLint("UnsafeOptInUsageError")
    private fun bindCameraUseCases() {

        cameraExecutor = Executors.newSingleThreadExecutor()

        // CameraProvider
        val cameraProvider = cameraProvider ?: throw IllegalStateException("Camera initialization failed.")

        val preview = Preview.Builder().build()
        val previewView = findViewById<PreviewView>(R.id.previewView)

        // ImageAnalysis. Using RGBA 8888 to match how our models work
        imageAnalysis =
            ImageAnalysis.Builder().setTargetAspectRatio(AspectRatio.RATIO_4_3)
                .setBackpressureStrategy(ImageAnalysis.STRATEGY_KEEP_ONLY_LATEST)
                .setOutputImageFormat(ImageAnalysis.OUTPUT_IMAGE_FORMAT_RGBA_8888)
                .build()
                // The analyzer can then be assigned to the instance
                .also {
                    it.setAnalyzer(cameraExecutor) { image ->
                        detectHand(image)
                    }
                }
        // Must unbind the use-cases before rebinding them
        cameraProvider.unbindAll()

        try {
            // A variable number of use-cases can be passed here -
            // camera provides access to CameraControl & CameraInfo

            camera = cameraProvider.bindToLifecycle(
                lifecycleOwner,
                CameraSelector.DEFAULT_FRONT_CAMERA,
                preview,
                imageAnalysis
            )

            // Attach the viewfinder's surface provider to preview use case
            preview.setSurfaceProvider(previewView.surfaceProvider)
        } catch (exc: Exception) {
            Log.e(TAG, "Use case binding failed", exc)
        }
    }




    private fun detectHand(imageProxy: ImageProxy) {
        handLandmarkerHelper?.detectLiveStreamNew(
            imageProxy = imageProxy,
            isFrontCamera = true
        )
    }

    override fun getView(): View {
        return this
    }

    override fun dispose() {
        stopHandDetection()
        cameraExecutor.shutdown() // Shutdown the executor
    }






}