---
title: "FFmpeg - 2. deo"
date: "2021-02-04"
author: "Peja Badžić"
tags: ["softver", "multimedija"]
categories: ["radionica", "učionica"]
series: ["linux"]
summary: "FFmpeg - napredne opcije."
description: "FFmpeg - napredne opcije."
thumbnail: "/img/ffmpeg_1/FFmpeg_logo_128.png"
lastmod: "2026-12-18"
---

{{% notice info "Ažurirano decembra 2026." %}}
Komande su ponovo proverene i usklađene sa FFmpeg-om iz Debiana 13 *Trixie* (7.1) i Debiana 14 *Forky* (8.1). Izmene su označene sa **(2026)**.
{{% /notice %}}

------------------------------------------------------------------------

## ***FFmpeg* - napredne opcije** {#_ffmpeg_---napredne-opcije}

#### preuzeto [odavde](https://gist.github.com/protrolium/e0dbd4bb0f1a396fcb55) {#preuzeto-odavdehttpsgistgithubcomprotroliume0dbd4bb0f1a396fcb55}

------------------------------------------------------------------------

------------------------------------------------------------------------

### **Converting Audio into Different Formats / Sample Rates** {#converting-audio-into-different-formats--sample-rates}

------------------------------------------------------------------------

Minimal example: transcode from MP3 to WMA:  

```bash
ffmpeg -i input.mp3 output.wma
```

------------------------------------------------------------------------

You can get the list of supported formats with:  

```bash
ffmpeg -formats
```

------------------------------------------------------------------------

You can get the list of installed codecs with:  

```bash
ffmpeg -codecs
```

------------------------------------------------------------------------

Convert WAV to MP3, mix down to mono (use 1 audio channel), set bit rate to 64 kbps and sample rate to 22050 Hz:  

```bash
ffmpeg -i input.wav -ac 1 -ab 64000 -ar 22050 output.mp3
```

------------------------------------------------------------------------

  

Convert any MP3 file to WAV 16khz mono 16bit:  

```
ffmpeg -i 111.mp3 -acodec pcm_s16le -ac 1 -ar 16000 out.wav
```

------------------------------------------------------------------------

Convert any MP3 file to WAV 20khz mono 16bit for ADDAC WAV Player:

```bash
ffmpeg -i 111.mp3 -acodec pcm_s16le -ac 1 -ar 22050 out.wav
```

------------------------------------------------------------------------

#### **cd into dir for batch process:** {#cd-into-dir-for-batch-process}

```bash
for i in *.mp3; do ffmpeg -i "$i" -acodec pcm_s16le -ac 1 -ar 22050 "${i%.mp3}-encoded.wav"; done
```

------------------------------------------------------------------------

Picking the 30 seconds fragment at an offset of 1 minute:

**In seconds:**

```bash
ffmpeg -i input.mp3 -ss 60 -t 30 output.wav
```

**In HH:MM:SS format:**

```bash
ffmpeg -i input.mp3 -ss 0:01:00 -t 0:00:30 output.wav
```

------------------------------------------------------------------------

Split an audio stream at specified segment rate (e.g. 3 seconds)  

```bash
ffmpeg -i somefile.mp3 -f segment -segment_time 3 -c copy out%03d.mp3
```

------------------------------------------------------------------------

------------------------------------------------------------------------

### **Extract Audio:** {#extract-audio}

```bash
ffmpeg -i input-video.avi -vn -acodec copy output-audio.aac 
```

- <mark style="background-color: #50C7FF"><strong><em>vn</em></strong></mark> is no video.
- <mark style="background-color: #50C7FF"><strong><em>acodec</em></strong></mark> copy says use the same audio stream that's already in there.

```bash
ffmpeg -i video.mp4 -f mp3 -ab 192000 -vn music.mp3
```

- The <mark style="background-color: #50C7FF"><em><strong>-i</strong></em></mark> option in the above command is simple: it is the path to the input file.
- The second option <mark style="background-color: #50C7FF"><em><strong>-f</strong></em></mark> mp3 tells ffmpeg that the ouput is in mp3 format.
- The third option i.e <mark style="background-color: #50C7FF"><em><strong>-ab 192000</strong></em></mark> tells ffmpeg that we want the output to be encoded at 192Kbps and <mark style="background-color: #50C7FF"><em><strong>-vn</strong></em></mark> tells ffmpeg that we dont want video.
- The last param is the name of the output file.

------------------------------------------------------------------------

------------------------------------------------------------------------

### **Replace Audio on a Video without re-encoding** {#replace-audio-on-a-video-without-re-encoding}

------------------------------------------------------------------------

##### **preferred method:** {#preferred-method}

```bash
ffmpeg -i INPUT.mp4 -i AUDIO.wav -shortest -c:v copy -c:a aac -b:a 256k OUTPUT.mp4
```

------------------------------------------------------------------------

strip audio stream away from video

```bash
ffmpeg -i INPUT.mp4 -codec copy -an OUTPUT.mp4
```

------------------------------------------------------------------------

combine the two streams together (new audio with originally exisiting video)

```bash
ffmpeg -i 36.MOV -i 36.wav -map 0:v -map 1:a -c copy -y 36-encoded.mov
```

------------------------------------------------------------------------

or add an offset to audio  

```bash
ffmpeg -i 36.MOV -itsoffset -0.25 -i 36.wav -map 0:v -map 1:a -c copy -y 36-encoded.mov
```

------------------------------------------------------------------------

------------------------------------------------------------------------

> You say you want to "extract audio from them (mp3 or ogg)".  
> But what if the audio in the mp4 file is not one of those? you'd have to transcode anyway.  
> So why not leave the audio format detection up to ffmpeg?
>
> To convert one file:
>
> ```bash
> ffmpeg -i videofile.mp4 -vn -acodec libvorbis audiofile.ogg 
> ```
>
> To convert many files:
>
> ```bash
> for vid in *.mp4; do ffmpeg -i "$vid" -vn -acodec libvorbis "${vid%.mp4}.ogg"; done 
> ```
>
> You can of course select any ffmpeg parameters for audio encoding that you like, to set things like bitrate and so on.
>
> Use <mark style="background-color: #50C7FF"><em><strong>-acodec libmp3lame</strong></em></mark> and change the extension from <mark style="background-color: #50C7FF"><em><strong>.ogg</strong></em></mark> to <mark style="background-color: #50C7FF"><em><strong>.mp3</strong></em></mark> for mp3 encoding.
>
> If what you want is to really extract the audio, you can simply "copy" the audio track to a file using -acodec copy. Of course, the main difference is that transcoding is slow and cpu-intensive, while copying is really quick as you're just moving bytes from one file to another. Here's how to copy just the audio track (assuming it's in mp3 format):
>
> ```bash
> ffmpeg -i videofile.mp4 -vn -acodec copy audiofile.mp3 
> ```
>
> Note that in this case, the audiofile format has to be consistent with what the container has (i.e. if the audio is AAC format, you have to say audiofile.aac). You can use the ffprobe command to see which formats you have, this may provide some information:
>
> ```bash
> for file in *; do ffprobe $file 2>&1 |grep Audio; done 
> ```
>
> A possible way to automatically parse the audio codec and name the audio file accordingly would be:
>
> ```bash
> for file in *mp4 *avi; do ffmpeg -i "$file" -vn -acodec copy "$file".`ffprobe "$file" 2>&1 |sed -rn 's/.*Audio: (...), .*/\1/p'`; done
> ```

**(2026)** Ova petlja danas ne radi: FFmpeg iza imena kodeka ispisuje i dodatne podatke (npr. *aac (LC)*), pa *sed* ne nađe ništa i fajl ostane bez nastavka. Pouzdanije je pitati *ffprobe* direktno:

```bash
for file in *mp4 *avi; do ext=$(ffprobe -v error -select_streams a:0 -show_entries stream=codec_name -of csv=p=0 "$file"); ffmpeg -i "$file" -vn -acodec copy "${file%.*}.$ext"; done
```
>
> Note that this command uses sed to parse output from ffprobe for each file, it assumes a 3-letter \>audio codec name (e.g. mp3, ogg, aac) and will break with anything different.

------------------------------------------------------------------------

**Encoding multiple files**

You can use a Bash "for loop" to encode all files in a directory:

```bash
mkdir newfiles
for f in *.m4a; do ffmpeg -i "$f" -codec:v copy -codec:a libmp3lame -q:a 2 newfiles/"${f%.m4a}.mp3"; done
```

------------------------------------------------------------------------

```bash
ffmpeg -i input.m4a -acodec libmp3lame -ab 128k output.mp3
```

m4a to mp3 conversion with ffmpeg and lame

------------------------------------------------------------------------

A batch file version of the same command would be:

```bash
for f in *.m4a; do ffmpeg -i "$f" -acodec libmp3lame -ab 256k "${f%.m4a}.mp3"; done
```

------------------------------------------------------------------------

------------------------------------------------------------------------

### **Extract Single Image from a Video at Specified Frame** {#extract-single-image-from-a-video-at-specified-frame}

- vf \[ss\]\[filename\]\[outputFileName\]  
  where <mark style="background-color: #50C7FF"><strong><em>vf</em></strong></mark> is a custom bash script as follows:

```bash
ffmpeg -ss $1 -i $2 -qmin 1 -q:v 1 -qscale:v 2 -frames:v 1 -huffman optimal $3.jpg
```

- <mark style="background-color: #50C7FF"><em><strong>ss offset</strong></em></mark> = frame number divided by FPS of video = the decimal (in milliseconds) ffmpeg needs i.e. 130.5  

------------------------------------------------------------------------

------------------------------------------------------------------------

## Merge Multiple Videos {#merge-multiple-videos}

------------------------------------------------------------------------

concat demuxer

```bash
$ cat mylist.txt
file '/path/to/file1'
file '/path/to/file2'
file '/path/to/file3'
```

```bash
$ ffmpeg -f concat -safe 0 -i mylist.txt -c copy output.mp4
```

------------------------------------------------------------------------

### **Split a Video into Images** {#split-a-video-into-images}

```bash
ffmpeg -i video.flv image%d.jpg
```

------------------------------------------------------------------------

### **Convert Images into a Video** {#convert-images-into-a-video}

```bash
ffmpeg -f image2 -i image%d.jpg imagestovideo.mp4
ffmpeg -i image-%03d.png -c:v libx264 -pix_fmt yuv420p test.mp4
ffmpeg -r 1/5 -i image-%03d.png -c:v libx264 -vf fps=25 -pix_fmt yuv420p test.mp4
```

------------------------------------------------------------------------

### **Convert Single Image into a Video** {#convert-single-image-into-a-video}

```bash
ffmpeg -loop 1 -i image.png -c:v libx264 -t 60 -pix_fmt yuv420p -vf scale=1920:1080 out.mp4
```

------------------------------------------------------------------------

### **Convert non-sequentially named Images in a directory** {#convert-non-sequentially-named-images-in-a-directory}

```bash
$ ffmpeg -framerate 30 -pattern_type glob -i '*.jpeg' -c:v libx264 -pix_fmt yuv420p gan-1.mov
```

------------------------------------------------------------------------

### **Convert image sequence of many different sizes and conform to specific frame size** {#convert-image-sequence-of-many-different-sizes-and-conform-to-specific-frame-size}

```bash
$ ffmpeg -i image-%04d.jpg -c:v libx264 -pix_fmt yuv420p -vf "scale=max(1280\,a*720):max(1280\,720/a),crop=1280:720" test.mp4
```

------------------------------------------------------------------------

### **Guarantee aspect ratio from image sequence** {#guarantee-aspect-ratio-from-image-sequence}

```bash
$ ffmpeg -i image-%04d.jpg -c:v libx264 -pix_fmt yuv420p -vf "scale=720:-2" test.mp4
```

------------------------------------------------------------------------

### **Evaluate which ratio to apply for scaling, then scale with the requisite amount of padding** {#evaluate-which-ratio-to-apply-for-scaling-then-scale-with-the-requisite-amount-of-padding}

```bash
$ ffmpeg -i image-%04d.jpg -c:v libx264 -pix_fmt yuv420p -vf "scale=iw*min(1280/iw\,720/ih):ih*min(1280/iw\,720/ih), pad=1280:720:(1280-iw*min(1280/iw\,720/ih))/2:(720-ih*min(1280/iw\,720/ih))/2" test.mp4
```

**1920 version:**

```bash
$ ffmpeg -i image-%04d.jpg -c:v libx264 -pix_fmt yuv420p -vf "scale=iw*min(1920/iw\,1080/ih):ih*min(1920/iw\,1080/ih), pad=1920:1080:(1920-iw*min(1920/iw\,1080/ih))/2:(1080-ih*min(1920/iw\,1080/ih))/2" test.mp4
```

------------------------------------------------------------------------

### **Convert .mov (JPEG-A or other codec) to H264 .mp4** {#convert-mov-jpeg-a-or-other-codec-to-h264-mp4}

```bash
ffmpeg -i input.mov -vcodec libx264 -pix_fmt yuv420p output.mp4
```

------------------------------------------------------------------------

### **Simple FLAC convert** {#simple-flac-convert}

```bash
ffmpeg -i audio.xxx -c:a flac audio.flac
```

------------------------------------------------------------------------

### **Mix Stereo to Mono** {#mix-stereo-to-mono}

You can modify a video file directly without having to re-encode the video stream.  
However the audio stream will have to be re-encoded.

**(2026)** Opcija *-map_channel* izbačena je u FFmpeg-u 7.0; isto se radi filterom *pan*.

**Left channel to mono:**

```bash
ffmpeg -i video.mp4 -af "pan=mono|c0=c0" -c:v copy mono.mp4
```

**Left channel to stereo:**

```bash
ffmpeg -i video.mp4 -af "pan=stereo|c0=c0|c1=c0" -c:v copy stereo.mp4
```

If you want to use the right channel, write <mark style="background-color: #50C7FF"><em><strong>0.1.1</strong></em></mark> instead of <mark style="background-color: #50C7FF"><em><strong>0.1.0.</strong></em></mark>

------------------------------------------------------------------------

### **Trim End of file (mp3)** {#trim-end-of-file-mp3}

Here's a command line that will slice to 30 seconds without transcoding:

```bash
ffmpeg -t 30 -i inputfile.mp3 -acodec copy outputfile.mp3
```

------------------------------------------------------------------------

### **To Encode or Re-encode ?** {#to-encode-or-re-encode-}

Do you need to cut video with re-encoding or without re-encoding mode? You can try to following below command.  
Synopsis: ***ffmpeg -i \[input_file\] -ss \[start_seconds\] -t \[duration_seconds\] \[output_file\]***

------------------------------------------------------------------------

#### **use ffmpeg cut mp4 video without re-encoding** {#use-ffmpeg-cut-mp4-video-without-re-encoding}

Example:

```bash
ffmpeg -i source.mp4 -ss 00:00:05 -t 00:00:10 -c copy cut_video.mp4
```

------------------------------------------------------------------------

#### **use ffmpeg cut mp4 video with re-encoding** {#use-ffmpeg-cut-mp4-video-with-re-encoding}

Example:

```bash
ffmpeg -i source.mp4 -ss 00:00:05 -t 00:00:10 -async 1 -strict -2 cut_video.mp4
```

If you want to cut off section from the beginning, simply drop -t 00:00:10 from the command

------------------------------------------------------------------------

#### **reduce filesize** {#reduce-filesize}

Example:

```bash
ffmpeg -i input.mov -vcodec libx264 -crf 24 output.mp4
```

It reduced a 100mb video to 9mb.. Very little change in video quality.

Example:

```bash
ffmpeg -i video.mov -vf eq=saturation=0 -s 640x480 -c:v libx264 -crf 24 output.mp4
```

make a grayscale version and scale to 640x480

------------------------------------------------------------------------

### **Convert MP4 to WEBM** {#convert-mp4-to-webm}

```bash
ffmpeg -i input.mp4 -c:v libvpx-vp9 -crf 31 -b:v 1M output.webm
```

[more info](http://trac.ffmpeg.org/wiki/Encode/VP9)

------------------------------------------------------------------------

### **Convert MKV to MP4** {#convert-mkv-to-mp4}

```bash
ffmpeg -i file.mkv
```

check for streams that you want (video/audio). be sure to convert/specify DTS 6 channel audio stream

```bash
ffmpeg -i input.mkv -strict experimental -map 0:0 -map 0:1 -c:v copy -c:a:1 libmp3lame -b:a 192k -ac 6 output.mp4
```

------------------------------------------------------------------------

### **Add Watermark overlay (png) to the center of a video** {#add-watermark-overlay-png-to-the-center-of-a-video}

```bash
ffmpeg -i source.mov -i watermark.png -filter_complex "overlay=x=(main_w-overlay_w)/2:y=(main_h-overlay_h)/2" output.mp4
```

------------------------------------------------------------------------

### **Concat a video with a reversed copy of itself for ping-pong looping effect** {#concat-a-video-with-a-reversed-copy-of-itself-for-ping-pong-looping-effect}

**(2026)** Filter *fifo* izbačen je u FFmpeg-u 7.0; video se sada deli filterom *split*:

```bash
ffmpeg -i input.mp4 -filter_complex "[0:v]split[a][b];[b]reverse[r];[a][r]concat=n=2:v=1[v]" -map "[v]" output.mp4
```

------------------------------------------------------------------------

------------------------------------------------------------------------

more commands  
<http://www.catswhocode.com/blog/19-ffmpeg-commands-for-all-needs>
