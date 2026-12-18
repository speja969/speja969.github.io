---
title: "Hugo sajt"
date: "2021-01-21"
author: "Peja Badžić"
tags: ["hugo"]
categories: ["instalacija"]
summary: "Hugo sajt - izrada i besplatno hostovanje : 1.deo - instaliranje Huga 2.deo - Izrada sajta i postavljanje na WEB 3.deo - Markdown i Typora 4.deo - Kreiranje vlastitog sadržaja"
description: "Hugo sajt - izrada i besplatno hostovanje : 1.deo - instaliranje Huga 2.deo - Izrada sajta i postavljanje na WEB 3.deo - Markdown i Typora 4.deo - Kreiranje vlastitog sadržaja"
featured: true
thumbnail: "/img/hugo_sajt/hugo_128x128.gif"
---

------------------------------------------------------------------------

![:left](/img/hugo_sajt/hugo_128x128.gif "Hugo animacija")  
<mark style="background-color: #50C7FF"><strong><em>Hugo sajt - izrada i besplatno hostovanje</em>:</strong></mark>
<mark style="background-color: #78EFFF"><em>1.deo - instaliranje Huga</em></mark>
[*2.deo - Izrada sajta i postavljanje na WEB*](/post/hugo_sajt_2)  
[*3.deo - Markdown i Typora*](/post/hugo_sajt_3)  
[*4.deo - Kreiranje vlastitog sadržaja*](/post/hugo_sajt_4/)

------------------------------------------------------------------------

## <mark style="background-color: #98AFC7"><strong>Hugo i GIT - instalacija</strong>:</mark> {#mark-stylebackground-color-98afc7hugo-i-git---instalacijamark}

------------------------------------------------------------------------

Već dugo želim da napravim svoj sajt. Ređale su se ideje šta bi mogao da bude sadržaj; da li nešto stručno iz mašinstva ili pak neki hobi sadržaj kao kompjuteri, Linux...  
Samo da provalim kako. Bez znanja programskih jezika ne bih mogao da završim sav posao sam. Plaćanje ne dolazi u obzir...  
A onda sam našao [ovo](https://addy-dclxvi.github.io/post/hugo/).  
[*Addy*](https://addy-dclxvi.github.io/post/hugo/) me je zainteresovao te sam krenuo da kopam dublje i ustanovio sledeće:

> 1.  Ima nekoliko programa za izradu statičkih sajtova za koje nije nije potrebno dobro poznavanje programskih jezika: ***Jekill***, ***Gatsby***, ***Hugo***, ***Eleventy***...
> 2.  Svi oni ili većina koriste *Markdown* i *HTML* između ostalih. HTML ne znam i ne želim da učim pod stare dane, ali *Markdown* je druga priča. To je jednostavni jezik za označavanje teksta ([*ML-Markup language*](https://www.markdownguide.org/)), za razliku od osnovnih jezika u kojima se radi web dizajn (HTML, XML i XHTML).
> 3.  Markdown ima petnaestak jednostavnih sintaktičkih pravila kojima možemo da formatiramo tekst, postavimo slike, linkove i td.
> 4.  [Addy](https://addy-dclxvi.github.io/post/hugo/) je zaključio da je najpogodniji program za izradu statičkih sajtova - ***Hugo***, jer ima sijaset predefinisanih tema (templejta), izvanredan je za Debian jer instalacija *.deb* fajla ne traži druge pakete (instaliramo trenutno najnoviju stabilnu verziju [programa](https://github.com/gohugoio/hugo/releases).
> 5.  Kad stranicu formatiramo po svom ukusu (koristeći *Markdown* sintaksu), *Hugo* jednom komandom konvertuje stranu u *HTML* koji se prikazuje u Firefoxu, Chrome-u, Chromium-u, Brave-u...
> 6.  Neke komplikovanije operacije koje nisu predviđene u *Markdownu*, moguće je izvesti ubacivanjem *HTML* blokova za šta postoji široka podrška na internetu. Krenimo redom:

1.  Prvi korak je daunlodovanje najnovije verzije *Hugo*-a sa [adrese](https://github.com/gohugoio/hugo/releases) i to klikom na link <mark style="background-color: lightblue"><strong><em>hugo_extended_x.xx.x_Linux-64bit.deb</em></strong></mark> --\> *Save file* --\> *OK* --\> *Hugo* se daunloduje u *~/Download* folderu.  
    ![Hugo instalacija](/img/hugo_sajt/hugo_extended.png "Hugo_instalacija")

2.  Otvorimo *GDebi Package Installer*  
    ![](/img/hugo_sajt/GDebi.png "_GDebi_")

    File --\> Open  
    ![](/img/hugo_sajt/GDebi_2.png "_GDebi_")

3.  Selektujemo *hugo_extended_x.xx.x_Linux-64bit.deb* --\> Open  
    ![Hugo open](/img/hugo_sajt/hugo_open.png "Hugo open")  
    Ako dobijete info da je starija verzija dostupna u softverskim kanalima (Debianovim repozitorijumima) - ne obazirite se...

4.  Ako je ispoštovana procedura prikazana u postovima koji pokrivaju [instalaciju](/post/min_buster_vbox/), trebalo bi da je *git* već instaliran.  
    Proverimo ga ovako:

```bash
git version
```

Ako je instaliran dobićemo koja je verzija. Ukoliko nije instaliramo ga:

```bash
sudo apt install git  
```

5.  Instalirali smo ***Hugo*** i ***GIT***.  
    U nastavku bavićemo se izradom sajta na lokalu i postavljanjem na *WEB*.
