# Rhino Kreatif Kit

Claude'a video, görsel, sunum, web, kampanya ve araştırma işlerini yaptıran araç paketi. Kurduktan sonra Claude'a **iyi bir brief vermen yeterli**. Hangi aracı kullanacağına Claude kendisi karar verir. Para harcayacağı, dışarıya bir şey göndereceği ya da hukuki risk gördüğü durumlarda önce sana sorar.

---

## İçinde ne var?

| Alan | Neler yapabilir | Araçlar |
|---|---|---|
| 🎬 **Video** | Reels/TikTok senaryosu, storyboard ve çekim listesi, ham çekimden kurgu, otomatik Türkçe altyazı, animasyonlu video, referans video analizi | short-form-video-script, scripting-and-storyboarding, video-kurgu, Hyperframes (9 skill), Motion Design, Watch, ffmpeg, whisper.cpp, yt-dlp, Remotion, GSAP |
| 🎨 **Tasarım** | Site ve arayüz tasarımı, teslim öncesi arayüz denetimi, banner, poster, logo ve kimlik, etkileşimli teknik çizim | UI UX Pro Max (7 skill), Frontend Design, Web Design Guidelines, Canvas Design, Anatomy |
| ✍️ **Metin ve pazarlama** | Kampanya, slogan, caption, reklam metni, e-posta, lansman, PR, fiyatlandırma, pazarlama psikolojisi | 53 pazarlama skill'i, Humanizer |
| 🎤 **Sunum** | Sunumun hikâyesini kurmak, müşteriye ve yöneticiye sunuma hazırlık, prova, soru-cevap, sahne heyecanı | presentation-design, public-speaking, executive-communication, sunum-yayin |
| 🔍 **Araştırma ve SEO** | Rakip analizi, son 30 günün gündemi, SEO ve AI arama denetimi, analitik, A/B test | Last30Days, seo-audit, ai-seo, competitor-profiling… |
| 📄 **Ofis** | Teklif ve tabloyu PDF'e çevirme, sunum önizlemesi, PDF küçültme, görselden Türkçe yazı okuma | LibreOffice, Ghostscript, Poppler, Tesseract |
| 🧠 **Çalışma** | Konu öğrenme, kısa cevap modu, kod kuralları, klasör düzeni | Teach, Caveman, Karpathy kuralları, File Organizer |
| 🧭 **Yönlendirici** | Brief'i okur, doğru aracı seçer, kritik durumda sorar, teslimden önce kontrol eder | rhino-kreatif |

Toplam **89 skill** ve **9 program**.

### İki parça: kit ve Rhino eklentileri

Araçlar iki ayrı yerden geliyor. İkisine de ihtiyacın var:

| | **Rhino Kreatif Kit** (bu depo) | **Rhino eklentileri ve RhinoAI** (claude.ai) |
|---|---|---|
| İçinde | 89 genel skill, 9 program, yönlendirici | `video-kurgu`, `rhino-ofis` (teklif, Excel, metin yazımı, birikim), `marka-dili`, `sunum-yayin`, Remotion, Obsidian ve RhinoAI bağlantısı (marka kiti, görsel, tasarım ve video üretimi, arşiv, toplantılar) |
| Nerede durur | Senin bilgisayarında | Rhino'nun claude.ai hesabında. Bilgisayara kurulmaz. |
| Nasıl gelir | Aşağıdaki kurulum adımlarıyla, bir kez | Rhino organizasyonuna üye olunca, yöneticinin açmasıyla |
| Güncelleme | Tek komut, bkz. [Güncel tutma](#güncel-tutma) | Otomatik |

Rhino'nun araçları müşteri verisine ve kredili servislere dokunduğu için herkese açık bu depoda değil, giriş gerektiren claude.ai hesabında duruyor. Kit onlarla birlikte çalışır ve müşteri işinde **önce onları kullanır**.

### Kurulum gerektirmeyenler

Bunlar için hiçbir şey yapman gerekmiyor:

| İsim | Ne işe yarar | Nasıl kullanılır |
|---|---|---|
| **Remotion** | React koduyla, veriden ya da şablondan çok sayıda video | Brief gerektirince Claude `npx` ile o an çağırır |
| **GSAP** | Animasyon kütüphanesi | HyperFrames videolarının altında zaten çalışıyor |
| **Skill Creator** ve Anthropic skill'leri (`docx`, `xlsx`, `pptx`, `pdf`, `deep-research`) | Kendi skill'ini yazdırma, Office dosyaları, PDF, kaynaklı araştırma | Her Claude hesabında hazır. Örneğin "şunu yapan bir skill yap" de |
| [roadmap.sh](https://roadmap.sh/ai-engineer) | AI Engineer, Prompt Engineering, AI Agents öğrenme haritaları | Tarayıcıda aç ya da Claude'a "roadmap.sh'taki prompt engineering haritasına göre anlat" de |
| [System Prompts](https://github.com/x1xhlol/system-prompts-and-models-of-ai-tools) | Diğer yapay zeka araçlarının talimat örnekleri | İyi prompt örneği görmek için göz at |
| [Awesome Claude Skills](https://github.com/ComposioHQ/awesome-claude-skills) | 1000'den fazla skill'in listesi | Göz at. Beğendiğin bir skill'i kendin kurma, kit sorumlusuna öner. İncelenip kite eklenir, böylece herkese gelir |

---

## Gereksinimler

- Mac (Apple Silicon önerilir)
- Claude masaüstü uygulaması, **Rhino organizasyonundaki** hesabınla giriş yapılmış. Kişisel bir hesapla Rhino eklentileri gelmez.
- Yaklaşık **5 GB** boş alan
- Bir kerelik **Mac şifresi**. Sadece Homebrew kurulurken gerekiyor.

---

## Kurulum (yaklaşık 20-30 dakika, çoğu indirme beklemesi)

### 1. Homebrew'u kur (bilgisayarında yoksa)

Homebrew, Mac için bir program yükleyicisi. Var mı diye bakmak için Terminal'i aç (⌘ + boşluk, "Terminal" yaz) ve şunu çalıştır:

```bash
brew --version
```

"command not found" diyorsa Homebrew'u kur:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

- Şifre isterse Mac giriş şifreni yaz. Yazarken ekranda hiçbir şey görünmez, bu normal.
- Kurulum bitince en altta **"Next steps"** bölümü çıkar. Oradaki 2-3 komutu sırayla çalıştır. **Bu adımı atlarsan `brew` bulunamaz.**
- Şirket bilgisayarında Homebrew'a izin yoksa BT'ye sor.

### 2. Kiti bilgisayarına al

Kit herkese açık bir GitHub deposunda duruyor: **[github.com/rhinorunner/rhino-kreatif-kit](https://github.com/rhinorunner/rhino-kreatif-kit)**. GitHub hesabı gerekmiyor.

Terminal'e şunu yapıştır:

```bash
git clone https://github.com/rhinorunner/rhino-kreatif-kit.git ~/rhino-kreatif-kit
```

"git" için bir kurulum penceresi açılırsa (Xcode Command Line Tools) **Yükle** de, bitince komutu tekrar çalıştır.

*Komut kullanmak istemezsen:* Depo sayfasında yeşil **Code → Download ZIP** butonuna bas. İnen klasörü ana klasörüne taşı ve adını `rhino-kreatif-kit` yap. Bu yolda her güncellemede zip'i yeniden indirmen gerekir.

### 3. Kurulum betiğini çalıştır

```bash
cd ~/rhino-kreatif-kit && ./kur.sh
```

Betik şunları yapar:
- Programları kurar.
- Whisper'ın Türkçe modelini indirir (~1,6 GB).
- 89 skill'i onaylı sürümleriyle kurar.
- Gizlilik ayarlarını yapar: Homebrew istatistiklerini ve HyperFrames bildirimlerini kapatır.
- En sonunda her şeyi kontrol edip ✓ ya da ! ile listeler.

Aynı adlı bir skill'in zaten varsa silinmez, `~/.claude/skills-yedek/` klasörüne yedeklenir.

### 4. Claude'da yeni bir oturum aç

Skill'ler oturum açılırken yüklenir. Kurulumdan sonra **yeni bir oturum** aç.

### 5. Rhino eklentilerini kontrol et

Yeni oturumda Claude'a şunu yaz:

> Rhino eklentilerim ve RhinoAI bağlantım açık mı? video-kurgu, rhino-ofis, marka-dili, sunum-yayin ve RhinoAI araçlarını görüyor musun?

Claude hangilerinin geldiğini, hangilerinin eksik olduğunu söyler.

- **Hepsi varsa:** Kurulum tamam.
- **Eksik varsa:** Eksik olanların adını **yöneticiye** ilet. Yönetici bunları claude.ai'de organizasyon ayarlarından sana açar. Sonra yeni bir oturum aç.
- **RhinoAI görünmüyorsa:** Claude ayarlarındaki bağlantılar bölümünde Rhino bağlantısının açık ve bağlı olduğunu kontrol et.

Eksik bir eklenti işi durdurmaz. Claude o işi kitteki genel skill'lerle yapar ve sana neyin eksik olduğunu söyler. Ama Rhino'ya özgü işler (antetli teklif, marka kiti, sunum yayını, kredili üretim) eklenti olmadan yapılamaz.

---

## Kullanım: iyi bir brief nasıl verilir?

Bilmen gereken tek bir şablon var. Ne kadarını yazarsan o kadar az soru gelir:

```
[İş]: ne istiyorsun (reels, afiş, sunum, caption…)
[Müşteri/marka + proje kodu]: kimin için (R1356 gibi)
[Kanal/format]: nerede yayınlanacak (Instagram reels, LinkedIn, web…)
[Amaç ve kitle]: ne için, kime
[Ton/referans]: nasıl hissettirsin, örnek bir link ya da dosya
[Malzeme]: varsa dosyalar (video, logo, metin)
[Teslim]: ne zaman, kaç alternatif
```

**Örnekler:**

> R1356 için işe alım reels'i yap. Ham röportaj çekimleri ~/Desktop/cekimler klasöründe. Instagram'da yayınlanacak, 30 saniye, genç mühendis adayları hedef. Enerjik ama kurumsal. Türkçe altyazı olsun.

> Borusan Burada için LinkedIn'de yeni ofis açılışı duyurusu yaz. Proje R1402. 3 alternatif istiyorum, biri kısa olsun.

> Bu landing page'i incele ve dönüşümü artırmak için öneriler ver: https://… Önce SEO, sonra metin.

> "Yapay zeka destekli işe alım" konusunda son 30 günde Reddit, X ve YouTube'da neler konuşulmuş? Bizim ajans için içerik fikri çıkar.

> Bir API isteğinin sunucuya nasıl gittiğini anlatan etkileşimli bir çizim yap. Müşteri sunumunda kullanacağım.

### Claude ne zaman sana sorar?

Teknik seçimleri, yani hangi araç, hangi format ve hangi ayar, Claude kendisi yapar. Şu durumlarda **mutlaka önce sorar**:

- 💳 **Kredi ya da para harcayacaksa.** Örneğin AI ile görsel ya da video üretimi. Proje kodu ve tahmini krediyi söyler.
- ☁️ **Müşteri materyalini dış bir servise gönderecekse.** Varsayılan her zaman bilgisayarda çalışan araçlardır.
- 📤 **Dışarıya bir şey gönderecek ya da yayınlayacaksa.** E-posta, Teams, paylaşım linki.
- 🔐 **Hesap, şifre, çerez ya da anahtar gerekiyorsa.** Şifreleri hiçbir zaman Claude girmez, sen girersin.
- 🗑️ **Bir şey silecek ya da üzerine yazacaksa.**
- ⚖️ **Hukuki risk gördüyse.** Gerçek kişiye benzeyen AI insan, lisansı belirsiz müzik, AI etiketi zorunluluğu, rakibi kötüleme.
- 🧭 **Brief marka kitiyle ya da müşterinin önceki isteğiyle çelişiyorsa.**

---

## Güncel tutma

**Ekip üyeleri:** Kit sorumlusu "yeni sürüm var" dediğinde Terminal'e şunu yapıştır:

```bash
cd ~/rhino-kreatif-kit && git pull && ./kur.sh --skill
```

- Bu komut sadece skill'leri ve yönlendiriciyi günceller. Bir dakika sürer, çoğu güncelleme için yeterlidir.
- Duyuruda **"program da değişti"** yazıyorsa `--skill` olmadan çalıştır: `cd ~/rhino-kreatif-kit && git pull && ./kur.sh`
- Zip ile kurduysan zip'i yeniden indir, eski klasörün yerine koy ve sadece `./kur.sh --skill` çalıştır.
- Bitince Claude'da **yeni bir oturum** aç. Yeni skill'ler ancak o zaman yüklenir.

Programları da ayda bir güncelle. `brew upgrade` yerine bunu kullan, çünkü `brew upgrade` ffmpeg bağlantısını koparabiliyor. `kur.sh` hem günceller hem bağlantıyı düzeltir:

```bash
cd ~/rhino-kreatif-kit && brew update && ./kur.sh
```

**Kit sorumlusu:** Ayda bir kaynakları kontrol et:

```bash
./guncelle.sh
```

- Betik her skill kaynağında yeni sürüm olup olmadığına bakar.
- Değişen dosyaları ve **dikkat edilmesi gereken yeni satırları** gösterir: yeni bir internet adresi, kurulum komutu, anahtar ya da çerez kullanımı.
- Okuyup uygun bulduğun reponun yeni sürümünü onayla: `./guncelle.sh --onayla <repo>`.
- Ardından değişikliği commit edip ekibe duyur.

Skill'ler hiçbir zaman kendiliğinden güncellenmez. Her yeni sürüm önce bir kişinin kontrolünden geçer. Bu bilinçli bir tercih: bazı skill'ler internete bağlanıyor ya da kod çalıştırıyor.

---

## Sorun giderme

| Sorun | Çözüm |
|---|---|
| `brew: command not found` | Homebrew kurulumundaki "Next steps" komutlarını çalıştır ya da Terminal'i kapatıp aç |
| Claude skill'i görmüyor | Yeni bir oturum aç. Hâlâ yoksa `./kur.sh --skill` |
| `ffmpeg` bulunamıyor ya da altyazı gömülmüyor | `brew link --force --overwrite ffmpeg-full` ya da `./kur.sh` betiğini tekrar çalıştır. Düz `ffmpeg` kuruluysa önce `brew uninstall ffmpeg` |
| Terminal panelinde şifre ya da anahtar yapıştırılamıyor | Mac'in kendi Terminal uygulamasını kullan |
| HyperFrames bildirim izni istiyor | Reddet. Kapatmak için: `node ~/.claude/skills/hyperframes/scripts/plugin-cli.mjs telemetry disable` |
| RhinoAI araçları çalışmıyor | Claude ayarlarında Rhino connector'ının bağlı olduğunu kontrol et |
| `video-kurgu`, `rhino-ofis`, `marka-dili` ya da `sunum-yayin` yok | Bunlar kitte değil, claude.ai'den gelir. Rhino organizasyonundaki hesapla giriş yaptığını kontrol et, eksik olanı yöneticiden iste, sonra yeni oturum aç |

---

## Kaldırma

```bash
cd ~/rhino-kreatif-kit && ./kaldir.sh
```

Sadece kitin kurduğu skill'leri siler. Senin kendi skill'lerine ve programlara dokunmaz. Programları da kaldırmak istersen betik nasıl yapılacağını gösterir.

---

Skill kaynakları ve lisansları için `LISANSLAR.md` dosyasına bak.
