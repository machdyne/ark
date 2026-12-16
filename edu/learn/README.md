# learn on the web

The Ark's courses (edu/), and Zeitlos's own courses about Zeitlos (its
`sw/data/learn/edu-zeitlos`, under "Using Zeitlos"), in
[learn](https://github.com/machdyne/zeitlos/blob/main/docs/learn.md),
the course reader of Zeitlos, running in a web browser:

**https://machdyne.github.io/ark/edu/learn/**

It is the same learn as on a Zeitlos computer -- the same screens,
lessons, figures and keys -- built for the web from the Zeitlos source
(`make -C sw/apps/learn web`, Zeitlos's docs/learn_web.md). A course can
be linked to directly: `.../edu/learn/?course=math-3` or
`?course=zeit-start`. So can a lesson: while one is open, the address
bar holds its link, e.g.
`.../edu/learn/?lesson=math-3/fractions/comparing/same-denominator` --
copy it and share it, and it opens that lesson at once (for the
browser's last learner, if it has one). Add `&light` for the light
theme.

Learners and progress stay in the browser that made them (its
IndexedDB); nothing is sent anywhere.

## How it works

| file | what it is |
|---|---|
| `index.html` | the page: a canvas the size of the window |
| `learn-web.js` | the page's part: the courses, keeping progress, a phone's keyboard |
| `mkdata.py` | the courses as the page fetches them |
| `mksite.sh` | the whole site, from a Zeitlos checkout (learn built, and its courses) and edu/ |
| `../../.github/workflows/learn-pages.yml` | builds it and publishes it on GitHub Pages |

The courses come in packs, as on Zeitlos (`/opt/ark/edu`,
`/opt/ark/edu-zeitlos`). `mkdata.py` writes `data/manifest.json` --
every pack's courses, their folders and files, and each course.cfg --
and one `data/c/PACK/COURSE.HASH.json` a course with all its files.
The page starts with the manifest (about 25 KB compressed) and
fetches a course's file when learn first opens the course, so the page
is quick however many courses the Ark has. The hash in the name changes
when the course does, so a browser never shows an old copy.

The workflow runs on every push that changes edu/, once a week (for a
newer learn and newer Zeitlos courses), and by hand (Actions > learn on the web >
Run workflow).

## Trying it on your computer

With a Zeitlos checkout and Emscripten (Zeitlos's docs/learn_web.md says
how to set up Ubuntu's):

```
make -C ~/zeitlos/sw/apps/learn web
sh edu/learn/mksite.sh ~/zeitlos /tmp/ark-site      # at the Ark's top
python3 -m http.server -d /tmp/ark-site 8000
```

then http://localhost:8000/edu/learn/. A course you are writing shows
there as soon as you run `mksite.sh` again (and reload). learn-linux
(`learn-linux ~/ark/edu`) is quicker for writing; this is how the world
will see it.

## Writing courses

See [../CONTRIBUTING.md](../CONTRIBUTING.md). A course is a folder of
plain text in edu/; when it is merged, it is on the web a few minutes
later.
