---
title: "Kako koristiti Debian-OpenBox"
date: "2021-01-13"
author: "Peja Badžić"
tags: ["virtualbox"]
categories: ["instalacija"]
summary: "Ova verzija Debiana 10 sa OpenBox Windows Menadžerom (WM) sadrži programe po mom izboru.Možda ima funkcionalnijih, možda ima lakših za hardver i korišćenje, ali dole navedeni su po mom mišljenju optimalni za upotrebu."
description: "Ova verzija Debiana 10 sa OpenBox Windows Menadžerom (WM) sadrži programe po mom izboru.Možda ima funkcionalnijih, možda ima lakših za hardver i korišćenje, ali dole navedeni su po mom mišljenju optimalni za upotrebu."
featured: true
thumbnail: "/img/Kako_koristiti_Debian-OpenBox/anim_320.gif"
---

> Ova verzija Debiana 10 sa OpenBox Windows Menadžerom (WM) sadrži programe po mom izboru.Možda ima funkcionalnijih, možda ima lakših za hardver i korišćenje, ali dole navedeni su po mom mišljenju optimalni za upotrebu.

***STARTOVANJE:***  
Za startovanje najčešće korišćenih programa predvideo sam 3 načina:

> ![:left](/img/Kako_koristiti_Debian-OpenBox/anim_320.gif "Turntable") 1. Desnim klikom na radnu površinu (*Wallpaper*)i izborom sa glavnog padajućeg menija (ostali su u podmeniju *Applications*)  
> 2\. Prečicom sa tastature:  
> \- Fajl menadžer *PCManFM-QT* - <mark style="background-color: lightblue"><strong><em>WIN+F</em></strong></mark>  
> \- WEB pretraživač *Firefox-ESR* - <mark style="background-color: lightblue"><strong><em>WIN+W</em></strong></mark>  
> \- Tekst editor *Geany* - <mark style="background-color: lightblue"><strong><em>WIN+E</em></strong></mark>  
> \- Terminal emulator *Terminator* - <mark style="background-color: lightblue"><strong><em>WIN+T</em></strong></mark>  
> \- Pokretač programa (*Launcher*)*DMenu* - <mark style="background-color: lightblue"><strong><em>WIN+M</em></strong></mark>  
> 3\. Prečicom <mark style="background-color: lightblue"><strong><em>WIN+M</em></strong></mark> otvaramo *DMenu*.Sa svakim unesenim slovom izbor ponuđenih programa se smanjuje i kad nam dosadi kucanje, tasterima levo-desno pronađemo i startujemo traženi sa <mark style="background-color: lightblue"><strong><em>ENTER</em></strong></mark>.  
> Obratiti pažnju da dok se *DMenu* ne isključi sa <mark style="background-color: lightblue"><strong><em>ESC</em></strong></mark>, Debian ne prihvata nijednu komandu.

*****PSEUDO-TILING:*****

> *OpenBox* je pokretljiv (*Tiling*) WM. Često imamo potrebu da nekoliko prozora budu otvoreni istovremeno.Prilično je neugodno svaki čas dizati i spuštati program u Task Bar. Sa druge strane, mnogi od nas nisu profesionalni programeri pa namn nije potreban Tiling WM kao što su: *Qtile, i3, SpectrWM, AwesomeWM*, i ostali. Tu nastupa *Pseudo Tiling*: pomoću prečica sa tastature moguće je u OpenBoxu ostvariti elementarnu *tiling* funkciju.  
> Instalacionom skriptom to je predefinisano, tako da se otvoreni prozor može jednim klikom pozicionirati po želji:

WIN+F (startovani PCManFM-QT)  
![startovani PCManFM-QT](/img/Kako_koristiti_Debian-OpenBox/CTRL_F.png "startovani PCManFM-QT")

ALT+KP_1 (ALT + 1 sa numeričke tastature)  
![donja leva četvrtina](/img/Kako_koristiti_Debian-OpenBox/CTRL_KP_1.png "donja leva četvrtina")

ALT+KP_2 (ALT + 2 sa numeričke tastature)  
![donja polovina](/img/Kako_koristiti_Debian-OpenBox/CTRL_KP_2.png "donja polovina")

ALT+KP_3 (ALT + 3 sa numeričke tastature)  
![donja desna četvrtina](/img/Kako_koristiti_Debian-OpenBox/CTRL_KP_3.png "donja desna četvrtina")

ALT+KP_6 (ALT + 6 sa numeričke tastature)  
![desna polovina](/img/Kako_koristiti_Debian-OpenBox/CTRL_KP_6.png "desna polovina")

ALT+KP_9 (ALT + 9 sa numeričke tastature)  
![gornja desna četvrtina](/img/Kako_koristiti_Debian-OpenBox/CTRL_KP_9.png "gornja desna četvrtina")

ALT+KP_8 (ALT + 8 sa numeričke tastature)  
![gornja polovina](/img/Kako_koristiti_Debian-OpenBox/CTRL_KP_8.png "gornja polovina")

ALT+KP_4 (ALT + 4 sa numeričke tastature)  
![leva polovina](/img/Kako_koristiti_Debian-OpenBox/CTRL_KP_4.png "leva polovina")

ALT+KP_5 (ALT + 5 sa numeričke tastature) - maksimizirano  
![fullscreen](/img/Kako_koristiti_Debian-OpenBox/CTRL_KP_5.png "fullscreen")

ALT+KP_0 (ALT + 0 sa numeričke tastature) - minimizirano  
![Task_Bar](/img/Kako_koristiti_Debian-OpenBox/CTRL_KP_0.png "Task_Bar") Naravno sa <mark style="background-color: lightblue"><strong><em>ALT+TAB</em></strong></mark> biramo program koji je u fokusu (za njega važi *pseudo-tiling* komanda koju unesemo)  
![demo](/img/Kako_koristiti_Debian-OpenBox/clip.gif "demo")

> ***PANEL TINT2:***  
> **U *Quick Launch* baru panela *tint2* su ikonice za pokretanje programa:**
>
> - terminala <mark style="background-color: lightblue"><strong><em>Urxvt</em></strong></mark> -a, uz već pomenuti <mark style="background-color: lightblue"><strong><em>Terminator</em></strong></mark>
> - fajl menadžera <mark style="background-color: lightblue"><strong>PCManFM-Qt</strong></mark>
> - paket menadžera <mark style="background-color: lightblue"><strong><em>Synaptic</em></strong></mark> -a,
> - dvopanelnog fajl menadžera <mark style="background-color: lightblue"><strong><em>Double Commander</em></strong></mark> -a
> - fajl menadžera <mark style="background-color: lightblue"><strong><em>Ranger</em></strong></mark>
> - WEB *Browser*-a <mark style="background-color: lightblue"><strong><em>Firefox-ESR</em></strong></mark>
> - media plejera <mark style="background-color: lightblue"><strong><em>VLC</em></strong></mark>
> - audio plejera čudnog imena koji radi u terminalu <mark style="background-color: lightblue"><strong><em>ncmpcpp</em></strong></mark>  
>   ![Quick_Launch](/img/Kako_koristiti_Debian-OpenBox/Quick_Launch.png "Quick_Launch")

> **U *Systen Tray*-u panela *tint2* su ikonice za pokretanje:**
>
> - Izbora rasporeda tastature  
>   (engleski,srpska latinica i srpska ćirilica, menja se sa <mark style="background-color: lightblue"><strong><em>SHIFT+SHIFT</em></strong></mark> )
> - Podešavanje jačine zvuka  
>   (vertikalni klizač, može da se startuje i sa <mark style="background-color: lightblue"><strong><em>WIN+V</em></strong></mark> )
> - Podešavanje mreže  
>   (žičane i bežične)
> - Vreme i datum  
>   ![System_Tray](/img/Kako_koristiti_Debian-OpenBox/systray.png "System_Tray")
