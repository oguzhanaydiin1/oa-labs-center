# Sürüm notları

## 0.4.4

- Güncellemeler: "Güncellemeleri denetle" ve Yenilikler'deki Yenile düğmesi artık önce GitHub'a bakar. OA sunucusunun önbelleği eski kalsa bile yeni sürümler görünür.
- Yenilikler açılmazsa ekranda nedeni (hangi adres, hangi hata) küçük bir satırla yazılır.

## 0.4.3

- Pıtı bağlantısı: Windows'ta Pıtı (OA Labs masaüstü yol arkadaşı) açıksa yeni uygulama sürümlerini o da haber verir. Pıtı kapalıysa hiçbir şey değişmez.

## 0.4.2

- Güncelleme denetimi ve Yenilikler artık sürüm bilgisini OA sunucusundan alıyor. GitHub'ın saatlik istek sınırına takılınca güncellemeler görünmüyor, Yenilikler boş kalıyordu.
- "Güncellemeleri denetle" sonucu söylüyor: hepsi güncel, kaç güncelleme var ya da bilgi alınamadı. Başlığın altında son denetim saati görünüyor.
- Bağlantı yokken son bilinen sürüm bilgileri ve sürüm notları gösteriliyor.
- Yenilikler sekmesine geçince liste boşsa ya da eskidiyse kendiliğinden yeniden yükleniyor; "Tekrar dene" düğmesi eklendi.

## 0.4.1

- Destek → Uygulama hakkında: "Bir kahve ısmarla" düğmesi (Buy Me a Coffee)

## 0.4.0

- Açık tema: Hesap → Ayarlar → Tema: Koyu / Açık / Cihaz. "Cihaz" seçiliyse Windows'un ya da telefonun açık/koyu ayarına uyar
- Destek sayfasında "Uygulama hakkında" kartı: dönen OA Labs mührü, sürüm, sistem ve altyapı bilgisi

## 0.3.6

- Çıkışta ekranın donması için ikinci düzeltme: uygulama artık kapanırken hiçbir şey beklemeden anında sonlanıyor
- Kapanış adımları geçici klasördeki oa-center-kapanis.log dosyasına yazılıyor

## 0.3.5

- Saat yanındaki simgeden "Çıkış" denince ekran donup tıklamalar çalışmıyordu, düzeltildi
- Kapanırken bir adım takılırsa uygulama birkaç saniye içinde kendiliğinden kapanıyor

## 0.3.4

- "Güncellemeleri denetle" bazen "Denetleniyor…" yazısında takılı kalıyordu, düzeltildi
- Takılan indirmeler artık yarıda bırakılıp hata gösteriyor

## 0.3.3

- Yeni uygulama: Terazi (gelir gider takibi, beta) Keşfet'te

## 0.3.2

- Düzeltme: Android'de uygulama açılır açılmaz "sürekli duruyor" diye kapanıyordu (0.3.0 ve 0.3.1)

## 0.3.1

- Profil fotoğrafın artık görünüyor (oalabs.dev'de Hesabım'dan eklenen); Hesap ve ayarlar'dan değiştirme bağlantısı

## 0.3.0

- Uygulama sayfası: karta dokununca özellikler, ekran görüntüleri, sürüm bilgisi ve geçmişi; Kur, Aç, Güncelle, Kaldır
- Kaldır: uygulamayı OA Labs Center'dan kaldır (Windows'ta sessizce, Android'de sistemin onayıyla)
- Yenilikler: bütün OA uygulamalarının sürüm notları tek akışta, uygulamaya göre süzülebilir
- Cihazlarım: telefonunda ve bilgisayarında kurulu OA uygulamaları yan yana; öbür cihazına uzaktan kurdur (bilgisayar kendisi kurar, telefon onay ister)
- Destek: geri bildirim formu ve OA Labs'e ulaşma yolları (destek@oalabs.dev, sık sorulanlar, fikir panosu, yol haritası)
- Duyurular: OA Labs duyuruları ana sayfada ve bildirimde
- Deneme sürümlerini al: isteyen beta sürümleri de alır
- İngilizce: arayüz cihazın diline göre açılır; Hesap ve ayarlar'dan değiştirilebilir
- Android: günde bir kez güncellemeleri ve duyuruları denetleyip bildirim gösterir
- Uygulama listesi artık oalabs.dev/center/apps.json'dan geliyor

## 0.2.0

- Tek giriş: OA Labs Center'da giriş yapınca Pusula da girişli açılır (Windows'ta kendiliğinden, telefonda Pusula'daki "OA Labs Center ile giriş yap" ile). Pusula'da girdiysen Center da girişli açılır.
- Windows: arka planda çalışma. Pencere kapanınca saat yanındaki simgeye iner, Windows açılışında başlar, 6 saatte bir güncellemeleri denetler ve yenisi çıkınca bildirim gösterir.
- Windows: "Güncellemeleri kendiliğinden kur" ayarı. O an açık olan uygulamayı kapatmamak için ona dokunmaz, yalnız haber verir.
- Windows: OA Labs Center zaten açıkken yeniden başlatılırsa açık olan öne gelir.

## 0.1.1

- Düzeltme: telefonda alt menü ekranın tamamını kaplıyor, sayfalar görünmüyordu

## 0.1.0

İlk sürüm.

- Ana sayfa: kurulu OA Labs uygulamaları, sürümleri, "Aç" ve "Güncelle"
- Bekleyen güncellemeler tek yerde; Windows'ta "Hepsini güncelle"
- Keşfet: kurulu olmayan uygulamaları tek dokunuşla kur; yakında çıkacaklar için "Çıkınca haber ver"
- Hesabım: e-postaya gelen kodla giriş, hesabına bağlı cihazlar
- OA Labs Center kendini de günceller
