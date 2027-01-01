[English](README.md) · [简体中文](README.zh-CN.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [日本語](README.ja.md) · **Türkçe**

**planfold**, yapay zekayla yaptığın plan sohbetini, sonraki bütün oturumların kullanabileceği proje dosyalarına çevirir.

**Claude Code** ve **Codex**'te denendi. [Beş araç daha](#hangi-araçlarda-çalışıyor) belgelerine göre destekliyor ama henüz denenmedi.

[Neden planfold](#neden-planfold) · [Kurulum](#kurulum) · [Nasıl kullanılır](#nasıl-kullanılır) · [Nasıl iş verilir](#nasıl-iş-verilir) · [Güncelleme](#güncelleme) · [Bilmende fayda var](#bilmende-fayda-var)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/tr/hero-dark.png">
  <img alt="planfold: planlama sohbetinden üç cümle, her biri yazıldığı proje dosyasına bağlı. Kararlar hikaye.md ve gorunum.md dosyasına, istenmeyen fikir oynanis.md içindeki Kaçın bölümüne gider." src="images/tr/hero-light.png">
</picture>

Büyük bir projeyi önce yapay zekayla konuşup planlıyorsun. Plan oturunca aynı sohbette planfold'u çalıştırıyorsun. Sana bir proje klasörü kuruyor: neye karar verdin, neyi neden istemedin, neler hâlâ belirsiz ve yapay zeka bu projede nasıl çalışacak.

Oyun ya da uygulama gibi çok oturum süren projeler için yapıldı. Küçük bir iş için buna gerek yok, doğrudan iste.

## Neden planfold?

Yapay zekayla proje kurmak için hazırlanmış birçok düzen, cevaplar baştan doldurulmuş halde gelir: hangi dosyalar açılacak, içlerine ne yazılacak, hangi ajanlar çalışacak, hangi adımlar izlenecek. Hikayeli bir oyun da bir mağaza uygulaması da aynı kalıpla başlar. Yeni yapay zeka modelleri yazılı talimata çok sadık kaldığı için, projene gerekmeyen dosyaları doldurup gereksiz adımları da uygulayabilir.

**planfold senin planından başlar.** Yapay zeka neye karar verdiğini okur, bu projeye hangi dosyaların, ajanların ve kontrollerin gerektiğini kendisi seçer. Dosyaları oluşturmadan önce sana gösterir, sen onaylarsın.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/tr/why-dark.png">
  <img alt="Hikayeli oyun ve mağaza uygulaması iki ayrı yolla kuruluyor. Hazır düzende ikisi de aynı dosyaları ve analist, mimar, geliştirici ajanlarını alıyor. planfold'da oyuna hikaye.md, oynanis.md, gorunum.md ile model ve ses ajanları, mağazaya urunler.md, siparis.md, odeme.md ile tasarım ve kod ajanları çıkıyor." src="images/tr/why-light.png">
</picture>

|  | Hazır düzen | planfold |
| --- | --- | --- |
| **Dosyalar** | Her projeye aynı liste | Senin planından seçilir |
| **Ajanlar** | Baştan belli roller | İş gerektirince yazılır |
| **Kontroller** | Her işte aynı adımlar | Yalnız bu işin bozabileceği şeyler |
| **Proje büyüyünce** | Düzeni sen uyarlarsın | Ajan yeni dosya önerir, eskisini böler ya da kaldırır; sen onaylarsın |

planfold'un da temel kuralları var ve dört dosya her projede aynı: `AGENTS.md`, `CLAUDE.md`, `plan.md`, `status.md`. Kurallar ajana neye karar vermesi gerektiğini söyler, cevabı ona bırakır. Bütün projelerin birbirinin aynısı olsun istiyorsan hazır bir düzen sana daha uygun olabilir.

## Kurulum

### Hangi araçlarda çalışıyor

| Araç | Durum |
| --- | --- |
| Claude Code (2.1.292 ve üstü) | Denendi |
| Codex | Denendi. Proje klasörünü güvenilir olarak onaylaman gerekiyor |
| Cursor (Grok Build), GitHub Copilot, OpenCode, Antigravity, Kiro | Belgelerine göre çalışmalı, henüz denenmedi |

Bir de [Git](https://git-scm.com) gerekiyor. Tarayıcıdaki normal ChatGPT veya Claude sohbeti yetmez, çünkü planfold bilgisayarında dosya oluşturur. Denenmemiş bir araçta kullanırsan [nasıl gittiğini yaz](https://github.com/draysaible/planfold/issues/new?template=tool-report.yml). Türkçe yazabilirsin.

### Yapay zekana kurdur

Bunu yapay zeka aracına yapıştır:

```text
https://github.com/draysaible/planfold adresindeki planfold skill'ini benim için kur.

1. Depoyu geçici bir klasöre indir.
2. skills/planfold/SKILL.md dosyasını oku ve ne yaptığını bana iki cümleyle anlat.
3. Bana şunu sor: "Güncelleme ekini de ister misin? Yeni sürüm çıkınca planfold'u ve
   istersen eski projelerini tek komutla günceller."
4. skills/planfold klasörünün tamamını, Claude Code isen ~/.claude/skills/planfold
   konumuna, başka bir araçsan ~/.agents/skills/planfold konumuna kopyala. Evet dediysem
   skills/planfold-update klasörünü de yanına kopyala. Klasör zaten varsa üzerine
   yazmadan önce bana sor.
5. Bütün dosyaların kopyalandığını kontrol et, sonra geçici klasörü sil.

Başka hiçbir dosyayı veya ayarı değiştirme.
```

Aracın kurulum sırasında izin isteyebilir. Kurulum yalnız bu depoyu indirir, skill'leri skill klasörüne kopyalar ve geçici indirmeyi siler. Başka bir şey için izin isterse, onaylamadan önce nedenini sor.

Sonra yeni bir oturum aç ve `/planfold` yaz (Codex'te `$planfold`). Listede çıkıyorsa hazırsın.

**Terminal kullanmayı mı seviyorsun?** [Node.js](https://nodejs.org) kuruluysa şunu çalıştır. Neyi hangi araca kuracağını listeden seçiyorsun:

```sh
npx skills add draysaible/planfold -g
```

Bu komut açık kaynaklı [skills](https://github.com/vercel-labs/skills) kurucusunu kullanır. Kurucu anonim kullanım verisi gönderir, istemiyorsan önce `DISABLE_TELEMETRY=1` ayarla.

Plugin olarak ve elle kurulum [İngilizce sayfada](README.md#install).

## Nasıl kullanılır

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/tr/flow-dark.png">
  <img alt="Dört adım: konuş, /planfold yaz, çalış, yeni oturum aç. Son ikisi proje boyunca tekrar eder." src="images/tr/flow-light.png">
</picture>

<sub>Codex'te `/planfold` yerine `$planfold` yaz.</sub>

### 1. Konuş

Aracını herhangi bir klasörde aç ve projeyi planla. Bu sırada skill çalışmıyor. Şöyle başlayabilirsin:

```text
<Projem> yapmak istiyorum. Şimdilik yalnız plan yapalım, dosya oluşturma.
Soruları tek tek sor. Katılmadığın ya da daha iyisini gördüğün yerde söyle.
```

### 2. Klasöre çevir

Plan oturunca aynı sohbette yaz. Codex'te `$planfold` yaz.

```text
/planfold
```

Kuracağı klasörü ve dosyaları gösterir. İstediğini değiştir, sonra onayla. Hikayeli bir oyunda şöyle bir şey çıkabilir:

```text
Tuz Işığı/
├── AGENTS.md      yapay zeka bu projede nasıl çalışacak
├── CLAUDE.md      Claude Code'u AGENTS.md'ye yönlendirir
├── plan.md        proje ne, sınırları, aşamaları
├── status.md      nerede kaldın, sırada ne var
├── hikaye.md      ┐
├── oynanis.md     ├ konu dosyaları, senin planından çıkar
└── gorunum.md     ┘
```

Bu dosyalardan biri, Claude Code'daki bir denemeden, hiç değiştirilmeden:

```markdown
Oynanış: oyuncunun her gece ne yaptığı, nasıl hareket ettiği ve oyunun neyi içermediği.

## Kararlar

- Oyuncu her gece feneri yanık tutar ve bir mektup okur.
- Bekçi yürür, hiç koşmaz.

## Kaçın

- Ani korkutma: sessizliği bozar.
- Ekranda süre sayacı: geceyi göreve çevirir.

## Açık sorular

- Oyuncu fenerden çıkabilir mi?
- Oyun kaç gece sürecek?
```

Hazır bir dosya listesi yok. Bulmaca oyununda `bulmacalar.md`, uygulamada `ekranlar.md` olabilir. Yeni bir konuda kararlar birikince ajan yeni dosya önerir.

Türkçe konuşuyorsan dosyaların içi de Türkçe yazılır.

Üçüncü ve dördüncü adım projenin günlük işleyişi. İkisi de sıradaki bölümde.

## Nasıl iş verilir

Aracını **yeni klasörde** aç ve yaz:

```text
status.md'yi oku, sıradaki işle başlayalım.
```

**Küçük işleri tek mesajda topla.** Aynı türden işleri tek ajan yapar, böylece açılış maliyetini bir kez ödersin. Farklı türden işler farklı ajanlara gider, birbirini beklemiyorlarsa aynı anda yapılır.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/tr/give-dark.png">
  <img alt="Tek mesajda kapı, pencere, süpürgelik ve ağır bir kapı gıcırtısı isteniyor. Model ajanı üç modeli yapıp yalnız checks/modeller.md dosyasına, ses ajanı gıcırtıyı yapıp yalnız checks/sesler.md dosyasına göre kontrol ediyor." src="images/tr/give-light.png">
</picture>

**Ne istediğini ve nasıl hissettirmesi gerektiğini söyle.** Adımları ajana bırak. Senin için önemli bir adım varsa onu da yaz.

**Ufak bir düzeltme mi var?** Hemen ve aynı ajana yaptır, çünkü işi hâlâ hatırlıyor:

```text
Kapı kolunu aynı alt ajan biraz aşağı alsın. Gerisi aynı kalsın.
```

**Büyük, yeni bir iş mi?** Tek başına ver, yeni bir ajan alsın. Uzun süredir çalışan ajan her adımda bütün geçmişini yeniden okur.

Ana ajan her sonucu açıp kontrol eder. Görünüşe ve hisse sen karar verirsin. Beğendiğin görüntüler `examples/` klasörüne girer, sonraki ajanlar neyin doğru olduğunu oradan görür. Aracında alt ajan yoksa işi ana ajan kendisi yapar.

### Ne zaman yeni oturum açılır

Sohbet uzadıkça eski kararları takip etmek zorlaşır. İki üç büyük iş bitince ajan kararları dosyalara yazar, Git'e kaydeder ve yeni oturuma yazacağın ilk cümleyi verir. Yeni oturumu aç ve onu yapıştır.

## Proje kuralları ne yapıyor

- Ajan işin gerektirdiğini yapar ve durur. Yalnız garanti olsun diye kontrol, dosya ya da tur eklemez.
- Bir alt ajan takılırsa aynı işi olduğu gibi yeniden vermez. Nedenini bulur, sonra yolu değiştirir ya da sana sorar.
- Ajan sana sormadan alt ajan başlatabilir ve ilerlemeyi bilgisayarında Git'e kaydeder. GitHub'a göndermez.
- Büyük çalışma dosyaları `raw/` klasörüne girer, Git'e girmez. **O klasörü kendin yedekle.**
- Her kuralı plan yaparken ya da sonra `AGENTS.md` içinde değiştirebilirsin.

Kuralların tamamı [burada](skills/planfold/assets/AGENTS.md) (İngilizce).

## Daha hafif alt ajanlar

Normal bir alt ajan, işe başlamadan önce bağlı olan her şeyi yükler. planfold ana ajana, yalnız gereken araçları taşıyan hafif ajanlar yazdırır. Benim bir oyun projemde, Claude Code'da ölçtüğüm fark:

| | İşe başlamadan yüklenen |
| --- | --- |
| Normal alt ajan | 67.568 token |
| Hafif ajan | 7.989 token |

O projede 12 MCP sunucusu bağlıydı, sende sayılar farklı çıkar. Codex'te kazanç daha az: küçük bir denemede 24.236'dan 18.362'ye indi.

Ölçümün ayrıntısı [burada](docs/token-usage.md), kendi projende ölçmek ve ana oturumu hafifletmek için gerekenler [burada](docs/claude-code.md) (İngilizce).

### OpenAI ve Anthropic aynı fikirleri anlatıyor

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/tr/sources-dark.png">
  <img alt="planfold'un üç alışkanlığı ve her birinin yayımlanmış kaynağı. Kısa kurallar ve ayrı konu dosyaları: OpenAI, Şubat 2026. Tek işe odaklı alt ajanlar: Anthropic, Eylül 2025. İşi devralan yeni oturumlar: Anthropic, Kasım 2025." src="images/tr/sources-light.png">
</picture>

Yazıların aslı (İngilizce): [Harness engineering](https://openai.com/index/harness-engineering) (OpenAI), [Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents) ve [Effective harnesses for long-running agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents) (Anthropic). planfold'u bu şirketler yapmadı, denemedi ve onaylamadı. Fikirleri bu şekilde birleştirmek planfold'un kendi tercihi.

## Güncelleme

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/tr/update-dark.png">
  <img alt="planfold bir kez güncellenir. Yeni projeler yeni kurallarla başlar, eski projeler sen isteyene kadar aynı kalır." src="images/tr/update-light.png">
</picture>

<sub>Codex'te `/planfold-update` yerine `$planfold-update` yaz.</sub>

Bunun için isteğe bağlı bir ek var: `planfold-update`. Kurarken istemediysen kurulumu tekrar çalıştırıp ekleyebilirsin.

Güncellemek istediğin projeyi aç ve `/planfold-update` yaz (Codex'te `$planfold-update`). İki şeyi ayrı ayrı sorar:

1. **Bilgisayarındaki planfold:** neyin değiştiğini söyler, güncelleyeyim mi diye sorar. Bu yalnız yeni projeleri etkiler.
2. **Açık olan proje:** yeni kuralları sıralar. Hepsini, bazılarını ya da hiçbirini seçersin. "1'i al, 2'yi geç, 3'te benimki kalsın" demen yeter.

Kendi yazdığın kurallara sormadan dokunmaz. Planına, konu dosyalarına ve projenin kendisine hiç dokunmaz. Değişiklik Git'e tek kayıt olarak girer, beğenmezsen tek adımda geri alırsın.

Hiçbirini seçmezsen kuralların aynı kalır. Yalnız `AGENTS.md`'nin son satırına neyi geçtiğini not eder, bunu da Git'e kaydeder. Böylece aynı şeyi tekrar sormaz.

Her sürümde ne değiştiği [CHANGELOG.md](CHANGELOG.md) dosyasında (İngilizce).

## Bilmende fayda var

- planfold yalnız sen çağırınca çalışmak üzere yapıldı.
- planfold'u silsen de kurduğun projeler çalışmaya devam eder, çünkü kuralları kendi klasörlerinde.
- Bu sayfa kısa anlatım. En güncel ve ayrıntılı hali [İngilizce sayfa](README.md).

## Lisans

[MIT](LICENSE)
