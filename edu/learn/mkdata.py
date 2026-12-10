#!/usr/bin/env python3
"""
Course packs for learn in a web browser (edu/learn/, README.md).

    python3 edu/learn/mkdata.py OUT NAME=DIR [NAME=DIR ...]
    python3 edu/learn/mkdata.py site/data edu=edu edu-zeitlos=~/zeitlos/sw/data/learn/edu-zeitlos

Each NAME=DIR is a pack, a folder of courses (a course is a folder with
course.cfg), as learn finds them in /opt/ark/NAME on Zeitlos; NAME
starts with "edu" (learn's catalogue looks there). It writes

    OUT/manifest.json         every pack's courses, their folders and
                              files, and each course.cfg whole (the
                              catalogue reads only these)
    OUT/c/NAME/ID.HASH.json   one course's files, fetched when learn
                              first opens the course

so the page starts with one small file and a course is one more. The
hash in a bundle's name changes with its contents: a browser never keeps
an old one.
"""

import base64
import hashlib
import json
import os
import subprocess
import sys


PICTURE_EXT = ('.png', '.jpg', '.jpeg', '.gif', '.webp', '.tif', '.tiff', '.bmp')


def files_of(course_dir):
    out = []
    for root, dirs, files in os.walk(course_dir):
        dirs[:] = sorted(d for d in dirs if not d.startswith('.'))
        for f in sorted(files):
            if f.startswith('.') or f == 'voice-report.txt':
                continue
            # a picture's original: learn draws its .lpi (tools/learn/pics.py in Zeitlos)
            stem, ext = os.path.splitext(f)
            if ext.lower() in PICTURE_EXT and stem + '.lpi' in files:
                continue
            full = os.path.join(root, f)
            out.append(os.path.relpath(full, course_dir).replace(os.sep, '/'))
    return out


def content(path):
    with open(path, 'rb') as fh:
        raw = fh.read()
    try:
        return raw.decode('utf-8')
    except UnicodeDecodeError:
        return {'b64': base64.b64encode(raw).decode('ascii')}


def cfg_value(text, key):
    for line in text.splitlines():
        k, sep, v = line.partition('=')
        if sep and k.strip() == key:
            return v.strip()
    return ''


def git_version(d):
    try:
        return subprocess.run(['git', '-C', d, 'rev-parse', '--short', 'HEAD'],
            capture_output=True, text=True, check=True).stdout.strip()
    except (OSError, subprocess.CalledProcessError):
        return ''


def pack(name, src, out):
    courses = {}
    total = 0
    for cname in sorted(os.listdir(src)):
        cdir = os.path.join(src, cname)
        if cname.startswith('.') or not os.path.isfile(os.path.join(cdir, 'course.cfg')):
            continue
        rel = files_of(cdir)
        bundle = {r: content(os.path.join(cdir, r)) for r in rel}
        data = json.dumps(bundle, ensure_ascii=False, separators=(',', ':'), sort_keys=True).encode('utf-8')
        h = hashlib.sha256(data).hexdigest()[:10]
        bname = 'c/%s/%s.%s.json' % (name, cname, h)
        with open(os.path.join(out, bname), 'wb') as fh:
            fh.write(data)
        cfg_text = bundle['course.cfg'] if isinstance(bundle['course.cfg'], str) else ''
        dirs = set()
        for r in rel:
            parts = r.split('/')[:-1]
            for i in range(1, len(parts) + 1):
                dirs.add('/'.join(parts[:i]))
        courses[cname] = {
            'bundle': bname,
            'bytes': len(data),
            'lang': cfg_value(cfg_text, 'lang') or 'en',
            'title': cfg_value(cfg_text, 'title') or cname,
            'cfg': cfg_text,
            'dirs': sorted(dirs),
            'files': rel,
        }
        total += len(data)
        print('%-12s %-16s %4d files %8d bytes' % (name, cname, len(rel), len(data)))
    return {'version': git_version(src), 'courses': courses}, total


def main():
    if len(sys.argv) < 3 or any('=' not in a for a in sys.argv[2:]):
        sys.exit('usage: mkdata.py OUT NAME=DIR [NAME=DIR ...]')
    out = sys.argv[1]
    manifest = {'packs': {}}
    total = n = 0
    for arg in sys.argv[2:]:
        name, _, src = arg.partition('=')
        src = os.path.expanduser(src)
        if not name.startswith('edu') or '/' in name:
            sys.exit('%s: a pack\'s name starts with edu (learn looks in /opt/ark/edu*)' % name)
        if not os.path.isdir(src):
            sys.exit('%s: no such folder' % src)
        os.makedirs(os.path.join(out, 'c', name), exist_ok=True)
        manifest['packs'][name], t = pack(name, src, out)
        total += t
        n += len(manifest['packs'][name]['courses'])
    with open(os.path.join(out, 'manifest.json'), 'w', encoding='utf-8') as fh:
        json.dump(manifest, fh, ensure_ascii=False, separators=(',', ':'))
    print('%d packs, %d courses, %d bytes' % (len(manifest['packs']), n, total))


if __name__ == '__main__':
    main()
