#!/usr/bin/env bash
# dodaj-precicu.sh - dodaje prečicu WIN+slovo u OpenBox
#
#   bash dodaj-precicu.sh f pcmanfm-qt      WIN+F otvara PCManFM-Qt
#
# - ako je slovo zauzeto, kaže šta ga koristi i ponudi slobodna slova
# - ako program već ima svoju prečicu, ne menja ništa
# - prethodna podešavanja ostaju u ~/.config/openbox/rc.xml.bak
#
# https://speja969.github.io

set -u
LC_ALL=C                        # slova od A do Z, bez č, ć, š, đ, ž i ćirilice

rc="${XDG_CONFIG_HOME:-$HOME/.config}/openbox/rc.xml"
osnovni=/etc/xdg/openbox/rc.xml

greska() { echo "$*" >&2; exit 1; }

# Zauzeta slova, po jedno u redu: slovo, tabulator, šta otvara.
zauzeta() {
    perl -0777 -ne '
        s/<!--.*?-->//gs;       # zakomentarisane prečice se ne računaju
        while (/<keybind\s+key\s*=\s*["\x27](?:W|Super|Mod4)-([A-Za-z])(?:\s[^"\x27]*)?["\x27]\s*>(.*?)<\/keybind>/gs) {
            my ($slovo, $telo) = (lc $1, $2);
            my ($sta) = $telo =~ /<(?:command|execute)>\s*(.*?)\s*<\/(?:command|execute)>/s;
            ($sta) = $telo =~ /<action\s+name\s*=\s*["\x27]([^"\x27]+)/ unless defined $sta;
            $sta = "?" unless defined $sta;
            $sta =~ s/\s+/ /g;
            print "$slovo\t$sta\n";
        }' "$rc"
}

# Šta otvara WIN+$1 (prazno ako je slobodno)
ko_koristi() { zauzeta | awk -F'\t' -v s="$1" '$1 == s { print $2; exit }'; }

slobodna() {
    local s lista
    lista="$(zauzeta | cut -f1)"
    for s in {a..z}; do
        grep -qx "$s" <<< "$lista" || printf '%s ' "${s^^}"
    done
}

# ---------------------------------------------------------------------------
[[ $# -ge 2 ]] || greska "Upotreba: bash dodaj-precicu.sh SLOVO PROGRAM   (na primer: f pcmanfm-qt)"
slovo="${1,,}"; shift
program="$*"

command -v "${program%% *}" >/dev/null || greska "Program ${program%% *} nije instaliran."
if [[ ! -f $rc ]]; then
    [[ -f $osnovni ]] || greska "Nema fajla $osnovni. Da li je OpenBox instaliran?"
    mkdir -p "$(dirname "$rc")"
    cp "$osnovni" "$rc"
fi
grep -q '</keyboard>' "$rc" || greska "U fajlu $rc nema dela <keyboard>, pa ne mogu da dodam prečicu."

postoji="$(zauzeta | awk -F'\t' -v p="$program" '$2 == p { printf "%sWIN+%s", z, toupper($1); z = ", " }')"
if [[ -n $postoji ]]; then
    echo "$program već ima prečicu: $postoji. Ništa nije promenjeno."
    exit 0
fi

while true; do
    if [[ $slovo =~ ^[a-z]$ ]]; then
        koristi="$(ko_koristi "$slovo")"
        [[ -z $koristi ]] && break
        echo "WIN+${slovo^^} je već zauzet (otvara: $koristi)."
    else
        echo "Potrebno je jedno slovo od A do Z (engleski ili latinični raspored tastature)."
    fi
    ima="$(slobodna)"
    [[ -n $ima ]] || greska "Sva slova su zauzeta."
    echo "Slobodna slova: $ima"
    read -rp "Upišite jedno od njih (samo ENTER = odustajem): " slovo || slovo=""
    [[ -n $slovo ]] || { echo "Ništa nije promenjeno."; exit 0; }
    slovo="${slovo,,}"
    echo
done

cp "$rc" "$rc.bak"
novi="$(mktemp)"
trap 'rm -f "$novi"' EXIT
SLOVO="$slovo" PROGRAM="$program" perl -0777 -pe '
    my $p = $ENV{PROGRAM};
    $p =~ s/&/&amp;/g; $p =~ s/</&lt;/g; $p =~ s/>/&gt;/g;
    my $i = rindex($_, "</keyboard>");
    $i-- while $i > 0 && substr($_, $i - 1, 1) =~ /[ \t]/;     # početak tog reda
    substr($_, $i, 0) = qq{  <keybind key="W-$ENV{SLOVO}">\n    <action name="Execute">\n}
        . qq{      <command>$p</command>\n    </action>\n  </keybind>\n};
' "$rc.bak" > "$novi" && [[ -s $novi ]] && cat "$novi" > "$rc"

if [[ -z $(ko_koristi "$slovo") ]]; then
    cat "$rc.bak" > "$rc"
    greska "Upis nije uspeo, vraćena su prethodna podešavanja."
fi

if openbox --reconfigure >/dev/null 2>&1; then
    echo "Gotovo: WIN+${slovo^^} otvara $program."
else
    echo "Gotovo: WIN+${slovo^^} će otvarati $program od sledeće prijave u OpenBox."
fi
