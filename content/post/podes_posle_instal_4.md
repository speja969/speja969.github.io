---
title: "Debian 10 u VirtualBox-u - 4.deo"
date: "2021-01-05"
author: "Peja Badžić"
tags: ["postinstall settings"]
categories: ["instalacija"]
summary: "Podešavanje izgleda. Podešavanje izgleda počećemo desnim klikom na radnu površinu ( Wallpaper ) --> Applications --> Settings --> Customize Look and Feel: Dobijamo ovo:"
description: "Podešavanje izgleda. Podešavanje izgleda počećemo desnim klikom na radnu površinu ( Wallpaper ) --> Applications --> Settings --> Customize Look and Feel: Dobijamo ovo:"
thumbnail: "/img/min_Buster_Vbox_2/1969416_128.png"
---

------------------------------------------------------------------------

## **Podešavanje izgleda** {#podešavanje-izgleda}

------------------------------------------------------------------------

![:left](/img/min_Buster_Vbox_2/1969416_128.png)[Instaliranje min. Debiana 10 (Buster) u VirtualBox-u - 1.deo](/post/min_buster_vbox/)  
[Instaliranje min. Debiana 10 (Buster) u VirtualBox-u - 2.deo](/post/min_buster_vbox_2/)  
[Podešavanje posle instalacije - 3.deo PCManFM-Qt](/post/podes_posle_instal_31/)  
<mark style="background-color: #43BFC7"><strong><em>Podešavanje posle instalacije - 4.deo Podešavanje izgleda</em></strong></mark>
[Podešavanje posle instalacije - 5.deo Muzički plejer ncmpcpp](/post/podes_posle_instal_5/)  
[Podešavanje posle instalacije - 6.deo SWAP fajl](/post/podes_posle_instal_6/)

1.  Podešavanje izgleda počećemo desnim klikom na radnu površinu (*Wallpaper*) --\> Applications --\> Settings --\> Customize Look and Feel:

    ![Customize Look and Feel](/img/podes_posle_instal_4/Customize_Look_and_Feel.png "Customize Look and Feel.png")

2.  Dobijamo ovo:

![Nepodešeni Customize Look and Feel](/img/podes_posle_instal_4/Nepodeseni_CLF.png "Nepodešeni Customize Look and Feel") 3. U tabu *Widget* izaberemo *style* prema želji jer se *preview* izabrane teme odmah pojavljuje sa desne strane. Moja topla preporuka je da izaberete *Arc-Dark*:

![Arc-Dark](/img/podes_posle_instal_4/Arc-Dark.png "Arc-Dark") 4. U tabu *Icon Theme* između ponuđenih opcija izaberemo izgled ikonica ![Gnome](/img/podes_posle_instal_4/Icon_Theme.png "Gnome")

5.  Podesavanje QT tema na GTK baziranom sistemu:

- Instaliramo *qt4-qtconfig* i *qt5-style-plugins*

  ```bash
  sudo apt-get install qt4-qtconfig
  sudo apt-get install qt5-style-plugins
  ```

- Otvorimo *QT 4 Settings* aplikaciju, u tabu Appearance promenimo *GUI Style* u *GTK+* i upamtimo promenu sa <mark style="background-color: lightblue"><strong><em>CTRL+S</em></strong></mark>

![QT 4 Settings](/img/podes_posle_instal_4/QT_4_Settings.png "QT 4 Settings") ![GTKplus](/img/podes_posle_instal_4/GTKplus.png "GTKplus")

- Za QT 5 aplikacije:

  ```bash
  sudo su root
  sudo echo "QT_QPA_PLATFORMTHEME=gtk2" >> /etc/environment
  exit
  ```
