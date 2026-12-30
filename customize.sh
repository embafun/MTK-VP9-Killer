#!/system/bin/sh

ui_print " "
ui_print "  =========================================="
ui_print "             MTK VP9 KILLER v1.3            "
ui_print "             Author: Semih Eres             "
ui_print "  =========================================="
ui_print " "
ui_print "  [*] Cihaz ve ortam bilgileri kontrol ediliyor..."

DEVICE=$(getprop ro.product.device)
MODEL=$(getprop ro.product.model)
ANDROID_VER=$(getprop ro.build.version.release)
SOC=$(getprop ro.board.platform)

ui_print "      -> Cihaz  : $MODEL ($DEVICE)"
ui_print "      -> Android: $ANDROID_VER"
ui_print "      -> Platf. : $SOC"
ui_print " "
ui_print "  [*] MediaTek VP9 decoder kayitlari taraniyor..."

FOUND_ANY=0
PATCHED_COUNT=0

for SRC in /vendor/etc/media_codecs*.xml; do
  [ -f "$SRC" ] || continue

  if ! grep -Eq '^[[:space:]]*<MediaCodec[[:space:]].*name="(c2\.mtk\.vp9\.decoder(\.secure)?|OMX\.MTK\.VIDEO\.DECODER\.VP9(\.secure)?)"' "$SRC"; then
    continue
  fi

  BASENAME=$(basename "$SRC")
  mkdir -p "$MODPATH/vendor/etc" "$MODPATH/system/vendor/etc" ||
    abort "  [!] HATA: Overlay dizinleri olusturulamadi!"

  DST1="$MODPATH/vendor/etc/$BASENAME"
  DST2="$MODPATH/system/vendor/etc/$BASENAME"
  TMP="$DST1.tmp"

  awk '
    /^[ \t]*<MediaCodec[ \t]/ &&
    /name="(c2\.mtk\.vp9\.decoder(\.secure)?|OMX\.MTK\.VIDEO\.DECODER\.VP9(\.secure)?)"/ {
      if ($0 ~ /\/>[ \t\r]*$/ || $0 ~ /<\/MediaCodec>/) next
      skip=1
      next
    }
    skip {
      if ($0 ~ /<\/MediaCodec>/) skip=0
      next
    }
    { print }
    END { if (skip) exit 1 }
  ' "$SRC" > "$TMP" || {
    rm -f "$TMP"
    abort "  [!] HATA: $BASENAME islenirken XML yapisi tamamlanamadi!"
  }

  mv "$TMP" "$DST1" ||
    abort "  [!] HATA: $BASENAME overlay dosyasi olusturulamadi!"
  cp "$DST1" "$DST2" ||
    abort "  [!] HATA: $BASENAME ikinci overlay konumuna kopyalanamadi!"

  set_perm "$DST1" 0 0 0644 u:object_r:vendor_configs_file:s0
  set_perm "$DST2" 0 0 0644 u:object_r:vendor_configs_file:s0

  ui_print "      [+] Yamalandi: $BASENAME"
  FOUND_ANY=1
  PATCHED_COUNT=$((PATCHED_COUNT + 1))
done

if [ "$FOUND_ANY" -eq 0 ]; then
  ui_print " "
  abort "  [!] HATA: Hicbir media_codecs dosyasinda desteklenen MTK VP9 kaydi bulunamadi!"
fi

ui_print " "
ui_print "  [+] Toplam $PATCHED_COUNT dosya yamalandi."
ui_print "  [!] Cihazi yeniden baslatin. Gerekirse YouTube verilerini temizleyin."
ui_print "  =========================================="
ui_print " "
