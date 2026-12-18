---
title: "Hugo sajt - 4.deo"
date: "2021-01-25"
author: "Peja Badžić"
tags: ["hugo"]
categories: ["instalacija"]
summary: "Hugo sajt - izrada i besplatno hostovanje: 1.deo - instaliranje Huga 2.deo - Izrada sajta i postavljanje na WEB 3.deo - Markdown i Typora 4.deo - Kreiranje vlastitog sadržaja"
description: "Hugo sajt - izrada i besplatno hostovanje: 1.deo - instaliranje Huga 2.deo - Izrada sajta i postavljanje na WEB 3.deo - Markdown i Typora 4.deo - Kreiranje vlastitog sadržaja"
thumbnail: "/img/hugo_sajt/hugo_128x128.gif"
---

------------------------------------------------------------------------

![:left](/img/hugo_sajt/hugo_128x128.gif "Hugo animacija")  
<mark style="background-color: #50C7FF"><strong><em>Hugo sajt - izrada i besplatno hostovanje:</em></strong></mark>
[*1.deo - instaliranje Huga*](/post/hugo_sajt_1)  
[*2.deo - Izrada sajta i postavljanje na WEB*](/post/hugo_sajt_2)  
[*3.deo - Markdown i Typora*](/post/hugo_sajt_3)  
<mark style="background-color: #78EFFF"><em>4.deo - Kreiranje vlastitog sadržaja</em></mark>

------------------------------------------------------------------------

### <mark style="background-color: #98AFC7"><strong>Kreiranje vlastitog sadržaja</strong></mark> {#mark-stylebackground-color-98afc7kreiranje-vlastitog-sadržajamark}

------------------------------------------------------------------------

1.  U terminalu navedemo aktivni direktorijum na *mojnovisajt*:

    ```bash
    cd /home/peja/projects/mojnovisajt
    ```

2.  Startujemo Huga

    ```bash
    hugo serve -D
    ```

3.  U browseru otvorimo stranu http://localhost:1313/ čime otvaramo *Home* stranu sa linkovima na sve postove.  
    Sada u browseru možemo u realnom vremenu pratiti sve što radimo u Typori

4.  Otvorimo terminal:

    ```
    hugo new post/mojnovipost
    ```

5.  U stablu sa postovima Typore pojavljuje se *mojnovipost*, na koji kad kliknemo vidimo 3 linije sa najosnovnijim podacima.  
    Na početku strane formiramo blok sa podacima (varijablama) koji mogu biti formatirani u *yaml*, *toml* ili *json*. Ovo se zove [Front Matter](https://gohugo.io/content-management/front-matter/) i ja ga stavljam u *.toml* kao što je i ranije pominjani konfiguracioni fajl *config.toml*

6.  Evo kako bi mogao da izgleda *Front Matter*:

    ```toml
    +++
    author = "Peja Badžić"
    title = "Hugo sajt - mojnovisajt"
    date = "2021-01-24"
    description = "Sample article showcasing basic Markdown syntax and formatting for HTML elements."
    featured = false
    tags = [
        "markdown",
     ]
    categories = [
        "Instalacija",
        "syntax",
    ]
    series = ["Themes Guide"]
    aliases = ["migrate-from-jekyl"]
    thumbnail = "images/building.png"
       
    +++
    ```

    Kao što vidimo ceo blok je "ograđen" sa dva reda od po tri plusa

7.  Nakon definisanja *F.M.*-a, sa <mark style="background-color: lightblue"><strong><em>CTRL+S</em></strong></mark> upamtimo stranu (post) obavezno sa ekstenzijom *md* .

8.  Dalje unosimo tekst po želji, poštujući pravila *markdown* formatiranja pri čemu veliku pomoć pruža *Typora* formatirajući na poziv iz kontekstnog menija:  
    ![Kontekstni meni](/img/hugo_sajt_4/kontekst.png "Kontekstni meni")

9.  Nekad je lakše duplirati postojeću stranu (kontekstni meni --\> *Duplicate*), pa izvršiti izmene.

10. Ako vam ne odgovara, kao što meni ne odgovara, da ***Home Menu*** prikazuje listu svih postova (što bi trebalo da prikazuje ***Arhiva***), predlažem nekoliko podešavanja:

    - Otvorite *~/projects/mojnovisajt/config/\_default/menus/menu.en.toml* u editoru (Geany)  
      ![](/img/ffmpeg_4/meni.png)

      Promenite po želji nazive glavnih padajućih menija,dodajte ili promenite linkove, ali da bi meni <mark style="background-color: #50C7FF"><strong><em>Archives</em></strong></mark> prikazivao listu postova, mora da se izmeni url u <mark style="background-color: #50C7FF"><strong><em>url = "post/"</em></strong></mark>

    - Ostale linkove ka društvenim mrežama podesiti po želji.

    - Da bi ***Home*** strana prikazivala *single page* (statički sadržaj) potrebno je nekoliko koraka:

      ```bash
      hugo new _index.md  # dobićemo odgovor da već postoji
      cd themes/hugo-clarity/layouts
      rm index.html
      cp _default/single.html index.html
      # mojnovisajt/content/_index.md postaje staticka strana za sajt
      ```

### <mark style="background-color: #98AFC7"><strong>Ažuriranje promena na serveru</strong></mark> {#mark-stylebackground-color-98afc7ažuriranje-promena-na-serverumark}

Skockali smo stranu ili više njih lokalno i želimo da to bude dostupno *online* na našem sajtu *mojnovisajt*:

```bash
cd /home/peja/projects/mojnovisajt
git status  # provera
git add .
git commit -am "promena"
git status # da se uverimo da nije ostalo nista za "commit"
hugo
cd public
git status
git add .
git commit -am "promena"
git status  # da se uverimo da nije ostalo nista za commit
git push -u origin master
```

Nakon ovoga, može da potraje i 10-15 minuta dok se na GitHub serveru ne ažuriraju promene.
