---
title: "PCManFM-Qt"
date: "2026-12-22"
author: "Peja Badžić"
tags: ["openbox", "softver"]
categories: ["podešavanja"]
summary: "PCManFM-Qt - od instalacije do izgleda po meri. Posle instalacije je svetao i nema nijednu ikonicu, a u nekoliko koraka dobija tamnu temu, boje, terminal na jedan taster i otvaranje foldera kao administrator."
description: "PCManFM-Qt u OpenBox-u: instalacija, Oxygen ikonice, Arc-Dark tema, Preferences, boje i slova, otvaranje foldera kao administrator i korisne prečice."
thumbnail: "/img/pcmanfm-qt/ikonica_128.png"
---

------------------------------------------------------------------------

## ***PCManFM-Qt*** {#pcmanfm-qt}

------------------------------------------------------------------------

> ![:left](/img/pcmanfm-qt/ikonica_128.png)  
> *PCManFM-Qt* je fajl menadžer iz *LXQt* okruženja, ali radi i sasvim samostalno, pa odlično leži *OpenBox*-u. Lagan je, a ima tabove, podeljen prikaz, filtriranje dok kucamo i mogućnost da na desni klik dodamo svoje komande.  
> Posle instalacije je go: svetao i bez ijedne ikonice. Korak po korak ćemo ga dovesti do ovoga:

![Podešen PCManFM-Qt](/img/pcmanfm-qt/podesen.png "Podešen PCManFM-Qt")

Sve je rađeno na *Debianu 13* sa *OpenBox*-om, a verzija programa je 2.1.

- [INSTALACIJA](#instalacija)
- [IKONICE I TEMA](#ikonice-i-tema)
- [PREČICA WIN+F](#precica)
- [PREFERENCES](#preferences)
- [SLOVA I BOJE](#slova-i-boje)
- [KAO ADMINISTRATOR](#kao-administrator)
- [KORISNI TASTERI](#korisni-tasteri)

------------------------------------------------------------------------

## INSTALACIJA {#instalacija}

------------------------------------------------------------------------

Isti program, a tri vrlo različite instalacije:

| Komanda | Paketa | Na disku |
|---|---|---|
| `sudo apt install pcmanfm-qt` | 436 | 943 MB |
| `sudo apt install --no-install-recommends pcmanfm-qt` | 52 | 143 MB |
| `sudo apt install --no-install-recommends pcmanfm-qt gvfs-backends` | 152 | 240 MB |

- **Prva** povlači i sve preporučene pakete: preglednik slika, *LXQt* prozor za lozinku, još jednu temu ikonica i sve što oni traže.
- **Druga** uzima samo ono bez čega program ne može. Problem je što tada nema *Trash*-a: nema ga u bočnoj traci, a ako u polje za putanju upišemo `trash:///` dobijamo ovo:

![Bez gvfs-a](/img/pcmanfm-qt/trash_bez_gvfs.png "Bez gvfs-a nema ni Trash-a")

- **Treća** je prava mera. *gvfs* donosi *Trash*, mrežne foldere (*SMB*, *SFTP*) i telefon priključen preko USB-a (*MTP*).

Dakle, uzimamo treću:

```bash
sudo apt update
sudo apt install --no-install-recommends pcmanfm-qt gvfs-backends
```

> napomena:  
> Brojke su sa sveže instaliranog Debiana na kome su samo *xorg*, *openbox* i *lightdm*. Kod vas će biti manje ako već imate neki od tih paketa.

Startujemo ga iz terminala sa `pcmanfm-qt`:

![Nepodešen PCManFM-Qt](/img/pcmanfm-qt/nepodesen.png "Nepodešen PCManFM-Qt")

------------------------------------------------------------------------

## IKONICE I TEMA {#ikonice-i-tema}

------------------------------------------------------------------------

1.  Najpre ikonice. Moj izbor je *Oxygen*, tema iz *KDE*-a sa plavim folderima:

```bash
sudo apt install --no-install-recommends oxygen-icon-theme
```

Zatvorimo PCManFM-Qt i otvorimo ga ponovo. Ništa ne treba da se podešava, *Oxygen* koristi sam čim ga nađe:

![Oxygen ikonice](/img/pcmanfm-qt/ikonice.png "Oxygen ikonice")

2.  Sada tamna tema *Arc-Dark*, program kojim se tema bira i dodatak preko koga *Qt* programi prate *GTK* temu:

```bash
sudo apt install --no-install-recommends arc-theme lxappearance qt6-gtk-platformtheme
```

Uz ovu temu lepo ide font *Ubuntu*:

```bash
sudo apt install fonts-ubuntu
```

> napomena:  
> *fonts-ubuntu* je u *non-free* delu Debiana. Ako ga *apt* ne nađe, uključimo i taj deo:
>
> ```bash
> sudo apt modernize-sources -y
> sudo sed -i.bak '/^Components:/s/$/ non-free/' /etc/apt/sources.list.d/debian.sources
> sudo apt update
> sudo apt install fonts-ubuntu
> ```
>
> Prva komanda sređuje izvore paketa u format *deb822* (fajl *debian.sources*), koji Debian preporučuje od verzije 13. Ako su već u njemu, ne menja ništa.  
> Može i bez fonta *Ubuntu*, tada ostaje *default* font.

3.  Startujemo `lxappearance`. U tabu *Widget* izaberemo *Arc-Dark*, a klikom na *Default font* font *Ubuntu Regular*, veličina 10:

![Arc-Dark](/img/pcmanfm-qt/lxappearance_widget.png "Widget: Arc-Dark i font Ubuntu 10")

4.  U tabu *Icon Theme* izaberemo *Oxygen*, pa <mark style="background-color: lightblue"><strong><em>Apply</em></strong></mark>:

![Oxygen](/img/pcmanfm-qt/lxappearance_icon_theme.png "Icon Theme: Oxygen")

5.  *GTK* programi su sada tamni, ali PCManFM-Qt je i dalje svetao, isti kao na slici iz tačke 1. On je *Qt* program i treba mu reći da prati *GTK* temu. Zatvorimo sve njegove prozore i probajmo prvo samo jednom, iz terminala:

```bash
QT_QPA_PLATFORMTHEME=gtk3 pcmanfm-qt
```

![Sa QT_QPA_PLATFORMTHEME](/img/pcmanfm-qt/sa_promenljivom.png "Ista komanda, samo sa QT_QPA_PLATFORMTHEME=gtk3")

6.  To je to. Da bi tako ostalo i posle restarta, promenljivu upisujemo u fajl koji *OpenBox* čita pri svakoj prijavi:

```bash
mkdir -p ~/.config/openbox
echo 'export QT_QPA_PLATFORMTHEME=gtk3' >> ~/.config/openbox/environment
```

Odjavimo se i prijavimo ponovo. Od sada tamnu temu prate i ostali *Qt6* programi, na primer *qBittorrent*.

------------------------------------------------------------------------

## PREČICA WIN+F {#precica}

------------------------------------------------------------------------

Fajl menadžer se otvara stalno, pa mu treba prečica. Za to postoji mala skripta, kojoj kažemo samo slovo i ime programa:

```bash
sudo apt install --no-install-recommends wget
wget -O ~/dodaj-precicu.sh https://speja969.github.io/files/dodaj-precicu.sh
bash ~/dodaj-precicu.sh f pcmanfm-qt
```

Od sada <mark style="background-color: lightblue"><strong><em>WIN+F</em></strong></mark> otvara PCManFM-Qt.

Ako je <mark style="background-color: lightblue"><strong><em>WIN+F</em></strong></mark> već zauzet, skripta kaže koji program ga koristi i ponudi slobodna slova. Upišemo jedno od njih i prečica je tu:

![Zauzeta prečica](/img/pcmanfm-qt/zauzeta_precica.png "WIN+F je zauzet, pa biramo slobodno slovo")

> napomena:  
> *OpenBox* čuva prečice u fajlu *~/.config/openbox/rc.xml*. Skripta prethodnu verziju tog fajla ostavlja kao *rc.xml.bak*, a šta tačno radi može da se vidi [ovde](https://github.com/speja969/speja969.github.io/blob/master/static/files/dodaj-precicu.sh). Ko više voli ručno, iznad reda `</keyboard>` upiše:
>
> ```xml
> <keybind key="W-f">
>   <action name="Execute">
>     <command>pcmanfm-qt</command>
>   </action>
> </keybind>
> ```
>
> pa pokrene `openbox --reconfigure`.

------------------------------------------------------------------------

## PREFERENCES {#preferences}

------------------------------------------------------------------------

1.  Da bi na desni klik mogli da pakujemo i raspakujemo arhive, treba nam *Xarchiver*:

```bash
sudo apt install --no-install-recommends xarchiver
```

2.  Iz taba *Edit* kliknemo na *Preferences*:

![Edit, Preferences](/img/pcmanfm-qt/edit_preferences.png "Edit --> Preferences")

3.  Pod *Behavior* za *Default view mode* izaberemo *Detailed List View*:

![Behavior](/img/pcmanfm-qt/behavior.png "Behavior: Detailed List View")

4.  Pod *Advanced* menjamo tri stvari:

- *Terminal emulator*: `x-terminal-emulator`
- *Switch user command*: `lxsudo dbus-run-session -- %s`
- *Archiver integration*: `xarchiver`

![Advanced](/img/pcmanfm-qt/advanced.png "Advanced: terminal, administrator i arhive")

*x-terminal-emulator* je terminal koji je u sistemu izabran kao podrazumevani (bira se sa `sudo update-alternatives --config x-terminal-emulator`). Ako želite baš određeni, upišite njegovo ime. Druga stavka će nam zatrebati kad budemo otvarali foldere [kao administrator](#kao-administrator).

5.  Kliknemo na <mark style="background-color: lightblue"><strong><em>OK</em></strong></mark>, zatvorimo program i otvorimo ga ponovo:

![Detaljna lista](/img/pcmanfm-qt/detaljna_lista.png "Detaljna lista")

Probajte i <mark style="background-color: lightblue"><strong><em>F4</em></strong></mark>: otvara se terminal, i to baš u folderu u kome se nalazimo.

------------------------------------------------------------------------

## SLOVA I BOJE {#slova-i-boje}

------------------------------------------------------------------------

Ovo je deo u kome PCManFM-Qt dobija svoj karakter. *Qt* programi umeju da pročitaju izgled iz običnog tekstualnog fajla (*QSS*, rođak *CSS*-a). Pravićemo ga red po red, da se vidi šta koji red radi.

Pre svakog pokretanja treba zatvoriti **sve** prozore PCManFM-Qt-a, inače se otvara novi prozor sa starim izgledom.

1.  Slova sa 10 na 11:

```bash
cd ~/.config/pcmanfm-qt
echo 'QWidget { font-size: 11pt; }' > forky-box.qss
pcmanfm-qt -stylesheet forky-box.qss ~
```

![Slova 11](/img/pcmanfm-qt/slova_11.png "Slova 11")

2.  Žuti nazivi fajlova i foldera:

```bash
echo 'QAbstractItemView { color: #f4ea07; selection-color: #ffffff; }' >> forky-box.qss
pcmanfm-qt -stylesheet forky-box.qss ~
```

![Žuta slova](/img/pcmanfm-qt/zuta.png "Požuteli su i naslovi kolona")

3.  Požuteli su i naslovi kolona (*Name, Type, Size*...), a to nismo hteli. Vraćamo ih na boju teme:

```bash
echo 'QHeaderView { color: palette(window-text); }' >> forky-box.qss
pcmanfm-qt -stylesheet forky-box.qss ~
```

![Naslovi u boji teme](/img/pcmanfm-qt/zuta_naslovi.png "Naslovi kolona su opet u boji teme")

4.  Ostaje meni na desni klik. On ima istu pozadinu kao prozor, pa se slabo izdvaja:

![Meni pre](/img/pcmanfm-qt/meni_pre.png "Meni pre")

Dajemo mu zelena slova i tanak okvir iste boje:

```bash
echo 'QMenu { color: #4cd472; selection-color: #ffffff; border: 1px solid #4cd472; }' >> forky-box.qss
pcmanfm-qt -stylesheet forky-box.qss ~
```

![Meni posle](/img/pcmanfm-qt/meni_posle.png "Meni posle")

Boje su stvar ukusa. Ako vam je ova zelena preslaba probajte `#50fa7b`, a ako je prejaka `#3fbf6a` (menja se na oba mesta u poslednjem redu).

5.  Sve to radi samo dok kucamo `-stylesheet`. Zato pravimo malu skriptu istog imena:

```bash
sudo tee /usr/local/bin/pcmanfm-qt > /dev/null <<'EOF'
#!/bin/sh
qss="$HOME/.config/pcmanfm-qt/forky-box.qss"
[ -r "$qss" ] && exec /usr/bin/pcmanfm-qt -stylesheet "$qss" "$@"
exec /usr/bin/pcmanfm-qt "$@"
EOF
sudo chmod +x /usr/local/bin/pcmanfm-qt
```

*/usr/local/bin* se pretražuje pre */usr/bin*, pa se odsad i iz menija, i iz panela, i sa <mark style="background-color: lightblue"><strong><em>WIN+F</em></strong></mark> startuje naša skripta, a ona pozove pravi program sa našim bojama. Kad poželimo običan izgled, dovoljno je da fajl *forky-box.qss* preimenujemo.

------------------------------------------------------------------------

## KAO ADMINISTRATOR {#kao-administrator}

------------------------------------------------------------------------

> Fajl menadžer ne treba startovati sa `sudo pcmanfm-qt`. I sam program na to upozorava (vidi se na slici *Advanced*): običan *sudo* može da pokvari ovlašćenja fajla sa podešavanjima. Zato postoji *lxsudo*, koji se instalirao zajedno sa PCManFM-Qt-om.

Dva su načina.

**Prvi je već tu:** *Tools* --\> *Open Tab in Root Instance*. Otvara folder u kome se nalazimo, a koristi komandu koju smo upisali u *Preferences*.

![Tools](/img/pcmanfm-qt/tools_root.png "Tools --> Open Tab in Root Instance")

**Drugi je brži:** da to imamo na desni klik, za bilo koji folder. Pravimo fajl sa opisom komande:

```bash
mkdir -p ~/.local/share/file-manager/actions
cat > ~/.local/share/file-manager/actions/open-as-root.desktop <<'EOF'
[Desktop Entry]
Type=Action
Name=Open as administrator
Name[sr@latin]=Otvori kao administrator
Icon=folder-root
Profiles=folder;

[X-Action-Profile folder]
MimeTypes=inode/directory;
SelectionCount==1
Exec=lxsudo dbus-run-session -- pcmanfm-qt %f
EOF
```

Zatvorimo pa otvorimo PCManFM-Qt i kliknemo desnim na neki sistemski folder, na primer */etc/apt*:

![Desni klik](/img/pcmanfm-qt/otvori_kao_admin.png "Desni klik --> Open as administrator")

Posle lozinke:

![Lozinka](/img/pcmanfm-qt/lozinka.png "Lozinka")

otvara se prozor sa punim ovlašćenjima. Crvena traka *Root Instance* podseća nas da pazimo šta brišemo:

![Root prozor pre](/img/pcmanfm-qt/root_pre.png "Root prozor bez teme")

Opet je svetao, jer *root* nema naša podešavanja. Dovoljno je da mu damo istu temu:

```bash
sudo cp ~/.config/gtk-3.0/settings.ini /etc/gtk-3.0/settings.ini
```

![Root prozor posle](/img/pcmanfm-qt/root_posle.png "Isti prozor sa temom")

Detaljna lista se i njemu podešava u *Edit* --\> *Preferences*. Slova u njemu ostaju obična, i to je dobro: na prvi pogled se vidi koji je prozor čiji.

Na isti način možemo da dodamo i uređivanje sistemskih fajlova. Ovde ih otvara *Geany* (`sudo apt install --no-install-recommends geany`), a može bilo koji editor:

```bash
cat > ~/.local/share/file-manager/actions/edit-as-root.desktop <<'EOF'
[Desktop Entry]
Type=Action
Name=Edit as administrator
Name[sr@latin]=Uredi kao administrator
Icon=accessories-text-editor
Profiles=text;

[X-Action-Profile text]
MimeTypes=text/*;application/x-shellscript;application/xml;application/json;
SelectionCount==1
Exec=lxsudo dbus-run-session -- geany %f
EOF
```

![Uredi kao administrator](/img/pcmanfm-qt/uredi_kao_admin.png "Edit as administrator se pojavljuje samo na tekstualnim fajlovima")

Red *MimeTypes* odlučuje na čemu se komanda pojavljuje: prva samo na folderima, druga samo na tekstualnim fajlovima.

------------------------------------------------------------------------

## KORISNI TASTERI {#korisni-tasteri}

------------------------------------------------------------------------

| Taster | Šta radi |
|---|---|
| <mark style="background-color: lightblue"><strong><em>F6</em></strong></mark> | podeljen prikaz, dva foldera jedan pored drugog |
| <mark style="background-color: lightblue"><strong><em>F4</em></strong></mark> | terminal u tom folderu |
| <mark style="background-color: lightblue"><strong><em>F3</em></strong></mark> | pretraga fajlova |
| <mark style="background-color: lightblue"><strong><em>F2</em></strong></mark> / <mark style="background-color: lightblue"><strong><em>SHIFT+F2</em></strong></mark> | preimenovanje jednog / više fajlova odjednom |
| <mark style="background-color: lightblue"><strong><em>CTRL+H</em></strong></mark> | skriveni fajlovi |
| <mark style="background-color: lightblue"><strong><em>CTRL+T</em></strong></mark> | novi tab |
| <mark style="background-color: lightblue"><strong><em>CTRL+L</em></strong></mark> | upisivanje putanje |
| <mark style="background-color: lightblue"><strong><em>CTRL+SHIFT+C</em></strong></mark> | kopira punu putanju u klipbord |
| <mark style="background-color: lightblue"><strong><em>CTRL+SHIFT+N</em></strong></mark> | novi folder |

Sa <mark style="background-color: lightblue"><strong><em>F6</em></strong></mark> fajl samo prevučemo iz jednog foldera u drugi, a program pita da li ga kopira (*Copy here*) ili premešta (*Move here*). Poseban dvopanelni fajl menadžer nije ni potreban:

![Podeljen prikaz](/img/pcmanfm-qt/split_view.png "F6 - podeljen prikaz")

A u punom folderu ne treba tražiti očima. Samo počnemo da kucamo i ostaje ono što sadrži ta slova. <mark style="background-color: lightblue"><strong><em>ESC</em></strong></mark> vraća sve:

![Filter](/img/pcmanfm-qt/filter.png "Ukucano je sys")

Ako foldere otvara neki drugi program, PCManFM-Qt postaje podrazumevani ovako:

```bash
sudo apt install --no-install-recommends xdg-utils
xdg-mime default pcmanfm-qt.desktop inode/directory
```

------------------------------------------------------------------------

Ko ne bi da prolazi korake jedan po jedan, sve ovo već podešeno dobija uz [Forky-Box](https://github.com/speja969/Forky-Box), moju laku *OpenBox* distribuciju. Tamo desni klik ume još i da folder sa muzikom pošalje pravo u *ncmpcpp* (na prvoj slici to su *Add to ncmpcpp* i *Play in ncmpcpp*).
