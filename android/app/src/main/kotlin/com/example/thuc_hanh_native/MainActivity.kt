package com.example.thuc_hanh_native

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "hoc_tap/hello_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine){
        super.configureFlutterEngine(flutterEngine)

        // Thiết lập trình lắng nghe sự kiện từ Flutter gửi xuống
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler{
            call, result ->
            if(call.method == "layChuoiXinChao"){
                result.success("Xin chào từ Native")
            }
            else if(call.method == "tinhtong"){
                val soA = call.argument<Int>("a")?:0
                val soB = call.argument<Int>("b")?:0
                val tong = soA + soB
                result.success(tong)
            }
            else{
                result.notImplemented()
            }
        }
    }
}
