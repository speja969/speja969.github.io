---
title: "FFmpeg - 4. deo"
date: "2021-02-10"
author: "Peja Badžić"
tags: ["softver", "multimedija"]
categories: ["radionica", "učionica"]
series: ["linux"]
summary: "FFmpeg - animirani GIF-ovi. Kao što smo radili ovde , daunlodujmo probni fajl sa YouTube-a: Naš probni fajl ima parametre: dobijamo: General Complete name : test.webm Format : WebM Format version : Version 4 File size : 2.40 MiB Duration : 15 s 121 ms Overall bit rate : 1 331 kb/s Writing …"
description: "FFmpeg - animirani GIF-ovi. Kao što smo radili ovde , daunlodujmo probni fajl sa YouTube-a: Naš probni fajl ima parametre: dobijamo: General Complete name : test.webm Format : WebM Format version : Version 4 File size : 2.40 MiB Duration : 15 s 121 ms Overall bit rate : 1 331 kb/s Writing …"
thumbnail: "/img/ffmpeg_1/FFmpeg_logo_128.png"
lastmod: "2026-12-18"
---

{{% notice info "Ažurirano decembra 2026." %}}
Komande su ponovo proverene i usklađene sa FFmpeg-om iz Debiana 13 *Trixie* (7.1) i Debiana 14 *Forky* (8.1). Izmene su označene sa **(2026)**.
{{% /notice %}}

------------------------------------------------------------------------

## ***FFmpeg* - animirani GIF-ovi** {#_ffmpeg_---animirani-gif-ovi}

------------------------------------------------------------------------

------------------------------------------------------------------------

Kao što smo radili [ovde](/post/ffmpeg_1/#_titlovi_), daunlodujmo probni fajl sa YouTube-a:

```bash
cd /folder/gde/vrsimo/konverziju
yt-dlp -f 247+251 -o test.webm https://youtu.be/-2b79B6iaj8  # (2026) yt-dlp; -o odmah daje ime test.webm
```

Naš probni fajl ima parametre:

```bash
mediainfo test.webm
```

dobijamo:

> General  
> Complete name : test.webm  
> Format : WebM  
> Format version : Version 4  
> File size : 2.40 MiB  
> Duration : 15 s 121 ms  
> Overall bit rate : 1 331 kb/s  
> Writing application : Lavf58.20.100  
> Writing library : Lavf58.20.100
>
> Video ID : 1  
> Format : VP9  
> Codec ID : V_VP9  
> Duration : 15 s 100 ms  
> Width : 720 pixels  
> Height : 1 280 pixels  
> Display aspect ratio : 0.562  
> Frame rate mode : Constant  
> Frame rate : 30.000 FPS  
> Color space : YUV  
> Language : English  
> Default : Yes  
> Forced : No  
> Color range : Limited  
> Color primaries : BT.709  
> Transfer characteristics : BT.709  
> Matrix coefficients : BT.709
>
> Audio  
> ID : 2  
> Format : Opus  
> Codec ID : A_OPUS  
> Duration : 15 s 121 ms  
> Channel(s) : 2 channels  
> Channel layout : L R  
> Sampling rate : 48.0 kHz  
> Bit depth : 32 bits  
> Compression mode : Lossy  
> Language : English  
> Default : Yes  
> Forced : No

1.  Napravimo animirani gif od fajla kakav jeste

    ```bash
    ffmpeg -i test.webm test_HD.gif
    ```

    Novonastali test_HD.gif ima ~54 MB, što je previše mada izgleda vrlo [lepo](/img/ffmpeg_4/test_HD.gif).

    2.  Smanjimo fejmrejt sa 30 na 20, i rezoluciju sa 1280 na 640 Px. prema [preporukama](/post/ffmpeg_1/#tabela_16_9) :

    ```bash
    ffmpeg -i test.webm -r 20 -vf scale=-1:640 test_640_r20.gif
    ```

    - -r 20 \# ovo je *rate*, broj frejmova u sekundi
    - scale=-1:640 \# skalirano sa 1280 na 640 Px po *y* osi

    Parametri za [test_640_r20](/img/ffmpeg_4/test_640.gif):

```bash
mediainfo test_640_r20.gif
```

> General  
> Complete name : test_640_r20.gif  
> Format : GIF  
> Format/Info : Graphics Interchange Format  
> File size : 11.3 MiB
>
> Image Format : GIF  
> Format/Info : Graphics Interchange Format  
> Format profile : 89a  
> Width : 360 pixels  
> Height : 640 pixels  
> Display aspect ratio : 0.562  
> Compression mode : Lossless

3.  Isprobajmo još 2 varijante:

- -r 8 i scale=-1:640

[test_640_r8](/img/ffmpeg_4/test_640_r8.gif)\_\_5.7 MB;nedovoljan bitrejt

- -r 12 i scale=-1:512

[test_512_r12](/img/ffmpeg_4/test_512_r12.gif)\_\_5.2 MB; optimalno

### **proba 2**: {#proba-2}

Skinimo sa YouTube-a [ovaj](https://youtu.be/x1Os8NcSrbI) klip u najnižoj rezoluciji: 640x360 Px u MP4 formatu.

```bash
yt-dlp -f 18 -o time_lapse_640x360.mp4 https://youtu.be/x1Os8NcSrbI  # (2026) yt-dlp
```

**(2026)** Ako format 18 nije ponuđen, `yt-dlp -F` prikazuje spisak formata.

Pogledajmo njegov mediainfo izveštaj:

```bash
mediainfo time_lapse_640x360.mp4
```

> 2.9 MB nije mnogo ali njegov Animirani GIF bi bio mnogo veći.
>
> Rezoluciju nećemo menjati, ali 60 sekundi koliko traje možemo malo da \>skratimo. Tačnije odstranićemo prvih 15 sekundi i poslednjih 7:

```bash
ffmpeg -i time_lapse_640x360.mp4 -ss 00:00:15 -to 00:00:53 -c copy -avoid_negative_ts make_zero "time_lapse_640x360_38.mp4"
```

To je to. Ipak, 38 sekundi je predugačko.Hajde da klip ubrzamo 4 puta.

```bash
ffmpeg -i time_lapse_640x360_38.mp4 -vf  "setpts=0.25*PTS" -an time_lapse_38_0.25.mp4
```

> Ako se pitate šta je ***-an*** , to je isključivanje audio strima iz konverzije. Audio nam nije potreban, a da smo ga ostavili FFmpeg bi nam ubrzao video strim ali trajanje ne bi skratio 4 puta ostavljajući poslednji frejm smrznut do 38. sekunde

> Dobili smo klip koji traje ispod 10 sekundi.  
> Hajde da mu frejmrejt smanjimo sa 30 na 20, skaliramo mu dužinu na 512 Px i pretvorimo ga u GIF.

```bash
ffmpeg -i time_lapse_38_0.25.mp4 -r 20 -vf scale=512:-1 time_lapse_38_0.25.gif
```

Sasvim pristojno:  
![Time Lapse](/img/ffmpeg_4/time_lapse_38_0.25.gif)

------------------------------------------------------------------------

### **Novo (2026): bolje boje uz sopstvenu paletu** {#paleta}

GIF može da ima najviše 256 boja. FFmpeg podrazumevano koristi opštu paletu, pa prelazi boja izgledaju „zrnasto“. Bolje je da FFmpeg prvo napravi paletu baš za ovaj klip (*palettegen*), pa da je primeni (*paletteuse*), sve u jednoj komandi:

```bash
ffmpeg -i time_lapse_38_0.25.mp4 -vf "fps=20,scale=512:-1:flags=lanczos,split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" time_lapse_paleta.gif
```

- *fps=20* i *scale=512:-1* rade isto što i *-r 20* i *-vf scale=512:-1* gore
- *flags=lanczos* daje oštrije smanjivanje slike
- fajl ume da bude i veći od običnog GIF-a; ako treba manji, na kraj dodajte *paletteuse=dither=bayer:bayer_scale=5*
