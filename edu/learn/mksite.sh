#!/bin/sh
# learn in a web browser: the site (README.md).
#
#   edu/learn/mksite.sh ZEITLOS OUT
#
# ZEITLOS is a Zeitlos checkout where `make -C sw/apps/learn web` has
# been run (it makes sw/apps/learn/web/out/learn.js and learn.wasm).
# OUT gets the site: OUT/index.html (to edu/learn/) and OUT/edu/learn/,
# the page, learn and the courses: the Ark's (edu/) and Zeitlos's
# (sw/data/learn/edu-zeitlos). Run it at the Ark's top.
set -e
if [ $# -ne 2 ]; then echo "usage: $0 ZEITLOS OUT" >&2; exit 2; fi
Z="$1"
OUT="$2"
L="$OUT/edu/learn"
BUILT="$Z/sw/apps/learn/web/out"
if [ ! -f "$BUILT/learn.wasm" ]; then
	echo "$BUILT/learn.wasm is missing: make -C $Z/sw/apps/learn web" >&2
	exit 1
fi
mkdir -p "$L"
cp edu/learn/index.html edu/learn/learn-web.js "$BUILT/learn.js" "$BUILT/learn.wasm" "$L/"
# the Ark's courses, and Zeitlos's own (about Zeitlos, and learn itself)
python3 edu/learn/mkdata.py "$L/data" edu=edu edu-zeitlos="$Z/sw/data/learn/edu-zeitlos"
cat > "$OUT/index.html" <<'EOF'
<!DOCTYPE html>
<meta charset="utf-8">
<title>Ark</title>
<meta http-equiv="refresh" content="0; url=edu/learn/">
<p><a href="edu/learn/">The Ark's courses in learn</a> · <a href="https://github.com/machdyne/ark">github.com/machdyne/ark</a></p>
EOF
echo "site in $OUT: python3 -m http.server -d $OUT 8000, then http://localhost:8000/edu/learn/"
