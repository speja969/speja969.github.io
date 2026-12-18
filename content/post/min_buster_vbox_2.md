---
title: "Debian 10 u VirtualBox-u - 2.deo"
date: "2021-01-02"
author: "Peja Badžić"
tags: ["virtualbox"]
categories: ["instalacija"]
summary: "Instaliranje u VirtualBox-u - 2.deo. U prvom delu smo instalirali Virtuelnu Mašinu sa minimalnim Debianom 10, ali bez grafičkog okruženja. U nastavku ćemo instalirati OpenBox Windows Manager koji može da se koristi samostalno bez grafičkog okruženja ( Desktop Environment) . Više o pojmovima Desktop …"
description: "Instaliranje u VirtualBox-u - 2.deo. U prvom delu smo instalirali Virtuelnu Mašinu sa minimalnim Debianom 10, ali bez grafičkog okruženja. U nastavku ćemo instalirati OpenBox Windows Manager koji može da se koristi samostalno bez grafičkog okruženja ( Desktop Environment) . Više o pojmovima Desktop …"
thumbnail: "/img/min_Buster_Vbox_2/1969416_128.png"
---

------------------------------------------------------------------------

## **Instaliranje u VirtualBox-u - 2.deo** {#instaliranje-u-virtualbox-u---2deo}

------------------------------------------------------------------------

![:left](/img/min_Buster_Vbox_2/1969416_128.png)[Instaliranje min. Debiana 10 (Buster) u VirtualBox-u - 1.deo](/post/min_buster_vbox/)  
<mark style="background-color: #43BFC7"><strong><em>Instaliranje min. Debiana 10 (Buster) u VirtualBox-u - 2.deo</em></strong></mark>
[Podešavanje posle instalacije - 3.deo PCManFM-Qt](/post/podes_posle_instal_31/)  
[Podešavanje posle instalacije - 4.deo Podešavanje izgleda](/post/podes_posle_instal_4/)  
[Podešavanje posle instalacije - 5.deo Muzički plejer ncmpcpp](/post/podes_posle_instal_5/)  
[Podešavanje posle instalacije - 6.deo SWAP fajl](/post/podes_posle_instal_6/)

> U prvom delu smo instalirali Virtuelnu Mašinu sa minimalnim Debianom 10, ali bez grafičkog okruženja. U nastavku ćemo instalirati *OpenBox Windows Manager* koji može da se koristi samostalno bez grafičkog okruženja (*Desktop Environment)*.  
> Više o pojmovima *Desktop Environment* i *Windows Manager* na adresi:  
> <https://wiki.debian.org/DesktopEnvironment>  
> Pored OpenBox WM, biće prikazana i instalacija najpotrebnijih programa koji po mom mišljenju minimalno zauzimaju resurse računara:

1.  U VirtualBox menadžeru startujemo našu Virtuelnu Mašinu klikom na *Start*: ![Startujemo VM](/img/min_Buster_Vbox_2/startujemo_VM.png "Startujemo VM")

2.  Ulogujemo se i unesemo *password*: ![Startujemo VM](/img/min_Buster_Vbox_2/ulogujemo_se.png "Login i Password")

3.  Uradimo *Update* repozitorijuma sa najnovijim dostupnim programima i *Upgrade*-ujemo sistem:

    ```bash
    sudo apt update && sudo apt upgrade
    ```

    ![Update i Upgrade](/img/min_Buster_Vbox_2/update_upgrade.png "update i upgrade")

4.  Instaliramo ***git:***

    ```
    sudo apt install git
    ```

    ![Install git](/img/min_Buster_Vbox_2/install_git.png "Install git")

5.  Instaliramo *VirtualBox Guest Additions* da bi mogli da koristimo spoljne periferije Host OS-a, kao i da izaberemo veću rezoluciju po želji.

    - Najpre iz padajućeg menija ***Devices*** selektujemo ***Insert Guest Additions CD Image***.

    - ```bash
      sudo mount /dev/sr0 /mnt
      ```

    - ```bash
      cd /mnt
      ```

    - ```bash
      sudo apt-get install build-essential linux-headers-`uname -r` dkms
      ```

    - ```bash
      sudo ./VBoxLinuxAdditions.run
      ```

6.  Zatim treba dodati ***USERA*** vboxsf grupi.

    - ```bash
      sudo adduser USER vboxsf #pri čemu umesto USER unesemo svoj username.
      ```

    - ```bash
      sudo reboot  #restartujemo sistem
      ```

7.  Ulogujemo se i unesemo *password*: ![Startujemo VM](/img/min_Buster_Vbox_2/ulogujemo_se.png "Login i Password")

8.  Kloniramo repozitorijum koji sam postavio na *GitHub*-u

    ```bash
    git clone https://github.com/speja969/Buster_Box_v2.git
    ```

    ![Kloniramo repozitorijum](/img/min_Buster_Vbox_2/git_clone_Buster_box_v2.png "kloniramo Repo")

9.  Premestimo aktivni direktorijum na folder u kome klonirani repozitorijum:

    ```bash
    cd Buster_Box_v2
    ```

    ![cd](/img/min_Buster_Vbox_2/cd_Buster_Box_v2.png "cd")

10. Promenimo ovlašćenja pristupa za ceo Repo i sav sadržaj rekurzivno:

    ```bash
    sudo chmod --recursive 777 .
    ```

11. Ako izlistamo sadržaj foldera videćemo između ostalog i folder *scripts*:

    ```bash
    ls
    ```

![ls](/img/min_Buster_Vbox_2/ls.png "ls")

12. Premestimo aktivni direktorijum na folder scripts, u kome kad ga izlistamo uočavamo fajl *Buster_Box_v2.sh*:

```bash
cd scripts
```

```bash
ls
```

![cd scripts](/img/min_Buster_Vbox_2/cd_scripts_ls.png "cd scripts")

13. U sledećem koraku startujemo izvršavanje ***BASH*** scripte koja će instalirati OpenBox kao i ostale izabrane programe:

```bash
sudo ./Buster_Box_v2.sh
```

Izvršenje skripte ne zahteva interakciju od korisnika, ali može da potraje...

14. Sada treba da restartujemo sistem, nakon čega će nas sačekati LightDM sa svojim login prozorom:

```bash
sudo reboot
```

15. U LightDM unesemo username i password i naći ćemo se u grafičkom okruženju:

![LightDM](/img/min_Buster_Vbox_2/LightDM.png "lightdm") ![OpenBox](/img/min_Buster_Vbox_2/OpenBox.png "OpenBox")

16. Slede podešavanja koja će biti obrađena u trećem delu.
