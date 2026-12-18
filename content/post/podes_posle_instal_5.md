---
title: "Debian 10 u VirtualBox-u - 5.deo"
date: "2021-01-06"
author: "Peja Badžić"
tags: ["postinstall settings"]
categories: ["instalacija"]
summary: "Muzički plejer ncmpcpp. ncmpcpp startujemo desnim klikom na radnu površinu ( Wallpaper ) --> ncmpcpp : 2. Dobijamo ovo: 3. Da bi se koristio treba da izmenimo putanju do foldera sa muzičkim fajlovima:"
description: "Muzički plejer ncmpcpp. ncmpcpp startujemo desnim klikom na radnu površinu ( Wallpaper ) --> ncmpcpp : 2. Dobijamo ovo: 3. Da bi se koristio treba da izmenimo putanju do foldera sa muzičkim fajlovima:"
thumbnail: "/img/min_Buster_Vbox_2/1969416_128.png"
---

------------------------------------------------------------------------

## Muzički plejer ***ncmpcpp*** {#muzički-plejer-_ncmpcpp_}

------------------------------------------------------------------------

![:left](/img/min_Buster_Vbox_2/1969416_128.png)[Instaliranje min. Debiana 10 (Buster) u VirtualBox-u - 1.deo](/post/min_buster_vbox/)  
[Instaliranje min. Debiana 10 (Buster) u VirtualBox-u - 2.deo](/post/min_buster_vbox_2/)  
[Podešavanje posle instalacije - 3.deo PCManFM-Qt](/post/podes_posle_instal_31/)  
[Podešavanje posle instalacije - 4.deo Podešavanje izgleda](/post/podes_posle_instal_4/)  
<mark style="background-color: #43BFC7"><strong><em>Podešavanje posle instalacije - 5.deo Muzički plejer ncmpcpp</em></strong></mark>
[Podešavanje posle instalacije - 6.deo SWAP fajl](/post/podes_posle_instal_6/)

1.  ***ncmpcpp*** startujemo desnim klikom na radnu površinu (*Wallpaper*) --\> *ncmpcpp* :

![ncmpcpp](/img/podes_posle_instal_5/ncmpcpp.png "ncmpcpp") 2. Dobijamo ovo:

![ncmpcpp](/img/podes_posle_instal_5/pocetni_ncmpcpp.png "ncmpcpp") 3. Da bi se koristio treba da izmenimo putanju do foldera sa muzičkim fajlovima:

- Otvorimo fajl menadžer PCManFM-QT sa <mark style="background-color: lightblue"><strong><em>WIN+F</em></strong></mark> , zatim <mark style="background-color: lightblue"><strong><em>F6</em></strong></mark> da bi dobili *split view*
- Sa jedne strane otvorimo folder *.mpd* , a sa druge folder u kome čuvamo muziku (u primeru je to *Muzika* u šerovanom folderu *sf_8300-podaci*)

![pcmanfm-qt_mpd](/img/podes_posle_instal_5/pcmanfm-qt_mpd.png "pcmanfm-qt_mpd") 4. Desnim klikom na folder *MUZIKA* iskopiramo putanju u klipbord, ![MUZIKA](/img/podes_posle_instal_5/MUZIKA.png "MUZIKA")

5.  Sa druge strane desnim klikom na fajl *mpd.conf* otvaramo ga u editoru *Geany* ili *Mousepad*: ![mpd](/img/podes_posle_instal_5/mpd.png "mpd")

6.  Obe *default* putanje <mark style="background-color: lightblue"><strong><em>~/Music</em></strong></mark> zamenimo onom iz klipborda: ![mpd,conf](/img/podes_posle_instal_5/mpd.conf.png "mpd.conf")

7.  Istu zamenu *default* putanje <mark style="background-color: lightblue"><strong><em>~/Music</em></strong></mark> uradimo i u fajlu *config* u folderu *.ncmpcpp*: ![pcmanfm-qt config](/img/podes_posle_instal_5/pcmanfm-qt_config.png "pcmanfm-qt config") ![config](/img/podes_posle_instal_5/config.png "config")

8.  <mark style="background-color: lightblue"><strong><em>WIN+X</em></strong></mark> --\> *Reboot*
