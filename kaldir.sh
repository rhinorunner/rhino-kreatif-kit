#!/bin/bash
# Rhino Kreatif Kit: kaldırma
# Sadece kitin kurduğu skill'leri siler. Senin kendi skill'lerine ve programlara dokunmaz.
set -u
SKILLS="$HOME/.claude/skills"
MANIFEST="$SKILLS/.rhino-kreatif-kit.manifest"
[ -s "$MANIFEST" ] || { echo "Kitin kurduğu bir skill bulunamadı."; exit 0; }
echo "Şu $(wc -l < "$MANIFEST" | tr -d ' ') skill silinecek:"
tr '\n' ' ' < "$MANIFEST"; echo; echo
read -r -p "Devam edilsin mi? (e/h) " c
[ "$c" = "e" ] || { echo "Vazgeçildi."; exit 0; }
while read -r ad; do [ -n "$ad" ] && rm -rf "${SKILLS:?}/$ad"; done < "$MANIFEST"
rm -f "$MANIFEST"
echo "Skill'ler silindi."
echo "Programları da kaldırmak istersen (başka işlerde kullanılıyor olabilirler):"
echo "  brew uninstall ffmpeg-full yt-dlp whisper.cpp ghostscript poppler tesseract-lang && brew uninstall --cask libreoffice"
echo "  rm -rf ~/.cache/whisper-cpp ~/.cache/rhino-kreatif-kit"
