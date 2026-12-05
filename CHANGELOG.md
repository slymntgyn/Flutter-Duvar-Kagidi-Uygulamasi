# Değişiklik Günlüğü

## [1.2.0] - 2026-10-17
### Eklendi
- Yeni AI Stüdyo: koyu, sade tasarım; "Oluştur" butonu ve günlük hak her zaman altta görünür.
- Sonuç ekranı: duvar kağıdını kilit ekranı önizlemesiyle (saat + tarih) telefon çerçevesinde gösterir.
- "Yeniden" butonu: aynı fikirden farklı bir görsel üretir.
- "Bana fikir ver" ve 10 hazır ilham fikri; stiller görsel kartlar halinde.
- AI Stüdyo 10 dilde.
- Duvar kağıdı detayında "Önizle": görseli tam ekranda kilit ekranı (saat/tarih) veya ana ekran
  (uygulama simgeleri) üstünde gör, beğenirsen tek dokunuşla uygula.
- Ayarlar'a "Destek ve Topluluk": Uygulamayı Puanla, Arkadaşınla Paylaş, Telegram topluluğu
  (sunucudaki "TELEGRAM BUTON ACIK MI" ile açılıp kapanır).
- Ayarlar'a "Depolama": önbellek boyutunu gör ve tek dokunuşla temizle.

### Değişti
- Yazılan fikir üretimden önce İngilizce'ye çevrilip zenginleştiriliyor: Türkçe (karaktersiz yazılsa
  bile) fikirler artık konuya uygun görseller üretiyor.
- AI sağlayıcısı yanıt vermezse yedek sağlayıcıya otomatik geçiliyor.
- Hata mesajları türüne göre (internet, sınır, servis) açık ve 10 dilde; hatada hak düşmüyor.
- Paylaşım artık görselin kendisini + Play Store bağlantısını gönderiyor (eskiden ham sunucu adresi).
- Daha hızlı açılış: açılıştaki yapay beklemeler kaldırıldı, bağımsız istekler paralel; ana ekran
  listeyi ikinci kez indirmiyor (eskiden açılıştan sonra bir de "images yukleniyor" bekleniyordu).
- Izgaralardaki 4K görseller ekrana uygun boyutta çözülüyor: daha az bellek, daha akıcı kaydırma.

### Düzeltildi
- Aynı fikir her seferinde birebir aynı görseli üretiyordu (sabit seed).
- AI duvar kağıdı başarıyla uygulandığında "ayarlanamadı" hatası gösteriliyordu.
- Duvar kağıdı uygulandıktan sonra uygulama baştan açılıyordu (Android 12+).
- Pro kullanıcılara AI ekranında reklam gösteriliyordu.
- Premium ekranında belirli bir sağlayıcı markası vaat ediliyordu; sağlayıcıdan bağımsız hale getirildi.
- Keşfet'te görsellerin en-boy oranı bozuluyordu (bellek boyutu 800x1200'e zorlanıyordu).
- Ayarlar sekmesinde gereksiz geri oku ve listenin sonunun alt menünün altında kalması.
- Almanca gibi uzun dillerde "Pro'ya Yüksel" butonu taşıyordu.
- Release sürümünde sunucu cevapları (ayarlar dahil) cihaz loglarına yazılıyordu.

## [1.1.0] - 2026-07-11
### Eklendi
- Ücretsiz kullanıcılar artık günde 1 kez AI duvar kağıdı üretebilir.
- AI görsel üretimi NVIDIA yapay zekâsına (FLUX.1-schnell) taşındı — daha hızlı ve kaliteli sonuçlar.

### Değişti
- Premium ekranı yenilendi: daha net ve gerçekçi avantajlar.
- Uygulama sürümü artık ayarlarda otomatik güncelleniyor.

### Düzeltildi
- Alt menüde bazı cihazlarda görülen taşma sorunu giderildi.
- AI hata mesajları daha anlaşılır hale getirildi.
