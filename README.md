# Rhino Kreatif Kit

Claude'a video, görsel, sunum, web, kampanya ve araştırma işlerini brief'le yaptırmak için Rhino Runner ekibinin araç paketi: 84 skill, 9 program ve brief'e göre doğru aracı seçen bir yönlendirici.

**Kurulum ve kullanım:** [KURULUM.md](KURULUM.md)

Rhino'nun kendi eklentileri (`video-kurgu`, `rhino-ofis`, `marka-dili`, `sunum-yayin`) ve RhinoAI bu depoda değil. Onlar Rhino'nun claude.ai organizasyonundan gelir. Kit onlarla birlikte çalışır, ikisini birden kurmak gerekir.

```bash
git clone https://github.com/rhinorunner/rhino-kreatif-kit.git ~/rhino-kreatif-kit && cd ~/rhino-kreatif-kit && ./kur.sh
```

| Dosya | İçerik |
|---|---|
| `kur.sh` | Kurulum ve eşitleme |
| `guncelle.sh` | Kit sorumlusu için güncelleme kontrolü |
| `kaldir.sh` | Kaldırma |
| `skills.lock` | Onaylı skill kaynakları ve sürümleri |
| `Brewfile` | Programlar |
| `skills/rhino-kreatif/` | Yönlendirici skill |
| `LISANSLAR.md` | Kaynaklar ve lisanslar |
