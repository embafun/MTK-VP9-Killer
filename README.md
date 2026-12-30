# MTK VP9 Killer

Systemless module for disabling selected MediaTek VP9 hardware decoder entries.

**Author:** Semih Eres
**License:** [MIT](LICENSE)
**Target managers:** KernelSU, Magisk, and APatch

## What it does

During installation, `customize.sh` scans `/vendor/etc/media_codecs*.xml` and
removes entries for the MediaTek Codec2 and legacy OMX VP9 decoders, including
their secure variants. It places the patched files in systemless overlay paths
under both `vendor/etc` and `system/vendor/etc`.

On devices where a buggy MediaTek VP9 decoder causes playback failures, hiding
that decoder may allow Android and video apps to select another available
decoder, such as AVC. This module cannot guarantee a particular resolution,
frame rate, codec selection, or fix for every device. Removing secure VP9
decoders may also affect apps that require secure VP9 playback.

## Installation

1. Download the module ZIP from the [Releases](../../releases) page.
2. Install it using KernelSU, Magisk, or APatch.
3. Reboot the device.
4. If YouTube continues using a previously cached fallback, clear its app data
   from Android Settings and test playback again.

## Verification and troubleshooting

- Check the device's codec list with a trusted codec-information app; the
  targeted MediaTek VP9 decoders should no longer be listed.
- Enable YouTube's playback statistics and check the reported codec. `avc1`
  indicates AVC playback, but the available resolution still depends on the
  device, app, network, and video.
- Installation stops with an error if no supported MediaTek VP9 entry is found
  in the scanned vendor XML files.
- To remove the change, disable or uninstall the module in the module manager
  and reboot.

## Compatibility notes

The module edits vendor codec XML entries only; it does not modify codec
binaries or force an AVC profile. Compatibility depends on the device's module
manager and overlay implementation. The module manager provides the systemless
mount layer; users should not need to enable or mount OverlayFS separately.
Back up important data and keep a recovery method available before installing
system modifications.

## Türkçe

### Genel bakış

Bu sistemsiz modül, kurulum sırasında `/vendor/etc/media_codecs*.xml`
dosyalarını tarar ve MediaTek Codec2 ile eski OMX VP9 çözücü kayıtlarını,
güvenli (secure) sürümleri dahil, overlay üzerinden devre dışı bırakır.

VP9 çözücüsünün sorun çıkardığı cihazlarda Android veya uygulamalar başka bir
çözücüye (ör. AVC) geçebilir. Belirli bir çözünürlük, kare hızı ya da codec
kullanımı garanti edilmez; sonuç cihaza, uygulamaya, ağa ve videoya bağlıdır.
Güvenli VP9 kayıtlarının kaldırılması, secure VP9 gerektiren uygulamaları da
etkileyebilir.

### Kurulum

1. Modül ZIP dosyasını [Releases](../../releases) sayfasından indirin.
2. KernelSU, Magisk veya APatch üzerinden yükleyin.
3. Cihazı yeniden başlatın.
4. YouTube eski bir fallback bilgisini kullanmaya devam ederse uygulama
   verilerini Android Ayarları'ndan temizleyip tekrar deneyin.

### Doğrulama ve kaldırma

- Güvenilir bir codec bilgi uygulamasıyla hedeflenen MediaTek VP9 çözücülerinin
  artık listelenmediğini kontrol edin.
- YouTube oynatma istatistiklerinde `avc1` görünmesi AVC kullanıldığını
  gösterir; ancak çözünürlük garantisi değildir.
- Kurulum sırasında desteklenen VP9 kaydı bulunamazsa işlem hata verir.
- Geri almak için modülü yöneticiden devre dışı bırakın veya kaldırın ve cihazı
  yeniden başlatın.
