---
title: "Hugo sajt - 3.deo"
date: "2021-01-24"
author: "Peja Badžić"
tags: ["hugo"]
categories: ["instalacija"]
summary: "Hugo sajt - izrada i besplatno hostovanje : 1.deo - instaliranje Huga 2.deo - Izrada sajta i postavljanje na WEB 3.deo - Markdown i Typora 4.deo - Kreiranje vlastitog sadržaja"
description: "Hugo sajt - izrada i besplatno hostovanje : 1.deo - instaliranje Huga 2.deo - Izrada sajta i postavljanje na WEB 3.deo - Markdown i Typora 4.deo - Kreiranje vlastitog sadržaja"
thumbnail: "/img/hugo_sajt/hugo_128x128.gif"
---

------------------------------------------------------------------------

![:left](/img/hugo_sajt/hugo_128x128.gif "Hugo animacija")  
<mark style="background-color: #50C7FF"><strong><em>Hugo sajt - izrada i besplatno hostovanje</em>:</strong></mark>
[*1.deo - instaliranje Huga*](/post/hugo_sajt_1)  
[*2.deo - Izrada sajta i postavljanje na WEB*](/post/hugo_sajt_2)  
<mark style="background-color: #78EFFF"><em>3.deo - Markdown i Typora</em></mark>
[*4.deo - Kreiranje vlastitog sadržaja*](/post/hugo_sajt_4/)

------------------------------------------------------------------------

### <mark style="background-color: #98AFC7"><strong><em>Markdown</em> i <em>Typora</em></strong></mark> {#mark-stylebackground-color-98afc7_markdown_-i-_typora_mark}

------------------------------------------------------------------------

Informacije o *Markdownu* možete dobiti na internetu na primer [ovde](https://www.markdownguide.org/).  
To je jezik koji možemo koristiti za formatiranje tekstualnih dokumenata pri izradi Hugo sajta.  
Nekom se neće svideti zato što nije [WYSIWYG](https://sr.wikipedia.org/sr/WYSIWYG), mada sama upotreba nije komplikovana.  
Koja je procedura?

1.  Možemo koristiti neki od online Markdown generatora kao [na primer](https://dillinger.io/) gde odmah vidimo kako će *Markdown* fajl biti prikazan u *WEB browseru*:  
    ![Dilinger](/img/hugo_sajt_3/dilinger.png "Dilinger")
2.  Drugi pristup je upotreba nekog *Markdown* editora, mada tekst editori kao što su [Atom](https://atom.io/), [Sublime Text](https://www.sublimetext.com/), [Geany](https://www.geany.org/)…, uz *markdown pluginove* odlično završavaju posao.
3.  Moj izbor je pao na čisti *Markdown* editor pod nazivom [Typora](https://typora.io/), i u nastavku ću pokazati kako se instalira i koristi.

```bash
   wget -qO - https://typora.io/linux/public-key.asc | sudo apt-key add -
   sudo add-apt-repository 'deb https://typora.io/linux ./'  # add Typora's repository
   sudo apt-get update
   sudo apt-get install typora  # install typora
```

4.  Typoru možemo startovati iz *Launchera* sa <mark style="background-color: lightblue"><strong><em>WIN+M</em></strong></mark>, ili iz glavnog padajućeg menija: *Applications* --\> *Office* --\> *Typora*

5.  Otvorimo folder sa postovima *mojnovisajt* sajta:  
    *File --\> Open --\> Home --\> projects --\> mojnovisajt --\> content --\> post*

6.  Sa leve strane su svi postovi ostavljeni kao primer, te selektovanjem jednog od njih dobijamo *preview* sa desne strane.

7.  Klikom na simbol <mark style="background-color: lightblue"><strong><em>&lt;/&gt;</em></strong></mark> označen na slici, pojavljuje se čitav tekst formatiran u *Markdownu*.  
    ![Toggle](/img/hugo_sajt_3/typora_1.png "Toggle")

### <mark style="background-color: #98AFC7"><strong><em>Markdown formatiranje</em></strong></mark> {#mark-stylebackground-color-98afc7_markdown-formatiranje_mark}

<style type="text/css">
.tg  {border-collapse:collapse;border-spacing:0;}
.tg td{border-color:black;border-style:solid;border-width:1px;font-family:Arial, sans-serif;font-size:14px;
  overflow:hidden;padding:10px 5px;word-break:normal;}
.tg th{border-color:black;border-style:solid;border-width:1px;font-family:Arial, sans-serif;font-size:14px;
  font-weight:normal;overflow:hidden;padding:10px 5px;word-break:normal;}
.tg .tg-gmla{border-color:inherit;font-size:16px;text-align:center;vertical-align:top}
.tg .tg-0pky{border-color:inherit;text-align:left;vertical-align:top}
</style>
<table class="tg">
<thead>
<tr>
<th class="tg-gmla"> <span style="font-weight:bold">Basic Syntax</span><br/> <br/><br/> </th>
<th class="tg-gmla"><span style="font-weight:bold">Extended Syntax</span><br/> </th>
</tr>
</thead>
<tbody>
<tr>
<td class="tg-0pky">### Heading<br/> <br/># H1<br/>## H2<br/>### H3<br/>#### H4<br/>##### H5<br/>###### H6</td>
<td class="tg-0pky">### Table<br/> <br/>| Syntax | Description |<br/>| ----------- | ----------- |<br/>| Header | Title |<br/>| Paragraph | Text |<br/> </td>
</tr>
<tr>
<td class="tg-0pky">### Bold<br/> <br/><span style="font-weight:bold">**bold text**</span><br/> </td>
<td class="tg-0pky">### Fenced Code Block<br/> <br/>```<br/>{<br/>  "firstName": "John",<br/>  "lastName": "Smith",<br/>  "age": 25<br/>}<br/>```<br/> </td>
</tr>
<tr>
<td class="tg-0pky">### Italic<br/> <br/><span style="font-style:italic">*italicized text*</span><br/> ili<br/><span style="font-style:italic">_italicized text_</span><br/><br/></td>
<td class="tg-0pky">### Footnote<br/> <br/>Here's a sentence with a footnote. [^1]<br/> <br/>[^1]: This is the footnote.<br/> </td>
</tr>
<tr>
<td class="tg-0pky">### Blockquote<br/> <br/>&gt; blockquote<br/> </td>
<td class="tg-0pky">### Heading ID<br/> </td>
</tr>
<tr>
<td class="tg-0pky">### Ordered List<br/> <br/>1. First item<br/>2. Second item<br/>3. Third item<br/> </td>
<td class="tg-0pky">### My Great Heading {#custom-id}<br/> </td>
</tr>
<tr>
<td class="tg-0pky">### Unordered List<br/> <br/>- First item<br/>- Second item<br/>- Third item<br/> </td>
<td class="tg-0pky">### Definition List<br/> <br/>term<br/>: definition<br/> </td>
</tr>
<tr>
<td class="tg-0pky">### Code<br/> <br/><span style="color:black;background-color:#ddd">`code`</span><br/> </td>
<td class="tg-0pky">### Strikethrough<br/> <br/>~~The world is flat.~~<br/> </td>
</tr>
<tr>
<td class="tg-0pky">### Link<br/> <br/><a href="https://www.example.com"><span style="color:black;background-color:#ddd">[title](https://www.example.com)</span></a><br/> </td>
<td class="tg-0pky">### Task List<br/> <br/>- [x] Write the press release<br/>- [ ] Update the website<br/>- [ ] Contact the media<br/></td>
</tr>
<tr>
<td class="tg-0pky">### Image<br/> <br/>![alt text](image.jpg)<br/></td>
<td class="tg-0pky"></td>
</tr>
</tbody>
</table>

U tabeli su data osnovna sintaksa \_Markdown\_ formariranja. Uz ovo treba dodati i sledeće:

- Prekidanje linije i započinjanje nove (*line break*), postižemo sa  
  <mark style="background-color: lightblue"><strong><em>2 x SPACE + SHIFT + ENTER</em></strong></mark>

```markdown
Ovde se završava linija.  
Ovde započinje nova.
```

- Označavavanje teksta odabranom bojom nije predviđeno *Markdown* sintaksom. Zato koristimo *HTML* blokove koji se usađuju po potrebi:

> ```html
> Ovaj deo teksta je označen <mark>žutom</mark> bojom.
> ```
>
> U *Markdownu* fajlu (.md):  
> Ovaj deo teksta je označen <mark>žutom</mark> bojom.
>
> Ako želimo da boju izaberemo sami:
>
> ```html
> Ovaj deo teksta je označen <mark style="background-color: lightblue">svetlo plavom</mark> bojom.
> ```
>
> U *Markdownu* fajlu (.md):  
> Ovaj deo teksta je označen <mark style="background-color: lightblue">svetlo plavom</mark> bojom.

U svakom slučaju umesto naziva boje (blue, lightblue, olive, silver...) može se koristiti heksadecimalni kod boje. Više o tome [ovde](https://www.computerhope.com/htmcolor.htm).

- Podvlačenje teksta takođe nije predviđeno *Markdown* sintaksom. Zato koristimo *HTML* blokove koji se usađuju po potrebi:

  > ```html
  > Sada sledi <ins>podvučeni</ins> tekst.
  > ```
  >
  > U *Markdownu* fajlu (.md):  
  > Sada sledi <ins>podvučeni</ins> tekst.

- Slike smeštamo u folder *mojnovisajt/static/img* ,nakon što napravimo folder *img* koga po *defaultu* nema.  
  U stvari , ako planiramo veći broj slika, biće preglednije da se unutar foldera *img* naprave podfolderi sa imenima strana i slike pakuju shodno tome. Putanja slike se računa iza foldera *static*:

```markdown
  ![alternativni tekst](/img/ime_foldera_po_imenu_strane/slika_1.png)
```
