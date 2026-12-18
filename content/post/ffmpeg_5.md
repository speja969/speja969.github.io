---
title: "FFmpeg - 5. deo"
date: "2021-02-19"
author: "Peja Badžić"
tags: ["softver", "multimedija"]
categories: ["radionica", "učionica"]
series: ["linux"]
summary: "FFmpeg - rad sa audio fajlovima. Osnovna konverzija jednog audio formata u drugi (na primer MP3 u WMA): Konverzija WAV u MP3 uz redukovanje na 1 audio kanal (mono), audio bitrejt na 64 kbps i sample rate na 22050 Hz"
description: "FFmpeg - rad sa audio fajlovima. Osnovna konverzija jednog audio formata u drugi (na primer MP3 u WMA): Konverzija WAV u MP3 uz redukovanje na 1 audio kanal (mono), audio bitrejt na 64 kbps i sample rate na 22050 Hz"
thumbnail: "/img/ffmpeg_1/FFmpeg_logo_128.png"
lastmod: "2026-12-18"
---

{{% notice info "Ažurirano decembra 2026." %}}
Komande su ponovo proverene i usklađene sa FFmpeg-om iz Debiana 13 *Trixie* (7.1) i Debiana 14 *Forky* (8.1): sve rade bez izmena.
{{% /notice %}}

------------------------------------------------------------------------

## ***FFmpeg* - rad sa audio fajlovima** {#_ffmpeg_---rad-sa-audio-fajlovima}

------------------------------------------------------------------------

------------------------------------------------------------------------

1.  Osnovna konverzija jednog audio formata u drugi (na primer MP3 u WMA):

    ```bash
    ffmpeg -i input.mp3 output.wma
    ```

2.  Konverzija WAV u MP3 uz redukovanje na 1 audio kanal (mono), audio bitrejt na 64 kbps i *sample rate* na 22050 Hz

    ```bash
    ffmpeg -i input.wav -ac 1 -ab 64000 -ar 22050 output.mp3
    ```

3.  Konverzija MP3 fajla u WAV sa jednokanalnim 16-bitnim zvukom i *sample rate*-om od 16000 Hz:

    ```bash
    ffmpeg -i 111.mp3 -acodec pcm_s16le -ac 1 -ar 16000 out.wav
    ```

4.  Grupna konverzija svih MP3 fajlova u aktivnom direktorijumu ***batch conversion*** u istoimene WAV fajlove sa sufiksom *-encoded*:

    ```bash
    for i in *.mp3; do ffmpeg -i "$i" -acodec pcm_s16le -ac 1 -ar 22050 "${i%.mp3}-encoded.wav"; done
    ```

5.  Isecanje dela u trajanju od 30 sekundi počev od 60-te sekunde (sistem označavanja vremena u sekundama):

    ```bash
    ffmpeg -i input.mp3 -ss 60 -t 30 output.wav
    ```

6.  Isecanje dela u trajanju od 30 sekundi počev od 60-te sekunde (sistem označavanja vremena u sformatu HH:MM:SS:

    ```bash
    ffmpeg -i input.mp3 -ss 0:01:00 -t 0:00:30 output.wav
    ```

7.  Deljenje jednog MP3 fajla na segmente dužine 3 sekunde:

    ```bash
    ffmpeg -i somefile.mp3 -f segment -segment_time 3 -c copy out%03d.mp3
    ```

------------------------------------------------------------------------

------------------------------------------------------------------------

### **Ekstrakcija Audio fajla iz Video fajla** {#ekstrakcija-audio-fajla-iz-video-fajla}

------------------------------------------------------------------------

1.  Iz video fajla <mark style="background-color: lightblue"><strong><em>video.mp4</em></strong></mark> izvući ćemo audio zapis kao <mark style="background-color: lightblue"><strong><em>music.mp3</em></strong></mark>:

    ```bash
    ffmpeg -i video.mp4 -f mp3 -ab 192000 -vn music.mp3
    ```

    gde je:  
    <mark style="background-color: lightblue"><strong>-i</strong></mark> - imput, oznaka da sledi fajl koji obrađujemo  
    <mark style="background-color: lightblue"><strong>-f</strong></mark> - daje do znanja FFmpeg-u da je izlazni format mp3  
    <mark style="background-color: lightblue"><strong>-ab</strong></mark> - traži da izlazni mp3 ima bitrejt od 192000 bps (bita po sekundi) ili 192 Kbps  
    <mark style="background-color: lightblue"><strong>-vn</strong></mark> - isključuje video strim iz konverzije (*video no*)

------------------------------------------------------------------------

### **Zamena Audio strima u Video fajlu - bez re-enkodiranja** {#zamena-audio-strima-u-video-fajlu---bez-re-enkodiranja}

------------------------------------------------------------------------

- prioritetni metod:

  ```bash
  ffmpeg -i video.mp4 -i audio.mp3 -c:v copy -map 0:v:0 -map 1:a:0 new.mp4
  ```

  gde je:  
  <mark style="background-color: lightblue"><strong>-i</strong></mark> - imput, oznaka da sledi fajl koji obrađujemo  
  <mark style="background-color: lightblue"><strong>-f</strong></mark> - daje do znanja FFmpeg-u da je izlazni format mp3  
  <mark style="background-color: lightblue"><strong>-c:v copy -map 0:v:0</strong></mark> - oznaka da se mapira (bira) video strim prvog fajla i kopira bez re-enkodiranja  
  <mark style="background-color: lightblue"><strong>-map 1:a:0</strong></mark> - mapira se audio strim drugog fajla

------------------------------------------------------------------------

### **Zamena Audio strima u Video fajlu - bez re-enkodiranja sa zadatim kašnjenjem** {#zamena-audio-strima-u-video-fajlu---bez-re-enkodiranja-sa-zadatim-kašnjenjem}

------------------------------------------------------------------------

- kašnjenje 0,25 sekundi:

  ```bash
  ffmpeg -i 36.MOV -itsoffset -0.25 -i 36.wav -map 0:v -map 1:a -c copy -y 36-encoded.mov
  ```

------------------------------------------------------------------------

### **Ekstrakcija Audio strima iz Video fajla - uz re-enkodiranje** {#ekstrakcija-audio-strima-iz-video-fajla---uz-re-enkodiranje}

------------------------------------------------------------------------

- U Vorbis audio format:

  ```bash
  ffmpeg -i videofile.mp4 -vn -acodec libvorbis audiofile.ogg
  ```

- U mp3:

  ```bash
  ffmpeg -i videofile.mp4 -vn -acodec libmp3lame audiofile.mp3
  ```

- Ako hoćemo čisto kopiranje audio strima iz video fajla bez re-enkodiranja:

  ```bash
  ffmpeg -i videofile.mp4 -vn -acodec copy audiofile.mp3
  ```

  Ali pre toga treba da smo sigurni da je kopirani audio strim kompatibilan sa zadatim formatom .Šta ako je recimo AAC ?.  
  Tada bi kopiranje izveli sa zamenom *mp3* --\> *aac* u prethodnoj komandi.

- Evo kako bi proverili audio format pre zadavanja komande kopiranja (*batch verzija*):

  ```
  for file in *; do ffprobe $file 2>&1 |grep Audio; done
  ```
