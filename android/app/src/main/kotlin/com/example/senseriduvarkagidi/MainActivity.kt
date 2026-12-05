package com.benim.ilk.uygulamam.senseriduvarkagidi

import android.content.Context
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache

/**
 * Android 12+ duvar kağıdı değişince Material You renklerini yeniden hesaplar
 * ve aktiviteyi yeniden başlatır (manifestteki configChanges ile önlenemeyen
 * tema/overlay değişikliği). Varsayılan FlutterActivity bu sırada Flutter
 * motorunu da yok ettiği için uygulama splash'ten baştan açılıyor, kullanıcı
 * "uygulandı" mesajını göremiyordu.
 *
 * Çözüm: motor önbellekte tutulur ve yalnızca YAPILANDIRMA DEĞİŞİKLİĞİ
 * kaynaklı yeniden başlatmada korunur. Kullanıcı uygulamadan normal çıktığında
 * motor eskisi gibi yok edilir ve önbellekten silinir.
 */
class MainActivity : FlutterActivity() {

    override fun provideFlutterEngine(context: Context): FlutterEngine {
        val cache = FlutterEngineCache.getInstance()
        return cache.get(ENGINE_ID)
            ?: FlutterEngine(context.applicationContext).also { cache.put(ENGINE_ID, it) }
    }

    override fun shouldDestroyEngineWithHost(): Boolean = !isChangingConfigurations

    override fun onDestroy() {
        val engineWillBeDestroyed = !isChangingConfigurations
        super.onDestroy()
        if (engineWillBeDestroyed) {
            FlutterEngineCache.getInstance().remove(ENGINE_ID)
        }
    }

    private companion object {
        const val ENGINE_ID = "main_engine"
    }
}
