# speja969.github.io — izvor sajta

Sajt pravi [Hugo](https://gohugo.io) (verzija *extended*) sa temom
[Clarity](https://github.com/chipzoller/hugo-clarity), koja je ovde git submodul
(`themes/hugo-clarity`). Tema traži i [Dart Sass](https://sass-lang.com/dart-sass/).

## Gde je šta

```
hugo.toml                 podešavanja sajta (naslov, meni, linkovi, autor)
content/post/*.md         tekstovi (adresa: /post/<ime fajla>/)
content/about.md          strana „O blogu“
static/img/<tekst>/       slike, u tekstu kao /img/<tekst>/slika.png
static/logos/             logo u zaglavlju
i18n/sr.toml              natpisi teme na srpskom
.github/workflows/        objavljivanje na GitHub Pages
```

## Rad na računaru

```bash
git clone --recursive https://github.com/speja969/speja969.github.io
cd speja969.github.io
hugo server               # pregled na http://localhost:1313, osvežava se sam
hugo new content post/novi_tekst.md
```

Ako je repo kloniran bez `--recursive`: `git submodule update --init`.

## Objavljivanje

Svaki `git push` u granu `master` pokreće GitHub Actions (`.github/workflows/hugo.yml`):
Hugo napravi sajt i objavi ga. Gotov HTML se više ne čuva u repou.
U podešavanjima repoa mora da stoji **Settings → Pages → Source: GitHub Actions**.

Stari sajt (gotov HTML iz 2021, Hugo 0.79) ostaje u istoriji grane `master`
(poslednji commit pre prelaska: `5f0d14b`). Tekstovi su iz njega vraćeni u Markdown,
uz proveru da je tekst svake strane isti kao na starom sajtu.
