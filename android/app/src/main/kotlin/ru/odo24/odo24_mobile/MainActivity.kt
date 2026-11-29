package ru.odo24.mobile

import android.net.Uri
import android.os.Build
import android.content.Intent
import androidx.annotation.NonNull
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity: FlutterFragmentActivity() {
  override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
    super.configureFlutterEngine(flutterEngine)

    MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "odo24/channel").setMethodCallHandler {
      call, result ->
        when (call.method) {
          "getSupportedAbis" -> {
            result.success(listOf<String>(*Build.SUPPORTED_ABIS))
          }
          "launchURL" -> {
            val urlArg: String? = call.argument("url")
            val urlIntent = Intent(
                Intent.ACTION_VIEW,
                Uri.parse(urlArg)
            )
            startActivity(urlIntent)
            result.success(null);
          }
          "openPDF" -> {
            val bytes: ByteArray? = call.argument("bytes")
            val fileName: String? = call.argument("fileName")

            if (bytes == null) {
              result.error("INVALID_ARGUMENT", "PDF data is empty", null)
            } else {
              try {
                openPDF(bytes, fileName ?: "service_book.pdf")
                result.success(null)
              } catch (e: Exception) {
                result.error("OPEN_PDF_ERROR", e.message ?: "Не удалось открыть PDF", null)
              }
            }
          }
          else -> result.notImplemented()
        }
    }
  }

  private fun openPDF(bytes: ByteArray, fileName: String) {
    val safeFileName = fileName.replace(Regex("[^A-Za-z0-9._-]"), "_").ifBlank { "service_book.pdf" }
    val file = File(cacheDir, safeFileName)
    file.writeBytes(bytes)

    val uri = FileProvider.getUriForFile(
      this,
      "${applicationContext.packageName}.provider",
      file
    )
    val intent = Intent(Intent.ACTION_VIEW).apply {
      setDataAndType(uri, "application/pdf")
      addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
    }
    startActivity(intent)
  }
}