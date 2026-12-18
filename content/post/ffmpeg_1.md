---
title: "FFmpeg"
date: "2021-01-31"
author: "Peja Badžić"
tags: ["softver", "multimedija"]
categories: ["radionica", "učionica"]
series: ["linux"]
summary: "FFmpeg - konverzija i titlovi. FFmpeg je moćno parče softvera sposobno da dekodira, enkodira, transkodira, strimuje, filtrira i pušta skoro sve poznate formate medijskih fajlova, počev od onih zastarelih pa do savrmenih tek uvedenih u primenu."
description: "FFmpeg - konverzija i titlovi. FFmpeg je moćno parče softvera sposobno da dekodira, enkodira, transkodira, strimuje, filtrira i pušta skoro sve poznate formate medijskih fajlova, počev od onih zastarelih pa do savrmenih tek uvedenih u primenu."
featured: true
thumbnail: "/img/ffmpeg_1/FFmpeg_logo_128.png"
lastmod: "2026-12-18"
---

------------------------------------------------------------------------

## ***FFmpeg* - konverzija i titlovi** {#_ffmpeg_---konverzija-i-titlovi}

------------------------------------------------------------------------

------------------------------------------------------------------------

> ![:left](/img/ffmpeg_1/FFmpeg_logo_128.png)  
> FFmpeg je moćno parče softvera sposobno da dekodira, enkodira, transkodira, strimuje, filtrira i pušta skoro sve poznate formate medijskih fajlova, počev od onih zastarelih pa do savrmenih tek uvedenih u primenu.

- Instalacija je jednostavna:

```bash
sudo apt install ffmpeg
ffmpeg -formats # formati koje podržava
ffmpeg -codecs  # lista kodeka koje se instaliraju sa njim
```

Ja ću se ovde fokusirati na 2 slučaja zanimljiva običnim korisnicima:

- Konverziju video i audio fajlova u smislu promene formata, bitrejta, rezolucije, tipa kompresije itd. , što smanjuje izlaznu veličinu ali uz gubitak kvaliteta prikaza.
- Ugrađivanje titlova u video fajlove, kao i lepljenje (*hardcoding*) titlova prvenstveno srpske latinice i ćirilice. [TITLOVI](#TITLOVI)
- Svuda u daljem tekstu **CP1250** je oznaka za latinicu, a ako imamo ćirilični titl oznaka je **CP1251**.

------------------------------------------------------------------------

## KONVERZIJA {#konverzija}

------------------------------------------------------------------------

Da li vam se desilo da dođete u posed video ili audio snimka koji za svoju dužinu ima neverovatnu veličinu.  
Običnom korisniku nije potreban preterani kvalitet klipa od 7 minuta koji ima 1 GB ili više.  
Treba naći kompromisno rešenje, a za to su nam potrebni parametri video fajla.  
U paketu sa ***FFmpeg*** instalira se i ***FFplay*** (jednostavni medijski plejer) i *FFprobe* (alat za analizu parametara multimedijskih fajlova).  
Evo kako pomoću *FFprobe* možemo dobiti parametre našeg testnog [fajla](https://www.countryvetclinic.com/wp-content/uploads/2019/05/Pexels-Videos-1321208.mp4):

- Rezoluciju:

```bash
ffprobe -v error -select_streams v:0 -show_entries stream=height,width -of csv=s=x:p=0 https://www.countryvetclinic.com/wp-content/uploads/2019/05/Pexels-Videos-1321208.mp4
```

- Broj frejmova u sekundi - *Frame Rate*:

```bash
ffprobe -v error -select_streams v:0 -show_entries stream=avg_frame_rate -of default=noprint_wrappers=1:nokey=1 https://www.countryvetclinic.com/wp-content/uploads/2019/05/Pexels-Videos-1321208.mp4
# 30000/1001 je 30 fps
```

- Veličinu fajla:

```bash
ffprobe -v error -show_entries format=size -of default=noprint_wrappers=1 https://www.countryvetclinic.com/wp-content/uploads/2019/05/Pexels-Videos-1321208.mp4
# dobijena vrednost je bajtima (za iznos u MB treba podeliti sa 1048576)
```

![](/img/ffmpeg_1/ffprobe.png)

###### Kao što vidimo komande su dugačke i mada daju sliku o upotrebljivosti, njihova primena nije baš praktična. Mnogo jednostavnije je instalirati neki *GUI* program, kao što je *mediaInfo-gui*: {#kao-što-vidimo-komande-su-dugačke-i-mada-daju-sliku-o-upotrebljivosti-njihova-primena-nije-baš-praktična-mnogo-jednostavnije-je-instalirati-neki-_gui_-program-kao-što-je-_mediainfo-gui_}

```bash
sudo apt update && sudo apt upgrade
sudo apt install mediainfo-gui
```

![](/img/ffmpeg_1/mediainfo-gui-plaza.png)

Dakle naš [fajl](https://www.countryvetclinic.com/wp-content/uploads/2019/05/Pexels-Videos-1321208.mp4) ima ~58 MB, rezoluciju 3840x2160 i *Bitrate* 22 Mb/s

> napomena:  
> Podatke o parametrima video fajla možemo da dobijemo i iz komandne linije:
>
> ```bash
> sudo apt install mediainfo
> mediainfo --Inform="Video;rezolucija = %Width%x%Height% Px, dijagonala = %DisplayAspectRatio/String%, bitrejt = %BitRate/String%, frejmrejt = %FrameRate% fps, dužina = %Duration/String1%, %InternetMediaType%" https://www.countryvetclinic.com/wp-content/uploads/2019/05/Pexels-Videos-1321208.mp4
> ```
>
> odgovor:  
> rezolucija = 3840x2160 Px, dijagonala = 16:9, bitrejt = 22.0 Mb/s, frejmrejt = 29.970 fps, dužina = 23 s 123 ms, video/H264

#### **Možemo da uradimo sledeće:** {#možemo-da-uradimo-sledeće}

> - Možemo da ga smanjimo kompresijom uz pomoć H265 kodeka:
>
> ```bash
> ffmpeg -i https://www.countryvetclinic.com/wp-content/uploads/2019/05/Pexels-Videos-1321208.mp4 -c:v libx265 -crf 28 output.mp4
> ```
>
> Ovde koristimo *CRF (Constant Rate Factor)* kao *default* podešavanje kvaliteta i *bitrate*-a. Više o tome [ovde](https://slhck.info/video/2017/02/24/crf-guide.html).  
> Test fajl smo smanjili: sa 57.8 na 48.6 MB, odnosno nekih ~20%: ![](/img/ffmpeg_1/mediainfo-gui-plaza-H265.png)

> - Obzirom da naš [fajl](https://www.countryvetclinic.com/wp-content/uploads/2019/05/Pexels-Videos-1321208.mp4) ima *Bitrate* 22 Mb/s, smanjimo ga na 10:
>
> ```bash
> ffmpeg -i https://www.countryvetclinic.com/wp-content/uploads/2019/05/Pexels-Videos-1321208.mp4 -b:v 10M -minrate 10M -maxrate 10M output.mp4
> ```
>
> ![](/img/ffmpeg_1/mediainfo-gui-plaza-bitrate.png)  
> Smanjili smo veličinu fajla na 26 MB, ali po cenu vidljive degradacije kvaliteta.

> - Možemo da smanjimo rezoluciju na FullHD (1920x1080):
>
> ```bash
> ffmpeg -i https://www.countryvetclinic.com/wp-content/uploads/2019/05/Pexels-Videos-1321208.mp4 -vf scale=1920:1080,setsar=1:1 output.mp4
> ```
>
> Dobijamo sledeće parametre:  
> ![](/img/ffmpeg_1/mediainfo-gui-plaza-rezolucija.png)

------------------------------------------------------------------------

###### Evo tabele sa preporučenim rezolucijama za dijagonalu 16:9 {#tabela_16_9}

------------------------------------------------------------------------

<table>
<thead>
<tr>
<th style="text-align:center">Best Choice:</th>
<th style="text-align:center">2nd Best:</th>
<th style="text-align:center">3rd Best:</th>
</tr>
</thead>
<tbody>
<tr>
<td style="text-align:center">Multiples of 16</td>
<td style="text-align:center">Multiples of 8</td>
<td style="text-align:center">Multiples of 4</td>
</tr>
<tr>
<td style="text-align:center">1920 x 1080</td>
<td style="text-align:center">1792 x 1008</td>
<td style="text-align:center">1856 x 1044</td>
</tr>
<tr>
<td style="text-align:center">1280 x 720</td>
<td style="text-align:center">1152 x 648</td>
<td style="text-align:center">1216 x 684</td>
</tr>
<tr>
<td style="text-align:center">1024 x 576</td>
<td style="text-align:center">896 x 504</td>
<td style="text-align:center">1088 x 612</td>
</tr>
<tr>
<td style="text-align:center">768 x 432</td>
<td style="text-align:center">640 x 360</td>
<td style="text-align:center">960 x 540</td>
</tr>
<tr>
<td style="text-align:center">512 x 288</td>
<td style="text-align:center">384 x 216</td>
<td style="text-align:center">832 x 468</td>
</tr>
<tr>
<td style="text-align:center">256 x 144</td>
<td style="text-align:center">128 x 72</td>
<td style="text-align:center">704 x 396</td>
</tr>
<tr>
<td style="text-align:center"></td>
<td style="text-align:center"></td>
<td style="text-align:center">576 x 324</td>
</tr>
<tr>
<td style="text-align:center"></td>
<td style="text-align:center"></td>
<td style="text-align:center">448 x 252</td>
</tr>
<tr>
<td style="text-align:center"></td>
<td style="text-align:center"></td>
<td style="text-align:center">320 x 180</td>
</tr>
<tr>
<td style="text-align:center"></td>
<td style="text-align:center"></td>
<td style="text-align:center">192 x 108</td>
</tr>
</tbody>
</table>

#### **Zaključak:** {#zaključak}

Na svakom od nas je da proceni koliki gubitak kvaliteta mu je prihvatljiv kad zadaje izlazne parametre.  
Evo predloga kako bi to moglo da se uradi kombinujući više operacija u istoj komandi.

```bash
ffmpeg -i https://www.countryvetclinic.com/wp-content/uploads/2019/05/Pexels-Videos-1321208.mp4 -vf scale=1920:1080,setsar=1:1 -b:v 15M -minrate 13M -maxrate 16M -c:v libx265 -crf 28 output.mp4
```

![](/img/ffmpeg_1/mediainfo-gui-plaza-sve.png)

------------------------------------------------------------------------

#### **Dovođenje video fajla na zadatu veličinu** {#video_zadato}

------------------------------------------------------------------------

- Hajde da razmotrimo scenario u kome nam je zadato da veličinu fajla svedemo na određenu vrednost i to promenom bitrejta.  
  Naš fajl ***Auntie.Edna.2018.1080p.BluRay.x264-\[YTS.AM\].mp4*** ima bitrejt 2150 kb/s , dužinu 5 min 8 s = 308 s i veličinu ~84 MB.  
  Zadatak je da fajl ne pređe 80 MB.

> 1 byte = 0.008192 kb \# jedan bajt je jednak 8192 milionita dela kilobita.  
> 1 MB = 1000000 byte = 1000000 x 0.008192 = 8192 kb (kilobita)
>
> Formula je: **bitrejt (kb/s) = veličina fajla (kb)/ vreme trajanja (s)**
>
> Konvertujemo megabajte u kilobite (MB u kb):  
> 80 MB x 8192 = 655360 kb
>
> Ukupni bitrejt (video + audio) = 655360/308 = 2127 kb/s  
> 2127 - 128 = 1999 kb/s \# kad oduzmemo 128 za audio strim, za video ostaje 1999

Sad ide transkodiranje u 2 prolaza:

```bash
ffmpeg -y -i Auntie.Edna.2018.1080p.BluRay.x264-\[YTS.AM\].mp4 -c:v libx264 -b:v 1999k -pass 1 -an -f null /dev/null && ffmpeg -i Auntie.Edna.2018.1080p.BluRay.x264-\[YTS.AM\].mp4 -c:v libx264 -b:v 1999k -pass 2 -c:a aac -b:a 128k Auntie.Edna.80MB.mp4
```

**Rezultat: fajl veličine 78,5 MB**

------------------------------------------------------------------------

#### **Limitiranje broja jezgara-tredova pri precesiranju** {#tredovi_zadato}

------------------------------------------------------------------------

- FFmppeg je program koji simultano koristi više procesorskih jezgara, odnosno tredova (paralelnih operacija).  
  Kako naći koliko jezgara i tredova poržava naš procesor:

```bash
grep ^cpu\\scores /proc/cpuinfo | uniq |  awk '{print $4}'  # broj fizičkih jezgara
grep -c ^processor /proc/cpuinfo # broj tredova (number of threads)
```

Prva komanda mi daje broj 4, a druga broj 8, što znači da moj procesor Intel i7-3770 ima 4 jezgra i 8 tredova.

Kad pokrenem neko grupno enkodiranje (batch process), svih 8 tredova se aktiviraju dovodeći do zauzeća procesora od 100%.  
Treba ograničiti broj tredova koje će koristiti FFmpeg kako bi rasteretili procesor za nešto drugo.

- Za enkodiranje u H.264:

```bash
ffmpeg -i imput.mp4 -c:v libx264 -crf 23 -threads 4 output.mp4
```

​gde smo sa <mark style="background-color: lightblue"><strong>-threads 4</strong></mark> zadali FFmpeg-u da komandu izvršava sa 4 treda.

​Za grupno (batch) enkodiranje ista komanda bi bila:

```bash
for i in *.mp4; do ffmpeg -i "$i" -c:v libx264 -crf 23 -threads 4 "${i%.mp4}-H.264.mp4"; done
```

​dobijamo enkodirane istoimene fajlove samo sa sufiksom <mark style="background-color: lightblue"><strong>-H.264</strong></mark>

- Za enkodiranje u H.265:

```bash
ffmpeg -i imput.mp4 -c:v libx265 -crf 23 -x265-params pools=6 output.mp4
```

​gde smo sa <mark style="background-color: lightblue"><strong>-x265-params pools=6</strong></mark> zadali FFmpeg-u da komandu izvršava sa 6 tredova. ​ Za grupno (batch) enkodiranje ista komanda bi bila:

```bash
for i in *.mp4; do ffmpeg -i "$i" -c:v libx265 -crf 23 -x265-params pools=4 "${i%.mp4}-H.265.mp4"; done
```

**AV1.** Noviji kodek od H.265, koji pri istom kvalitetu daje još manji fajl. FFmpeg iz Debiana ga ima (SVT-AV1):

```bash
ffmpeg -i imput.mp4 -c:v libsvtav1 -crf 35 -preset 8 -c:a copy output.mkv
```

*-crf* radi kao kod H.265 (veći broj, manji fajl i slabiji kvalitet), a *-preset* ide od 0 (najsporije, najbolje) do 13 (najbrže).

##  {#TITLOVI}

------------------------------------------------------------------------

## ***TITLOVI*** {#_titlovi_}

------------------------------------------------------------------------

------------------------------------------------------------------------

Neka nam testni fajl bude [*Auntie Edna*](https://vimeo.com/311038206).  
Ako još niste instalirali *yt-dlp* evo komande:

```bash
sudo apt install yt-dlp
```

daunlodujmo Ednu u maksimalnoj ponuđenoj rezoluciji (1728x1080):

```bash
cd /folder/gde/vrsimo/konverziju
yt-dlp -F https://vimeo.com/311038206
```

Dobićemo ovako nešto:  
![](/img/ffmpeg_1/youtube-dl.png)  
Izaberemo jednu od ponuđenih opcija sa najvećom rezolucijom (ja sam uzeo poslednju):

```bash
yt-dlp -f OZNAKA -o Auntie_Edna.mp4 https://vimeo.com/311038206
```

Umesto OZNAKA upišemo oznaku formata iz prve kolone spiska. Opcija `-o` odmah daje ime fajlu.

Sad skinimo titl [odavde](https://titlovi.com/titlovi/auntie-edna-318598/).

Imamo video fajl ***Auntie_Edna.mp4*** i titl (Auntie.Edna.2018.720p.BluRay.x264-\[YTS.AM\].srt) koji ćemo preimenovati u ***titl.srt***.

```bash
mv Auntie.Edna.2018.720p.BluRay.x264-[YTS.AM].srt titl.srt
```

**Titl u UTF-8 ili u CP1250?** Titlovi za srpski se sve češće nude u UTF-8, jer se on svuda ispravno prikazuje. Proverimo:

```bash
file -i titl.srt
```

- `charset=utf-8` → iz komandi izbacimo `-sub_charenc CP1250`, odnosno `:charenc=CP1250`
- `charset=unknown-8bit` → ostaje `CP1250` za latinicu, a za ćirilicu je `CP1251`

Ako kodna strana ne odgovara, FFmpeg stane sa greškom (*Unable to recode…* ili *Invalid data…*).  
Može i jednom zauvek: pretvorimo titl u UTF-8, pa dalje koristimo komande bez `charenc`:

```bash
iconv -f CP1250 -t UTF-8 titl.srt > titl-utf8.srt   # za ćirilicu: -f CP1251
```

------------------------------------------------------------------------

### **Ugradićemo titl u fajl kao njegov sastavni deo bez re-enkodiranja:** {#ugradićemo-titl-u-fajl-kao-njegov-sastavni-deo-bez-re-enkodiranja}

```bash
ffmpeg -i Auntie_Edna.mp4 -sub_charenc CP1250 -i titl.srt -map 0:v -map 0:a -c copy -map 1 -c:s:0 mov_text -metadata:s:s:0 language=srp Auntie_Edna_sa_titlom.mp4
```

------------------------------------------------------------------------

1.  U fajl *Auntie_Edna_sa_titlom.mp4* je ugrađen titl uz audio i video komponentu:  
    ![mediainfo-gui](/img/ffmpeg_1/ugradjen_titl.png "mediainfo-gui")

2.  Ugrađivanje titla u ***mkv*** fajl:

    ```
    ffmpeg -i input.mkv -sub_charenc CP1250 -i subtitle.srt -map 0:v -map 0:a -c copy -map 1 -c:s:0 srt -metadata:s:s:0 language=srp output.mkv
    ```

3.  Ili ugrađivanje više titlova u ***mkv*** fajl:

    ```bash
    ffmpeg -i input.mp4       -i subtitle_eng.srt -i subtitle_fre.srt \
           -map 0:v -map 0:a  -map 1              -map 2              \
           -c:v copy -c:a copy -c:s copy                              \
           -metadata:s:s:0 language=eng -metadata:s:s:1 language=fre  \
      output.mkv
    ```

### **Nalepićemo titl na video kao sastavni deo slike uz re-enkodiranje:** {#nalepićemo-titl-na-video-kao-sastavni-deo-slike-uz-re-enkodiranje}

1.  Titl žute boje,sa transparentnom pozadinom, font Arial 24, testni fajl promenjen u ***Auntie.Edna.2018.1080p.BluRay.x264-\[YTS.AM\].mp4***:

    ```bash
    ffmpeg -i Auntie.Edna.2018.1080p.BluRay.x264-[YTS.AM].mp4 -vf "subtitles=titl.srt:charenc=CP1250:force_style='Fontname=Arial,Fontsize=24,OutlineColour=&H100000000,Outline=1,Alignment=2,Shadow=1,PrimaryColour=&H0000FFFF'" Auntie-Edna.mp4
    ```

    ![](/img/ffmpeg_1/Edna-1.png)

2.  Titl isti kao u prethodnom slučaju ali sa crnom pozadinom:

    ```bash
    ffmpeg -i Auntie.Edna.2018.1080p.BluRay.x264-[YTS.AM].mp4 -vf "subtitles=titl.srt:charenc=CP1250:force_style='Fontname=Arial,Fontsize=24,OutlineColour=&H100000000,Outline=1,BorderStyle=3,Alignment=2,Shadow=1,PrimaryColour=&H0000FFFF'" Auntie--Edna.mp4
    ```

    ![](/img/ffmpeg_1/Edna-2.png)

3.  Crna boja je u redu ako je na fajl već nalepljen neki strani titl koji odvlači pažnju. Obično to nije tako drastično, pa vizuelno više prija polutransparentna pozadina:

    ```bash
    ffmpeg -i Auntie.Edna.2018.1080p.BluRay.x264-[YTS.AM].mp4 -vf "subtitles=titl.srt:charenc=CP1250:force_style='BackColour=&H80000000,Fontname=Arial,Fontsize=22,OutlineColour=&H100000000,Outline=1,BorderStyle=4,Alignment=2,Shadow=1,PrimaryColour=&H0000FFFF'" Auntie__Edna.mp4
    ```

    ![](/img/ffmpeg_1/Edna-22.png)

4.  Transparentna pozadina titlova + enkodirano *-crf 28 u x265*;  
    fajl smanjen sa **84 na 29** MB:

    ```bash
    ffmpeg -i Auntie.Edna.2018.1080p.BluRay.x264-[YTS.AM].mp4 -vf "subtitles=titl.srt:charenc=CP1250:force_style='Fontname=Arial,Fontsize=24,OutlineColour=&H100000000,Outline=1,Alignment=2,Shadow=1,PrimaryColour=&H0000FFFF'" -c:v libx265 -crf 28 Auntie---Edna.mp4
    ```

    ![](/img/ffmpeg_1/Edna-3.png)

5.  Prethodne operacije smo obavljali ostavljajući nepromenjenu rezoluciju *1920x808* što odgovara dijagonali (*Aspect Ratio*) od **2,4:1**.  
    Vidimo iz predloženih [rezolucija](#tabela_16_9) da FFmpeg "voli" standardni odnos **16:9**.  
    Evo kako bi smo skalirali naš video fajl sa 1920x808 \[A.R - 2.40:1\] na 1280:720 \[A.R. - 16:9\] uz zadržavanje proporcija slike, dakle popunjavanje praznog prostora crnim trakama:

    ```bash
    ffmpeg -i Auntie.Edna.2018.1080p.BluRay.x264-[YTS.AM].mp4 -vf "scale=1280:720:force_original_aspect_ratio=decrease,pad=1280:720:(ow-iw)/2:(oh-ih)/2,setsar=1" Auntie.-.Edna.mp4
    ```

    ![](/img/ffmpeg_1/skalirano_HD.png)

6.  Ako skaliranje na različitu rezoluciju iskombinujemo sa lepljenjem titlova, dobićemo:

    ```bash
    ffmpeg -i Auntie.Edna.2018.1080p.BluRay.x264-[YTS.AM].mp4 -filter_complex "scale=1280:720:force_original_aspect_ratio=decrease,pad=1280:720:-1:-1,setsar=1,subtitles=titl.srt:charenc=CP1250:force_style='Fontname=Arial,Fontsize=20,OutlineColour=&H100000000,Outline=1,Alignment=2,Shadow=1,PrimaryColour=&H0000FFFF'[v]" -map "[v]" -map 0:a -c:a copy Auntie-.-Edna.mp4
    ```

    ![](/img/ffmpeg_1/skalirano_titlovi.png)

7.  Ima tu još prostora ispod titla, hajde da maksimalno iskoristimo crnu traku:

    ```bash
    ffmpeg -i Auntie.Edna.2018.1080p.BluRay.x264-[YTS.AM].mp4 -filter_complex "scale=1280:720:force_original_aspect_ratio=decrease,pad=1280:720:-1:-1,setsar=1,subtitles=titl.srt:charenc=CP1250:force_style='Fontname=Arial,Fontsize=20,OutlineColour=&H100000000,Outline=1,Alignment=2,MarginV=1,Shadow=1,PrimaryColour=&H0000FFFF'[v]" -map "[v]" -map 0:a -c:a copy Auntie-..-Edna.mp4
    ```

![](/img/ffmpeg_1/skalirano_MarginV_1.png)

8.  Ako bi uz sve iz prethodne tačke dodali re-enkodiranje u H265 da bi smanjili veličinu fajla:

    ```bash
    ffmpeg -i Auntie.Edna.2018.1080p.BluRay.x264-[YTS.AM].mp4 -filter_complex "scale=1280:720:force_original_aspect_ratio=decrease,pad=1280:720:-1:-1,setsar=1,subtitles=titl.srt:charenc=CP1250:force_style='Fontname=Arial,Fontsize=20,OutlineColour=&H100000000,Outline=1,Alignment=2,MarginV=1,Shadow=1,PrimaryColour=&H0000FFFF'[v]" -map "[v]" -map 0:a -c:a copy -c:v libx265 -crf 28 Auntie-Edna.mp4
    ```

![](/img/ffmpeg_1/skalirano_MarginV_1_H265.png)

9.  Kako bi recimo isekli deo fajla i na njega nalepili titl.  
    Evo primera kako iz desete epizode šeste sezone *Game of Thrones* izrenderovati titl na segment od **00:57:14** do **01:01:51** u kome *Lyanna Mormont* drži istorijski govor Severnjacima:

    ```bash
    ffmpeg -ss 00:57:14 -to 01:01:51 -copyts -i GoT.S06E10.mkv -vf "subtitles=GoT.S06E10.srt:charenc=CP1250:force_style='Fontname=Arial,Fontsize=24,OutlineColour=&H100000000,Outline=1,Alignment=2,Shadow=1,PrimaryColour=&H0000FFFF'" -c:a copy -ss 00:57:14 -y king_in_the_north.mp4
    ```

{{< youtube my2r8tVEqsQ >}}

I to bi bilo to...
