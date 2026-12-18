---
title: "Debian 10 u VirtualBox-u"
date: "2020-12-30"
author: "Peja Badžić"
tags: ["virtualbox"]
categories: ["instalacija"]
summary: "Instaliranje u VirtualBox-u - 1.deo. Ovo je prvi iz serije postova u kojima ću detaljno obraditi instaliranje Minimalnog Debiana 10 - Buster . Instaliranje je u VirtualBoxu , ali postupak je gotovo isti kao kod HDD-a ili SSD-a. Particionisanje u toku instalacije sam ostavio po default proceduri …"
description: "Instaliranje u VirtualBox-u - 1.deo. Ovo je prvi iz serije postova u kojima ću detaljno obraditi instaliranje Minimalnog Debiana 10 - Buster . Instaliranje je u VirtualBoxu , ali postupak je gotovo isti kao kod HDD-a ili SSD-a. Particionisanje u toku instalacije sam ostavio po default proceduri …"
featured: true
thumbnail: "/img/min_Buster_Vbox_2/1969416_128.png"
---

------------------------------------------------------------------------

## **Instaliranje u VirtualBox-u - 1.deo** {#instaliranje-u-virtualbox-u---1deo}

------------------------------------------------------------------------

> Ovo je prvi iz serije postova u kojima ću detaljno obraditi instaliranje *Minimalnog Debiana 10 - Buster* . Instaliranje je u *VirtualBoxu*, ali postupak je gotovo isti kao kod HDD-a ili SSD-a. Particionisanje u toku instalacije sam ostavio po *default* proceduri, ali ću u nekom od narednih postova pokazati detaljni (ručni) postupak.  
> U suštini instalacija sa osnovnim podešavanjima je pokrivena u 6 delova, a redosled je sledeći:

![:left](/img/min_Buster_Vbox_2/1969416_128.png)<mark style="background-color: #43BFC7"><strong><em>Instaliranje min. Debiana 10 (Buster) u VirtualBox-u - 1.deo</em></strong></mark>  
[Instaliranje min. Debiana 10 (Buster) u VirtualBox-u - 2.deo](/post/min_buster_vbox_2/)  
[Podešavanje posle instalacije - 3.deo PCManFM-Qt](/post/podes_posle_instal_31/)  
[Podešavanje posle instalacije - 4.deo Podešavanje izgleda](/post/podes_posle_instal_4/)  
[Podešavanje posle instalacije - 5.deo Muzički plejer ncmpcpp](/post/podes_posle_instal_5/)  
[Podešavanje posle instalacije - 6.deo SWAP fajl](/post/podes_posle_instal_6/)

Najbolja polazna tačka za korisnika Widows-a je da instalira Linux kao virtuelnu mašinu. Najpopularniji program za virtuelizaciju je VirtualBox. Osim što je besplatan, dostupan je za sve tri platforme: Windows, Linux i MacOS.

Ovaj sajt je namenjen korisnicima Windows-a koji žele da otkriju čari Linux-a, ali da tranziciju učini što bezbolnijom.

Prosečnom korisniku Windows-a 10 neće biti problem da instalira VirtualBox.  
Sa strane <https://www.virtualbox.org/wiki/Downloads> skinuti instalaciju VirtualBox-a za *Windows Host*, kao i *VirtualBox Extension Pack* zajednički za sve platforme i instalirati ih kao standardni *Windows* program:

![https://www.virtualbox.org/wiki/Downloads](/img/min_Buster_VBox/VirtualBox_Windows_Host.png "Daunlodujemo VirtualBox za Windows Host")

1.  Potrebno je zatim skinuti sa Debianovog sajta ISO instalacioni fajl:
    - <https://cdimage.debian.org/debian-cd/current/amd64/iso-cd/debian-10.7.0-amd64-netinst.iso>
    - ili non-free verziju <https://cdimage.debian.org/cdimage/unofficial/non-free/cd-including-firmware/10.7.0+nonfree/amd64/iso-cd/firmware-10.7.0-amd64-netinst.iso>
2.  Startujemo VirtualBox Manager klikom na **New**: ![Startujemo VirtualBox](/img/min_Buster_VBox/pokrenemo_VirtualBox.png "Startujemo VirtualBox")
3.  Definišemo količinu RAM-a dodeljenu VM: ![Definišemo količinu RAM-a za VM](/img/min_Buster_VBox/podesimo_memoriju_dodeljenu_VM-i.png "Definišemo količinu RAM-a  za VM")
4.  Kreiramo virtuelni hard disk za instalaciju Debiana: ![Kreiramo virtuelni hard disk](/img/min_Buster_VBox/virtuelni_HDD.png "Kreiramo virtuelni hard disk")
5.  Biramo vrstu hard diska (**VDI**, VHD ili VMDK): ![Biramo VDI (VirtualBox Disk Image)](/img/min_Buster_VBox/biramo_vrstu_virtuelnog_HDD-a.png "Biramo VDI (VirtualBox Disk Image)")
6.  Biramo tip hard diska (**promenljive** veličine - ***Dynamically allocated***): ![Biramo tip hard diska](/img/min_Buster_VBox/biramo_tip_virtuelnog_HDD-a.png "Biramo tip hard diska")
7.  Određujemo veličinu virtuelnog hard diska, na primer 16 GB a zatim promenimo lokaciju gde će Virtuelna Mašina biti upamćena (novi folder na particiji gde nije Windows): ![Lokacija i veličina hard diska](/img/min_Buster_VBox/odredjujemo_velicinu_HDD-a.png "Lokacija i veličina hard diska")
8.  VirualBox Manager nakon početnog podešavanja: ![VirtualBox Manager](/img/min_Buster_VBox/VM-a_sa_default_podesavanjima.png "Nakon podešavanja")
9.  Iz kontekstnog menija kliknemo na *Settings*: ![VirtualBox Manager](/img/min_Buster_VBox/iz_kontekstnog_menija_settings.png "desni klik Settings")
10. Izaberemo dvosmernu komunikaciju sa Host Operativnim Sistemom: ![2xbidirectional](/img/min_Buster_VBox/2xbidirectional.png "2xbidirectional")
11. Podesimo redosled butovanja: ![Redosled butovanja](/img/min_Buster_VBox/podesimo_redosled_butovanja.png "Nakon podešavanja")
12. Dodelimo na primer 2 procesorska jezgra Virtuelnoj Mašini: ![Dodeljivanje procesorskih jezgara](/img/min_Buster_VBox/dodelimo_VM-i_npr._2_proc.jezgra.png "Nakon podešavanja")
13. Video memoriju proširimo na maksimalnih 128 MB: ![Video memorija](/img/min_Buster_VBox/video_memorija_na_128MB.png "Video memorija")
14. Iz kontektsnog menija plavog diska gore desno - izaberemo ISO sliku Min. Debiana: ![debian-10.7.0-amd64-netinst.iso](/img/min_Buster_VBox/izaberemo_ISO_sliku_Debiana.png "ISO slika Minimalnog Debiana")
15. Debian se sada pojavljuje u stablu *Storage Devices*: ![Debian izabran kao virtuelni disk](/img/min_Buster_VBox/Debian_se_pojavljuje_u_stablu.png "Debian izabran kao virtuelni disk")
16. Podešavamo virtuelni mrežni adapter kao *Bridged Adapter* da bi VM dobila svoju IP adresu: ![Podešavanje mrežnog adaptera](/img/min_Buster_VBox/podesavamo_mrezni_adapter.png "Podešavanje mrežnog adaptera")
17. Opciono - odredimo foldere za šerovanje sa Host OS-om: ![Šerovanje foldera](/img/min_Buster_VBox/biramo_foldere_za_serovanje.png "Šerovanje foldera")
18. Virtuelna Mašina je potpuno podešena: ![Podešena VM](/img/min_Buster_VBox/VM-a_je_podesena.png "Podešena VM")
19. Klikom na *Start*, otvara se prozor gde biramo *graphical install*: ![graphical install](/img/min_Buster_VBox/graphical_install.png "graphical install")
20. Biramo jezik, ostavimo engleski po *defaultu*: ![ostavimo default - engleski](/img/min_Buster_VBox/izbor_jezika.png "ostavimo _default_ - engleski")
21. Izbor lokacije 1.korak: ![izbor lokacije 1.korak](/img/min_Buster_VBox/izbor_lokacije_1.korak.png "izbor lokacije 1. korak")
22. Izbor lokacije 2.korak: ![izbor lokacije 2.korak](/img/min_Buster_VBox/izbor_lokacije_2.korak.png "izbor lokacije 2. korak")
23. Izbor lokacije 3.korak: ![izbor lokacije 3.korak](/img/min_Buster_VBox/izbor_lokacije_3.korak.png "izbor lokacije 3. korak")
24. Ostavljamo *default local settings*: ![Ostavljamo default local settings](/img/min_Buster_VBox/ostavljamo_default_local_settings.png "default local settings")
25. Biramo *default* raspored tastature: ![Biramo default raspored tastature](/img/min_Buster_VBox/ostavljamo_default_raspored_tastature.png "Biramo _default_ raspored tastature")
26. *Hostname* može *default*: ![Hostname može default ili po želji](/img/min_Buster_VBox/hostname_moze_default_ne_mora.png "Hostname može default")
27. *Domaine name* ostavljamo prazno: ![Domaine name prazno](/img/min_Buster_VBox/domain_name_ostavljamo_prazno.png "Domaine  name  ostavljamo prazno")
28. *Root password* ostavljamo prazno da bi prvi *USER* imao *SUDO* (administratorska) ovlašćenja: ![Root password prazno](/img/min_Buster_VBox/root_password_preskacemo_continue.png "Root password prazno")
29. Unosimo ime prvog *USER-a* sa *default* *SUDO* ovlašćenjima: ![može puno ime i prezime ili username](/img/min_Buster_VBox/ime_USER-a.png "Unosimo ime prvog USER-a")
30. Unosimo i *username*: ![Unosimo username prvog USER-a](/img/min_Buster_VBox/username_USER-a.png "Unosimo username USER-a")
31. Unosimo i *password*: ![Unosimo password](/img/min_Buster_VBox/password_USER-a.png "Unosimo password")
32. Izbor metode particionisanja hard diska - ostavimo prvu opciju: ![Metoda particionisanja](/img/min_Buster_VBox/particionisanje_HDD-a.png "metoda particionisanja")
33. Virtuelni hard disk je već selektovan: ![Virtuelni HDD je selektovan](/img/min_Buster_VBox/jedan_HDD_jedna_particija.png "Virtuelni HDD je selektovan")
34. Najbolji izbor za početnike - svi fajlovi u jednoj particiji: ![Svi fajlovi u jednu particiju](/img/min_Buster_VBox/najbolje_za_pocetnike_sve_u_1.png "Svi fajlovi u jednu particiju")
35. Još jedna provera pre završetka particionisanja i upisivanja na HDD: ![provera i upisivanje na virtuelni HDD](/img/min_Buster_VBox/provera_particija_upis_na_HDD.png "provera i upisivanje na virtuelni HDD")
36. Potvdimo promene i dozvolimo upisivanje na HDD: ![upisivanje na virtuelni HDD](/img/min_Buster_VBox/potvrda_izmene_particija.png "upisivanje na virtuelni HDD")
37. Ranije prijavljeni ISO fajl je jedini instalacioni medij ![nema drugih instalacionih medija](/img/min_Buster_VBox/nema_drugih_instalacionih_diskova.png "nema drugih instalacionih medija")
38. Najbliži *mirror* je u Srbiji ali je u Mađarskoj brži i pouzdaniji: ![Arhiva Debiana po zemljama](/img/min_Buster_VBox/najblizi_mirror_Debiana.png "Arhiva Debiana po zemljama")
39. Može *default*:

![Arhiva Debiana default](/img/min_Buster_VBox/default_mirror.png "Arhiva Debiana default")

40. Preskačemo *proxy*: ![Preskačemo proxy](/img/min_Buster_VBox/http_proxy_preskacemo.png "Preskačemo proxy")
41. Pošto radimo u Virtuelnoj Mašini, odbićemo učešće u istraživanju: ![popularity-contest](/img/min_Buster_VBox/ako_je_VM_no.png "popularity-contest")
42. Tasksel - odčekiramo sve osim poslednje stavke *standard system utilities*: ![tasksel](/img/min_Buster_VBox/tasksel.png "tasksel")
43. Da li da instaliramo GRUB na virtuelni hard disk - da: ![GRUB](/img/min_Buster_VBox/install_GRUB.png "GRUB")
44. Selektujemo jedini ponuđeni HDD: ![GRUB HDD](/img/min_Buster_VBox/lokacija_za_instaliranje_GRUB-a.png "GRUB HDD")
45. Instalacija završena - *continue* - *reboot*: ![Završena instalacija minimalnog Debiana 10](/img/min_Buster_VBox/instalacija_zavrsena.png "Završena instalacija minimalnog Debiana 10")
46. Posle restarta, ulogujemo se TTY konzolu, unesemo *username*, *password*, i *sudo poweroff* čime gasimo virtuelnu mašinu: ![poweroff](/img/min_Buster_VBox/login-password-poweroff.png "poweroff")
