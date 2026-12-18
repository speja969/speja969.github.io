---
title: "Hugo sajt - 2.deo"
date: "2021-01-22"
author: "Peja Badžić"
tags: ["hugo"]
categories: ["instalacija"]
summary: "Hugo sajt - izrada i besplatno hostovanje : 1.deo - instaliranje Huga 2.deo - Izrada sajta i postavljanje online 3.deo - Markdown i Typora 4.deo - Kreiranje vlastitog sadržaja"
description: "Hugo sajt - izrada i besplatno hostovanje : 1.deo - instaliranje Huga 2.deo - Izrada sajta i postavljanje online 3.deo - Markdown i Typora 4.deo - Kreiranje vlastitog sadržaja"
thumbnail: "/img/hugo_sajt/hugo_128x128.gif"
---

------------------------------------------------------------------------

![:left](/img/hugo_sajt/hugo_128x128.gif "Hugo animacija")  
<mark style="background-color: #50C7FF"><strong><em>Hugo sajt - izrada i besplatno hostovanje</em>:</strong></mark>
[*1.deo - instaliranje Huga*](/post/hugo_sajt_1)  
<mark style="background-color: #78EFFF"><em>2.deo - Izrada sajta i postavljanje online</em></mark>
[*3.deo - Markdown i Typora*](/post/hugo_sajt_3)  
[*4.deo - Kreiranje vlastitog sadržaja*](/post/hugo_sajt_4/)

------------------------------------------------------------------------

## <mark style="background-color: #98AFC7"><strong>Izrada sajta i postavljanje <em>online</em></strong>:</mark> {#mark-stylebackground-color-98afc7izrada-sajta-i-postavljanje-_online_mark}

------------------------------------------------------------------------

U prvom delu instalitali smo ***Hugo*** i ***GIT***. Sada treba izraditi sajt na računaru pre nego što ga okačimo na internet:

1.  Prvo otvorimo terminal <mark style="background-color: lightblue"><strong><em>WIN+T</em></strong></mark> i premestimo aktivni direktorijum na lokaciju gde će se nalaziti sajt ili napravimo novi (u primeru to je *~projects* ) i startujemo sledeću komandu:

```bash
mkdir /home/peja/projects  # ako već ne postoji
cd /home/peja/projects  # moj username je peja, vi stavite svoj
hugo new site mojnovisajt  # u primeru ime sajta je mojnovisajt
```

![Novi sajt](/img/hugo_sajt_2/mojnovisajt.png "Novi sajt")

2.  Ako otvorimo fajl menadžer sa <mark style="background-color: lightblue"><strong><em>WIN+F</em></strong></mark> videćemo da je ***Hugo*** pripremio folder *mojnovisajt* sa svim potrebnim pripadajućim podfolderima i fajlovima:  
    ![Struktura foldera](/img/hugo_sajt_2/struktura.png "Struktura foldera")

    - Glavni konfiguracioni fajl je <mark style="background-color: silver"><strong><em>config.toml</em></strong></mark> i zahteva izmene o čemu će biti reči kasnije
    - Folder <mark style="background-color: olive"><strong><em>content</em></strong></mark> u kome se smešta sav sadržaj sajta, svi postovi bloga, može da sadrži podfoldere mada su tu obično .md (*Markdown* formatirani) fajlovi.
    - Folder <mark style="background-color: silver"><strong><em>static</em></strong></mark> u kome se smeštaju statički fajlovi npr. slike pozadina, logoi kao i .css i .js (za finija podešavanja rasporeda elemenata sajta).  
      Sadržaj ovog foldera se direktno kopira u <mark style="background-color: silver"><strong><em>theme</em></strong></mark>.  
      Folder <mark style="background-color: silver"><strong><em>static</em></strong></mark> ima viši prioritet od foldera <mark style="background-color: silver"><strong><em>static</em></strong></mark> koji je podfolder <mark style="background-color: silver"><strong><em>theme</em></strong></mark>
    - Folder <mark style="background-color: lightblue"><strong><em>themes</em></strong></mark> trenutno je prazan, u njemu će biti sadržaj teme koju sami biramo.
    - Folder <mark style="background-color: olive"><strong><em>archetypes</em></strong></mark> u kome se smeštaju .md templejt (*Markdown* formatirani) fajlovi .  
      Folder <mark style="background-color: silver"><strong><em>archetypes</em></strong></mark> ima viši prioritet od foldera <mark style="background-color: silver"><strong><em>archetypes</em></strong></mark> koji je podfolder <mark style="background-color: lightblue"><strong><em>theme</em></strong></mark>
    - Folder <mark style="background-color: silver"><strong><em>data</em></strong></mark> u kome se smeštaju fajlovi za potrebe *templejtova*.
    - Folder <mark style="background-color: olive"><strong><em>layouts</em></strong></mark> u kome se smeštaju <mark style="background-color: olive"><strong><em>.html</em></strong></mark> templejti, ima viši prioritet od foldera <mark style="background-color: olive"><strong><em>/layouts</em></strong></mark> koji je podfolder <mark style="background-color: lightblue"><strong><em>theme</em></strong></mark>
    - Takođe, tu je i folder <mark style="background-color: lightblue"><strong><em>public</em></strong></mark> koji se formira kad kreirane strane sklapamo u sajt: posle izvršenja u terminalu komande *hugo*, ovde se pojavljuje sadržaj sajta konvertovan u *HTML*.

    #### <mark style="background-color: #98AFC7"><strong><em>IZBOR TEME (Theme):</em></strong></mark> {#mark-stylebackground-color-98afc7_izbor-teme-theme_mark}

    Na zvaničnoma HUGO sajtu imamo veliki izbor [tema](https://themes.gohugo.io/) koje možemo da koristimo. Ja sam izabrao [Clarity](https://themes.gohugo.io/hugo-clarity/) i u primeru će se podešavanja odnositi na nju. Svaka tema ima neke specifičnosti, pa je potrebno detaljno proučiti [uputstvo](https://themes.gohugo.io/hugo-clarity/#table-of-contents).

3.  Otvorimo terminal <mark style="background-color: olive"><strong><em>WIN+T</em></strong></mark>:

```bash
cd /home/peja/projects/mojnovisajt
git init
git submodule add https://github.com/chipzoller/hugo-clarity themes/hugo-clarity  
cp -a themes/hugo-clarity/exampleSite/* .
```

4.  U tekst editoru *Geany* <mark style="background-color: olive"><strong><em>WIN+E</em></strong></mark> otvorimo konfiguracioni fajl *config.toml*:  
    File --\> Open... --\> Home --\> projects --\> mojnovisajt --\> config.toml --\>Open  
    ![config.toml](/img/hugo_sajt_2/config.toml.png "config.toml")

```toml
# set `baseurl` to your root domain
# if you set it to "/" share icons won't work properly on production
baseurl = "https://example.com/"  # Include trailing slash
title = "Clarity"
author = "Jane Doe"
copyright = "Copyright © 2008–2018, Steve Francia and the Hugo Authors; all rights reserved."
# canonifyurls = true
paginate = 10
theme = "hugo-clarity"

disqusShortname = ""

DefaultContentLanguage = "en"
# [languages]
# config/_default/languages.toml

# [menus]
# config/_default/menus/menu.xx.toml

[taxonomies]
category = "categories"
tag = "tags"
series = "series"

[markup]
  [markup.goldmark]
    [markup.goldmark.renderer]
      hardWraps = false
      unsafe = true # change to false to disable inclusion of rawHTML and math functions
      xhtml = false
    [markup.goldmark.extensions]
      typographer = false
  [markup.highlight]
    codeFences = true
    guessSyntax = true
    hl_Lines = "--"
    lineNoStart = 1
    lineNos = true # always set to true # else line numbers won't show at all! even when you toggle them on in the UI
    lineNumbersInTable = false # toggling this on (i.e to true) or deleting this line will break the code blocks functionality. Will
    noClasses = false
    # style = "monokai"
    tabWidth = 2

[params]
author = "Jane Doe"
twitter = "@janedoe"
largeTwitterCard = false # set to true if you want to show a large twitter card image. The default is a small twitter card image
introDescription = "Technologist, perpetual student, teacher, continual incremental improvement."
# description = "" # set your site's description here. will be use for home page content meta tags (seo). Alternatively set this description in your homepage content file i.e content/_index.md. Whatever is set in the latter will take precedence

# Google analytics Id
ga_analytics = "XXXXXXXXXX"

# Baidu analytics Id
# baidu_analytics = "XXXXXXXX"

# limit the number of taxonomies links shown on the sidebar of each page by default.
numberOfTagsShown = 14 # Applies for all other default & custom taxonomies. e.g categories, brands see https://gohugo.io/content-management/taxonomies#what-is-a-taxonomy

# will be used on share >> twitter, facebook, linkedin
fallBackOgImage = "images/thumbnail.png"

# sets the maximum number of lines per codeblock. The codeblock will however be scrollable and expandable.
codeMaxLines = 7

# disable showing line numbers by default. Switch to `true` if you'd rather have them on.
codeLineNumbers = false

# enable math notation. Switch to `true` to enable mathjax in your site.
enableMathNotation = false

# directory(s) where your articles are located
mainSections = ["post"] # see config details here https://gohugo.io/functions/where/#mainsections

# center logo on navbar
centerLogo = false # Set to "true" for centering or "false" for left aligned.

logo = "logos/logo.png"

# Label Non inline images on an article body
figurePositionShow = false # toggle on or off globally
# you can toggle this behaviour on or off on per page using the same variable inside your articles frontmatter
figurePositionLabel = "Figure" # the text before image number e.g Figure 1.0

# Set the collapsed mobile navigation to either appear from the left or the right
mobileNavigation = "left" # if you prefer right change to 'right'

# some site owners want to decide how they would like their sites to be introduced users. These settings give you as a site owner to decide how the user will view your site for the first time.

# please note that you cannot enforce both modes at the same time. i.e by enforcing one mode, you priotise it over the other (by setting it to true). enforceDarkMode will be commented out

# please also not that mode toggle UI will remain in place. That way, if a user prefers darkmode, they can have their way.

enforceLightMode = false
# enforceDarkMode = false

# customize footer icon. see issue https://github.com/chipzoller/hugo-clarity/issues/77
# footerLogo = "icons/copy.svg"

# Text for the languages menu.
languageMenuName = "🌐"

# Title separator, default to |.
# titleSeparator = "|"

# Enable or disable comment globally. Default to true.
# comment = false

# Maximum number of recent posts.
# numberOfRecentPosts = 8

# Maximum number of featured posts.
# numberOfFeaturedPosts = 8

# Date format. Checkout https://gohugo.io/functions/format/#hugo-date-and-time-templating-reference for details.
# dateFormat = "2006-01-02" # Default to "Jan 2, 2006".
# customFonts = false # toggle to true if you want to use custom fonts only.

# The year when ths website was created, this value is used in the copyright
# notice of the footer.
# since = 2016
```

###### U *config.toml* fajlu treba podesiti dosta stvari: {#u-_configtoml_-fajlu-treba-podesiti-dosta-stvari}

- ***baseurl*** - adresa na kojoj će Firefox moći da ga (sajt/blog) otvori

- ***title*** - naziv, ime sajta

- ***author*** - ime vlasnika sajta

- ***copyright*** - autorska prava nad sadržajem sajta

- ***DefaultContentLanguage*** - jezik sajta, ostavio sam engleski jer u UTF8 formatu bez problema prihvata srpsku latinicu.

- ***\[taxonomies\]*** - označavanje strana radi grupisanja po srodnosti sadržaja;  
  po *defaultu* Hugo predviđa dve taxonomije: *category* i *tag* i tad se može ceo blok sa taksonomijama izostaviti iz *config.toml*. Ako uvodimo novu taksonomiju kao što je kreator ove teme uveo ***series***, potrebno je uz novu izlistati i *defaultne*

```toml
[taxonomies]  
category = "categories"
tag = "tags"
series = "series"
```

- ***DefaultContentLanguage*** - jezik sajta, ostavio sam engleski jer u UTF8 formatu bez problema prihvata srpsku latinicu.

- Tu je još stavki koje treba podesiti po vlastitom ukusu kao što je logo, njegov položaj na strani, vidljivost i broj linija koda prilikom prikazivanja programskih blokova itd.

- Testirajmo sajt lokalno...

  ```bash
  cd /home/peja/projects/mojnovisajt/  
  hugo serve -D
  ```

- Kad otvorimo *web browser* sa <mark style="background-color: olive"><strong><em>WIN+W</em></strong></mark> i odemo na http://localhost:1313/ trebalo bi da pojavi *Home* strana *mojnovisajt* sajta:

  ![Lokalna proba](/img/hugo_sajt_2/lokalna_proba.png "Lokalna proba")

> To je struktura sajta po *defaultu* kako ju je kreator teme *Clarity* predvideo. Ubačeno je nekoliko strana da prikaže dizajn i raspored elemenata. Jedan deo izmena može se odraditi u gore pomenutom [config.toml](#u-_configtoml_-fajlu-treba-podesiti-dosta-stvari) fajlu.

- Vrlo je važno da ***baseurl*** bude data prema podešavanjima na GitHubu koja slede.

#### <mark style="background-color: #98AFC7"><strong>Otvorimo nalog na GitHubu</strong>:</mark> {#mark-stylebackground-color-98afc7otvorimo-nalog-na-githubumark}

U ovoj fazi već imamo ideju da li želimo da *hostovanje* budućeg sajta plaćamo ili da iskoristimo neku besplatnu varijantu. Ovde obrađujemo ovo drugo.  
Najjednostavniji način je otvaranje besplatnog naloga na [*GitHubu*](https://github.com/join?ref_cta=Sign+up&ref_loc=header+logged+out&ref_page=%2F&source=header-home) uz korišćenje mogućnosti da Hugo sajt besplatno hostujemo koristeći servis [*GitHub Pages*](https://pages.github.com/).  
![GitHub account](/img/hugo_sajt_2/GitHub_account.png "nalog na GitHubu")  
Poželjno je da izabrani *username* što više asocira na sajt ili tematiku sajta, ukoliko je primarni razlog otvaranja naloga - hostovanje sajta.

### <mark style="background-color: #98AFC7"><strong>Okačimo svoj GitHub repozitorijum</strong></mark> {#mark-stylebackground-color-98afc7okačimo-svoj-github-repozitorijummark}

Da bi postavili svoj sajt sa adresom *username.github.io* , prvo treba postaviti repozitorijum u formatu *username.github.io*  
![GitHub repo](/img/hugo_sajt_2/github_repo.png "GitHub repo")

- Besplatni nalog ne dozvoljava privatni repozitorijum, te je *Public* jedina mogućnost.
- **Ne čekiramo** *Initialize this repository*
- Kliknemo na *Create repository*
- Startujemo terminal <mark style="background-color: lightblue"><strong><em>WIN+T</em></strong></mark>:

```bash
cd /home/peja/projects/mojnovisajt/public
git init
git add .
git remote add origin https://github.com/username/username.github.io.git
git commit -m 'first commit'
git push origin master
```

Proverimo naš novi sajt:  
![provera sajta](/img/hugo_sajt_2/provera.png "Provera sajta") ![provera sajta](/img/hugo_sajt_2/provera_2.png "Provera sajta")  
Kliknemo na *Settings*:  
![Sajt repo](/img/hugo_sajt_2/sajt_repo.png "Sajt repo")  
Odskrolujemo do pred kraj i tu naš link: ![Link](/img/hugo_sajt_2/link.png "Link")

> - Ako je sve prošlo kako treba, sajt je sređen lokalno i postavljen na *GitHub Pages*.
> - Strane su definisane od kreatora teme *Clarity*, i to kao prikaz mogućnosti.
> - [U trećem delu](/post/hugo_sajt_3/) prikazane su osnove *Markdown* sintakse uz neke napomene ispod tabele.
> - U četvrtom delu - krtina: kreiranje vlastitog sadržaja i postavljanje na *WEB*.
