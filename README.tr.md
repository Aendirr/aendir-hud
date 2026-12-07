# aendir-hud

FiveM için sade, buzlu cam (glassmorphism) görünümlü oyuncu ve araç HUD'u. QBox, QBCore ve ESX ile çalışır.

[English](README.md)

## Özellikler

- Buzlu cam panelde animasyonlu halkalar: ses, can, zırh, açlık, susuzluk, stres, dayanıklılık, oksijen
- Ses halkası konuşma mesafeni gösterir, konuşurken parlar, telsizdeyken RADIO rozeti çıkar (pma-voice)
- Zırh, stres, dayanıklılık ve oksijen sadece gerektiğinde görünür; düşük değerler yanıp söner
- Araç paneli: hız, vites, devir çubuğu, yakıt, emniyet kemeri ve motor uyarısı
- Araçtayken yön, sokak ve bölge
- Minimap sadece araçta görünür (ayarlanabilir)
- Duraklatma menüsünde ve karakter seçiminden önce gizlenir
- `qbx_hud`'u silmeden yerine geçer: aendir-hud çalışırken `qbx_hud` durdurulur, aendir-hud kapanınca tekrar başlatılır
- Diller: English, Türkçe, Deutsch, Italiano, Русский, العربية, हिन्दी

## Gereksinimler

- [ox_lib](https://github.com/overextended/ox_lib)
- İsteğe bağlı: pma-voice, ox_fuel, qbx_seatbelt (varsa otomatik okunur)

## Kurulum

1. Klasör adı **`aendir-hud`** olmalı.
2. `server.cfg` içine ox_lib ve framework'ten sonra ekle:
   ```
   ensure aendir-hud
   ```
3. aendir-hud'un `qbx_hud`'u durdurup tekrar başlatabilmesi için `server.cfg` içine izin ver:
   ```
   add_ace resource.aendir-hud command.stop allow
   add_ace resource.aendir-hud command.ensure allow
   ```
4. `config.lua` içinde `Config.Locale` (`'tr'` yap), `Config.Framework` ve `Config.SpeedUnit` değerlerini ayarla.

Başka bir HUD'un yerine geçmesi için onun adını `Config.ReplaceResources` listesine yaz. Liste boş kalırsa mevcut HUD'unla yan yana çalışır.

## Ayarlar

- `Config.Status`: her halkayı aç/kapat.
- `Config.Vehicle`: yakıt, kemer, motor uyarısı, sokak gösterimi, düşük yakıt ve motor sınırları.
- `Config.Colors`: halka renkleri.
- `Config.MinimapOnFoot`: yürürken de minimap göster.
- `Config.UpdateInterval`: yaya ve araçta yenileme hızı (ms).

## Lisans

MIT
