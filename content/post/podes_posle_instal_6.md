---
title: "Debian 10 u VirtualBox-u - 6.deo"
date: "2021-01-07"
author: "Peja Badžić"
tags: ["postinstall settings"]
categories: ["instalacija"]
summary: "SWAP fajl. Pored particije gde se nalazi sistem, često vidimo i jednu čija je svrha možda nejasna. To je SWAP particija. Više o tome na: https://itsfoss.com/swap-size/ Uobičajeno je da se SWAP particija instalira prilikom instalacije OS -a, mada može da se doda bilo kada. Alternativno, moguće je …"
description: "SWAP fajl. Pored particije gde se nalazi sistem, često vidimo i jednu čija je svrha možda nejasna. To je SWAP particija. Više o tome na: https://itsfoss.com/swap-size/ Uobičajeno je da se SWAP particija instalira prilikom instalacije OS -a, mada može da se doda bilo kada. Alternativno, moguće je …"
thumbnail: "/img/min_Buster_Vbox_2/1969416_128.png"
aliases: ["/post/hugo_sajt/"]
---

------------------------------------------------------------------------

## **SWAP** fajl {#swap-fajl}

------------------------------------------------------------------------

![:left](/img/min_Buster_Vbox_2/1969416_128.png)[Instaliranje min. Debiana 10 (Buster) u VirtualBox-u - 1.deo](/post/min_buster_vbox/)  
[Instaliranje min. Debiana 10 (Buster) u VirtualBox-u - 2.deo](/post/min_buster_vbox_2/)  
[Podešavanje posle instalacije - 3.deo PCManFM-Qt](/post/podes_posle_instal_31/)  
[Podešavanje posle instalacije - 4.deo Podešavanje izgleda](/post/podes_posle_instal_4/)  
[Podešavanje posle instalacije - 5.deo Muzički plejer ncmpcpp](/post/podes_posle_instal_5/)  
<mark style="background-color: #43BFC7"><strong><em>Podešavanje posle instalacije - 6.deo SWAP fajl</em></strong></mark>

> Pored particije gde se nalazi sistem, često vidimo i jednu čija je svrha možda nejasna. To je *SWAP* particija. Više o tome na:  
> <https://itsfoss.com/swap-size/>  
> Uobičajeno je da se *SWAP* particija instalira prilikom instalacije *OS*-a, mada može da se doda bilo kada. Alternativno, moguće je umesto particije formirati *SWAP* fajl koji ima istu namenu. Obe škole mišljenja imaju argumente za i protiv, ali postoji i treća koja negira potrebu za *SWAP* prostorom kod modernih računara sa 32 GB RAM-a i više.  
> Na datom linku dobićete informacije za donošenje odluke da li da uopšte predvidite *SWAP* prostor i ako da, koliko prostora odvojiti za njega. Odlučite li se ipak za *SWAP* fajl, evo kako bih ja to uradio u *Debianu*:

1.  Otvorimo terminal sa <mark style="background-color: lightblue"><strong><em>WIN+T</em></strong></mark> :

```bash
sudo fallocate -l 1G /swapfile   # da swap fajl bude 1 GB
```

2.  Ako komanda fallocate ne radi onda idemo ovako:

```bash
sudo dd if=/dev/zero of=/swapfile bs=1024 count=1048576
```

3.  Definišemo ovlašćenja:

```bash
sudo chmod 600 /swapfile
```

4.  Koristimo *mkswap utility* da *SWAP* fajl stavimo u funkciju:

```bash
sudo mkswap /swapfile
```

5.  Aktiviramo ga u novoj ulozi:

```bash
sudo swapon /swapfile
```

6.  da bi *SWAP* fajl ostao trajno (i posle restarta) otvorimo /etc/fstab u na primer nano editoru i dodamo sledeću liniju:

```bash
sudo nano /etc/fstab  
```

dodajemo liniju kao na slici: <mark style="background-color: lightblue"><strong><em>/swapfile swap swap defaults 0 0</em></strong></mark> ![swapfile](/img/podes_posle_instal_6/swapfile.png "swapfile") 7. Na kraju provera da li je swap fajl aktivan::

```bash
sudo swapon --show
```

8.  Provera *swappiness* vrednosti odnosno koliko često sistem koristi *SWAP* prostor:

```bash
cat /proc/sys/vm/swappiness
```

> *Default* je 60.  
> Vrednost je izmedju 0 - 100.  
> Što je bliže nuli znači da sistem izbegava korišćenje *SWAP* prostora.  
> Možemo zadati sistemu *swappiness* vrednost npr. 10:

```bash
sudo sysctl vm.swappiness=10
```

Da bi ovaj parametar ostao trajno (i posle restarta):

```bash
sudo nano /etc/sysctl.conf​
vm.swappiness=10         # dodajemo ovu liniju fajlu /etc/sysctl.conf
```

9.  Brisanje *SWAP* fajla:

```bash
sudo swapoff -v /swapfile    # prvo deaktiviranje
sudo nano /etc/fstab
# brišemo liniju "/swapfile swap swap defaults 0 0 "  
```

<mark style="background-color: lightblue"><strong><em>CTRL+O</em></strong></mark> --\> <mark style="background-color: lightblue"><strong><em>ENTER</em></strong></mark> --\> <mark style="background-color: lightblue"><strong><em>CTRL+X</em></strong></mark> upamti promene i zatvara ***nano***

```
sudo rm /swapfile  
```
