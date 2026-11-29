#!/bin/bash
# Rhino Kreatif Kit: kurulum ve eşitleme
# Kullanım:  ./kur.sh             programları ve skill'leri kurar ya da günceller
#            ./kur.sh --skill     sadece skill'leri eşitler (programlara dokunmaz)
# Tekrar tekrar çalıştırılabilir. Her seferinde skills.lock'taki onaylı sürüme eşitler.
set -u

KIT="$(cd "$(dirname "$0")" && pwd)"
SKILLS="$HOME/.claude/skills"
CACHE="$HOME/.cache/rhino-kreatif-kit/repos"
MANIFEST="$SKILLS/.rhino-kreatif-kit.manifest"
YEDEK="$HOME/.claude/skills-yedek/$(date +%Y%m%d-%H%M%S)"
WHISPER_MODEL="$HOME/.cache/whisper-cpp/ggml-large-v3-turbo.bin"
WHISPER_URL="https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-large-v3-turbo.bin"
SADECE_SKILL=0
[ "${1:-}" = "--skill" ] && SADECE_SKILL=1

bilgi() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
tamam() { printf '\033[1;32m ✓\033[0m %s\n' "$*"; }
uyari() { printf '\033[1;33m !\033[0m %s\n' "$*"; }
hata()  { printf '\033[1;31m ✗\033[0m %s\n' "$*" >&2; }

[ "$(uname)" = "Darwin" ] || { hata "Bu kit şimdilik sadece macOS için."; exit 1; }

# Homebrew bu oturumda PATH'te olmayabilir
for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do
  [ -x "$b" ] && eval "$("$b" shellenv)" && break
done

# ---------------------------------------------------------------- 1. Programlar
if [ $SADECE_SKILL -eq 0 ]; then
  if ! command -v brew >/dev/null 2>&1; then
    hata "Homebrew kurulu değil. Önce KURULUM.md'deki 1. adımı yap (şifre istiyor), sonra bu betiği tekrar çalıştır."
    exit 1
  fi
  bilgi "Homebrew istatistikleri kapatılıyor"
  brew analytics off >/dev/null 2>&1 && tamam "kapalı"

  bilgi "Programlar kuruluyor ya da güncelleniyor (ilk seferde 10-20 dakika sürebilir)"
  if brew list --formula 2>/dev/null | grep -qx ffmpeg; then
    uyari "Düz 'ffmpeg' kurulu. Altyazı gömemediği için yerine 'ffmpeg-full' kuruluyor."
    brew uninstall --ignore-dependencies ffmpeg >/dev/null 2>&1
  fi
  if HOMEBREW_NO_ENV_HINTS=1 brew bundle --file="$KIT/Brewfile"; then tamam "programlar hazır"; else uyari "Bazı programlar kurulamadı, yukarıdaki çıktıya bak."; fi
  # ffmpeg-full "keg-only" geliyor, yani kendiliğinden "ffmpeg" komutu olmuyor. Elle bağla.
  if ! [ "$(readlink "$(brew --prefix)/bin/ffmpeg" 2>/dev/null | grep -c ffmpeg-full)" = "1" ]; then
    brew link --force --overwrite ffmpeg-full >/dev/null 2>&1 && tamam "ffmpeg-full, 'ffmpeg' komutu olarak bağlandı"
  fi

  if ! command -v node >/dev/null 2>&1; then
    bilgi "Node.js bulunamadı, kuruluyor (Hyperframes, Anatomy ve Remotion için)"
    brew install node && tamam "node hazır"
  else
    tamam "node $(node --version)"
  fi

  if [ ! -s "$WHISPER_MODEL" ]; then
    bilgi "Whisper Türkçe modeli indiriliyor (~1,6 GB, bir kerelik)"
    mkdir -p "$(dirname "$WHISPER_MODEL")"
    if curl -fL --retry 3 -o "$WHISPER_MODEL.part" "$WHISPER_URL"; then
      mv "$WHISPER_MODEL.part" "$WHISPER_MODEL" && tamam "model hazır"
    else
      hata "Model indirilemedi. İnternet bağlantını kontrol edip betiği tekrar çalıştır."
    fi
  else
    tamam "Whisper modeli zaten var"
  fi

  [ -d "/Applications/Google Chrome.app" ] || uyari "Google Chrome yok. Anatomy çizimlerini kontrol ederken Chrome kullanıyor."
fi

# ---------------------------------------------------------------- 2. Skill'ler
command -v git >/dev/null 2>&1 || { hata "git bulunamadı. Terminal'de 'xcode-select --install' çalıştır."; exit 1; }
mkdir -p "$SKILLS" "$CACHE"
touch "$MANIFEST"
YENI_MANIFEST="$(mktemp)"
YEDEKLENEN=0

repo_hazirla() {  # $1 repo  $2 sha  -> cache klasörünü yazar
  # Reponun tamamını değil, sadece skills.lock'ta geçen klasörleri indirir (sparse + partial clone)
  local dir="$CACHE/$(echo "$1" | tr '/' '_')"
  if [ ! -d "$dir/.git" ]; then
    git init -q "$dir" && git -C "$dir" remote add origin "https://github.com/$1.git" || return 1
    git -C "$dir" config remote.origin.promisor true
    git -C "$dir" config remote.origin.partialclonefilter blob:none
  fi
  # shellcheck disable=SC2046
  git -C "$dir" sparse-checkout set --no-cone $(sparse_yollar "$1") >/dev/null 2>&1 || return 1
  if [ "$(git -C "$dir" rev-parse HEAD 2>/dev/null)" != "$2" ]; then
    git -C "$dir" fetch -q --depth 1 --filter=blob:none origin "$2" && git -C "$dir" checkout -q --force FETCH_HEAD || return 1
  else
    git -C "$dir" checkout -q --force HEAD || return 1
  fi
  echo "$dir"
}

sparse_yollar() {  # $1 repo -> skills.lock'taki o repoya ait klasörlerin sparse desenleri
  grep "^$1|" "$KIT/skills.lock" | while IFS='|' read -r _ _ yol _ haric _; do
    yol="${yol%/\*}"
    if [ "$yol" = "." ]; then
      if [ "${haric:0:1}" = "@" ]; then echo "${haric:1}" | tr ',' '\n' | sed 's|^|/|'
      else echo '/*'; fi
    else
      echo "/$yol/"
    fi
  done | sort -u
}

skill_kopyala() {  # $1 kaynak klasör  $2 hedef ad  $3 hariç listesi
  local src="$1" ad="$2" haric="$3" dst="$SKILLS/$2"
  [ -f "$src/SKILL.md" ] || { uyari "$ad: SKILL.md bulunamadı, atlandı"; return; }
  # Kit dışından gelen aynı adlı bir skill varsa ezmeden önce yedekle
  if [ -e "$dst" ] && ! grep -qx "$ad" "$MANIFEST"; then
    mkdir -p "$YEDEK" && mv "$dst" "$YEDEK/" && YEDEKLENEN=$((YEDEKLENEN+1))
  fi
  rm -rf "$dst.yeni" && mkdir -p "$dst.yeni"
  if [ "${haric:0:1}" = "@" ]; then
    local IFS=','
    for parca in ${haric:1}; do [ -e "$src/$parca" ] && cp -R "$src/$parca" "$dst.yeni/"; done
  else
    local args=(--exclude .git --exclude .DS_Store)
    local IFS=','
    for parca in $haric; do [ -n "$parca" ] && args+=(--exclude "$parca"); done
    unset IFS
    rsync -a "${args[@]}" "$src/" "$dst.yeni/"
  fi
  find "$dst.yeni" \( -name '*.test.mjs' -o -name '*.test.js' -o -name '*.test.ts' -o -name '__pycache__' \) -prune -exec rm -rf {} + 2>/dev/null
  rm -rf "$dst" && mv "$dst.yeni" "$dst"
  echo "$ad" >> "$YENI_MANIFEST"
}

bilgi "Skill'ler onaylı sürümlerine eşitleniyor"
SAYI=0
while IFS='|' read -r repo sha yol hedef haric lisans; do
  case "$repo" in ''|\#*) continue ;; esac
  dir="$(repo_hazirla "$repo" "$sha")" || { hata "$repo indirilemedi"; continue; }
  if [ "${yol%/\*}" != "$yol" ]; then
    for alt in "$dir/${yol%/\*}"/*/; do
      [ -f "$alt/SKILL.md" ] || continue
      skill_kopyala "${alt%/}" "$(basename "$alt")" "$haric"; SAYI=$((SAYI+1))
    done
  else
    skill_kopyala "$dir/$yol" "$hedef" "$haric"; SAYI=$((SAYI+1))
  fi
done < "$KIT/skills.lock"

# Kitin kendi skill'leri (yönlendirici vb.)
for alt in "$KIT"/skills/*/; do
  [ -f "$alt/SKILL.md" ] || continue
  skill_kopyala "${alt%/}" "$(basename "$alt")" ""; SAYI=$((SAYI+1))
done

# Listeden çıkarılan, ama daha önce kitin kurduğu skill'leri kaldır
while read -r eski; do
  [ -n "$eski" ] && ! grep -qx "$eski" "$YENI_MANIFEST" && rm -rf "${SKILLS:?}/$eski" && uyari "$eski kitten çıkarıldı, silindi"
done < "$MANIFEST"
sort -u "$YENI_MANIFEST" > "$MANIFEST" && rm -f "$YENI_MANIFEST"
tamam "$SAYI skill kurulu"
[ $YEDEKLENEN -gt 0 ] && uyari "Aynı adlı $YEDEKLENEN eski skill şuraya yedeklendi: $YEDEK"

# ---------------------------------------------------------------- 3. Ayarlar
if [ -f "$SKILLS/hyperframes/scripts/plugin-cli.mjs" ] && command -v node >/dev/null 2>&1; then
  bilgi "HyperFrames kullanım bildirimleri kapatılıyor (müşteri işi HeyGen'e gitmesin)"
  (cd "$HOME" && node "$SKILLS/hyperframes/scripts/plugin-cli.mjs" telemetry disable >/dev/null 2>&1) && tamam "kapalı" || uyari "kapatılamadı. KURULUM.md'deki elle kapatma adımına bak."
fi

# ---------------------------------------------------------------- 4. Kontrol
if [ $SADECE_SKILL -eq 0 ]; then
  bilgi "Kontrol"
  for t in ffmpeg ffprobe yt-dlp whisper-cli gs pdftoppm tesseract soffice python3 node; do
    command -v "$t" >/dev/null 2>&1 && tamam "$t" || uyari "$t bulunamadı"
  done
  ffmpeg -hide_banner -filters 2>/dev/null | grep -qw subtitles && tamam "ffmpeg altyazı gömebiliyor" || uyari "ffmpeg altyazı gömemiyor (ffmpeg-full olmalı)"
  tesseract --list-langs 2>/dev/null | grep -qx tur && tamam "OCR Türkçe biliyor" || uyari "OCR Türkçe paketi eksik"
  [ -s "$WHISPER_MODEL" ] && tamam "Whisper modeli" || uyari "Whisper modeli eksik"
fi

echo
tamam "Bitti. Claude'da YENİ bir oturum aç; skill'ler o zaman yüklenir."
