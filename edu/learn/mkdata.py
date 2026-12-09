#!/usr/bin/env python3
"""
The Ark's courses for learn in a web browser (edu/learn/, README.md).

    python3 edu/learn/mkdata.py edu OUT

reads every course in edu/ (a folder with course.cfg) and writes

    OUT/manifest.json      every course's folders and files, and each
                           course.cfg whole (the catalogue reads only these)
    OUT/c/ID.HASH.json     one course's files, fetched when learn first
                           opens the course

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


def files_of(course_dir):
    out = []
    for root, dirs, files in os.walk(course_dir):
        dirs[:] = sorted(d for d in dirs if not d.startswith('.'))
        for f in sorted(files):
            if f.startswith('.'):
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


def main():
    if len(sys.argv) != 3:
        sys.exit('usage: mkdata.py EDU_DIR OUT_DIR')
    edu, out = sys.argv[1], sys.argv[2]
    os.makedirs(os.path.join(out, 'c'), exist_ok=True)
    manifest = {'courses': {}}
    try:
        manifest['version'] = subprocess.run(['git', '-C', edu, 'rev-parse', '--short', 'HEAD'],
            capture_output=True, text=True, check=True).stdout.strip()
    except (OSError, subprocess.CalledProcessError):
        manifest['version'] = ''
    total = 0
    for name in sorted(os.listdir(edu)):
        cdir = os.path.join(edu, name)
        cfg = os.path.join(cdir, 'course.cfg')
        if name.startswith('.') or not os.path.isfile(cfg):
            continue
        rel = files_of(cdir)
        bundle = {r: content(os.path.join(cdir, r)) for r in rel}
        data = json.dumps(bundle, ensure_ascii=False, separators=(',', ':'), sort_keys=True).encode('utf-8')
        h = hashlib.sha256(data).hexdigest()[:10]
        bname = 'c/%s.%s.json' % (name, h)
        with open(os.path.join(out, bname), 'wb') as fh:
            fh.write(data)
        cfg_text = bundle['course.cfg'] if isinstance(bundle['course.cfg'], str) else ''
        dirs = sorted({r.rsplit('/', 1)[0] for r in rel if '/' in r})
        # every folder above a file's, too
        full = set()
        for d in dirs:
            parts = d.split('/')
            for i in range(1, len(parts) + 1):
                full.add('/'.join(parts[:i]))
        manifest['courses'][name] = {
            'bundle': bname,
            'bytes': len(data),
            'lang': cfg_value(cfg_text, 'lang') or 'en',
            'title': cfg_value(cfg_text, 'title') or name,
            'cfg': cfg_text,
            'dirs': sorted(full),
            'files': rel,
        }
        total += len(data)
        print('%-16s %4d files %8d bytes' % (name, len(rel), len(data)))
    with open(os.path.join(out, 'manifest.json'), 'w', encoding='utf-8') as fh:
        json.dump(manifest, fh, ensure_ascii=False, separators=(',', ':'))
    print('%d courses, %d bytes' % (len(manifest['courses']), total))


if __name__ == '__main__':
    main()
