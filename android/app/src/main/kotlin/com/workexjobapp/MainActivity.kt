package com.workexjobapp

import android.media.MediaActionSound
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity(){
    private val CHANNEL = "camera/sound"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        MethodChannel(flutterEngine!!.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "playShutterSound") {
                val sound = MediaActionSound()
                sound.play(MediaActionSound.SHUTTER_CLICK)
                result.success(null)
            } else {
                result.notImplemented()
            }
        }
    }
}
