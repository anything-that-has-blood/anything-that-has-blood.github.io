# anything-that-has-blood.github.io

The home page of [anything-that-has-blood](https://github.com/anything-that-has-blood): https://anything-that-has-blood.github.io/

A static page, written by a [Blood](https://blood-lang.org) program.

```sh
sh scripts/build.sh    # writes out/pages, needs Blood 0.0.28
blood test
```

- `src/page.blood` has the projects, their texts and links.
- `src/style.blood` has the style, and the small script behind the copy buttons.
- `assets/pictures` are pictures from the repositories of the projects, `assets/icons` are from [bloodicons](https://github.com/anything-that-has-blood/bloodicons).

A push to `main` publishes the page.
