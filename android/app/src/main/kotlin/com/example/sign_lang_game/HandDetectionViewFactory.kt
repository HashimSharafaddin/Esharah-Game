package com.example.sign_lang_game


import android.app.Activity
import android.content.Context
import androidx.lifecycle.LifecycleOwner
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory


class HandDetectionViewFactory(private val activity: Activity, private val messenger: BinaryMessenger) :
    PlatformViewFactory(StandardMessageCodec.INSTANCE) {

    override fun create(context: Context?, id: Int, args: Any?): PlatformView {
        val lifecycleOwner = activity as? LifecycleOwner
            ?: throw IllegalArgumentException("Activity is not a LifecycleOwner")

        return HandDetectionView(activity,messenger, lifecycleOwner)
    }

}


