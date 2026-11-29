#!/bin/bash
# Rhino Kreatif Kit: güncelleme kontrolü. Bu betiği sadece kit sorumlusu kullanır.
#
#   ./guncelle.sh                 her kaynağın yeni sürümü var mı bakar, değişenleri gösterir.
#                                 Hiçbir şeyi değiştirmez.
#   ./guncelle.sh --onayla REPO   o reponun yeni sürümünü skills.lock'a yazar.
#                                 Örnek: --onayla blader/humanizer
#   ./guncelle.sh --onayla-hepsi  bütün yeni sürümleri onaylar.
#                                 Önce değişiklikleri oku, sonra kullan.
#
# Onaydan sonra: git commit + push. Ekip "git pull && ./kur.sh --skill" ile alır.
set -u
KIT="$(cd "$(dirname "$0")" && pwd)"
LOCK="$KIT/skills.lock"
CACHE="$HOME/.cache/rhino-kreatif-kit/repos"
MOD="${1:-}"; HEDEF="${2:-}"
mkdir -p "$CACHE"

# Yeni sürümde eklenen satırlarda dikkat edilmesi gereken kalıplar
RISK='curl |wget |npx |pip install|npm install|brew install| -y( |$)|--yes|cookie|keychain|api[_-]?key|token|telemetry|analytics|https?://|rm -rf|sudo |eval\(|child_process'

degisen=0
for repo in $(grep -v '^\s*#' "$LOCK" | grep -v '^\s*$' | cut -d'|' -f1 | sort -u); do
  eski=$(grep "^$repo|" "$LOCK" | head -1 | cut -d'|' -f2)
  yeni=$(git ls-remote "https://github.com/$repo.git" HEAD 2>/dev/null | cut -f1)
  if [ -z "$yeni" ]; then echo "✗ $repo: erişilemedi (silinmiş ya da gizlenmiş olabilir)"; continue; fi
  if [ "$eski" = "$yeni" ]; then echo "✓ $repo: güncel"; continue; fi
  degisen=$((degisen+1))
  echo; echo "━━━ $repo: YENİ SÜRÜM ${eski:0:7} → ${yeni:0:7}"
  dir="$CACHE/$(echo "$repo" | tr '/' '_')"
  [ -d "$dir/.git" ] || { git init -q "$dir" && git -C "$dir" remote add origin "https://github.com/$repo.git"; }
  git -C "$dir" fetch -q --depth 1 origin "$eski" "$yeni" 2>/dev/null
  yollar=$(grep "^$repo|" "$LOCK" | cut -d'|' -f3 | sed 's|/\*$||' | sort -u)
  # shellcheck disable=SC2086
  ozet=$(git -C "$dir" diff --stat "$eski" "$yeni" -- $yollar 2>/dev/null | tail -15)
  if [ -z "$ozet" ]; then
    echo "  Kitin kullandığı skill dosyalarında değişiklik yok. Sadece reponun başka kısımları değişmiş, onaylamak güvenli."
  else
    echo "$ozet"
  fi
  # shellcheck disable=SC2086
  riskli=$(git -C "$dir" diff "$eski" "$yeni" -- $yollar 2>/dev/null | grep '^+' | grep -v '^+++' | grep -iE "$RISK" | head -12)
  if [ -n "$riskli" ]; then
    echo "  ⚠ Dikkat edilecek yeni satırlar (dikkatlice oku):"
    echo "$riskli" | cut -c1-160 | sed 's/^/    /'
  fi
  echo "  Tam fark: https://github.com/$repo/compare/$eski...$yeni"
  if [ "$MOD" = "--onayla-hepsi" ] || { [ "$MOD" = "--onayla" ] && [ "$HEDEF" = "$repo" ]; }; then
    sed -i '' "s#^$repo|$eski|#$repo|$yeni|#" "$LOCK"
    echo "  → onaylandı, skills.lock güncellendi"
  fi
done

if [ "$MOD" = "--onayla" ] || [ "$MOD" = "--onayla-hepsi" ]; then
  sed -i '' "s/^# Son onay tarihi: .*/# Son onay tarihi: $(date +%Y-%m-%d)/" "$LOCK"
fi
echo
if [ $degisen -eq 0 ]; then echo "Bütün kaynaklar güncel."
else echo "$degisen kaynakta yeni sürüm var. Okuduktan sonra: ./guncelle.sh --onayla <repo>"; fi
