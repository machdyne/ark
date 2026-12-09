# xz decompressor (XZ Embedded)

Most Ark data is compressed with xz (`.xz`, `.txz`). This directory
keeps a small decompressor for it, and the file format it reads, so
that the data can be opened with nothing but a C compiler.

    make
    ./xzminidec < ../../data/scroll-r2.xz > scroll-r2.md
    ./xzminidec < ../../data/arklite_r2/codex.txz | tar -xf -

`xzminidec` reads one .xz file (or several concatenated) on standard
input and writes the original to standard output. It checks the
integrity check of every block (CRC32, CRC64 or SHA-256) and reports a
damaged or cut-off file instead of writing wrong data. It decompresses
only; to make .xz files, use `xz` from XZ Utils.

Memory: about 30 KiB plus the dictionary the file was made with,
allocated when its header is read. Files made with `xz -9` declare
64 MiB, the most `xzminidec` accepts (DICT_SIZE_MAX in xzminidec.c).
The r2 data is made with a 1 MiB dictionary, so it opens in about
1 MiB on small machines such as Zeitlos:

    xz -9e --lzma2=preset=9e,dict=1MiB --threads=1 file

## Files

| File | |
|---|---|
| `xzminidec.c` | the command-line tool |
| `xz.h` | the decoder's interface |
| `xz_dec_stream.c`, `xz_dec_lzma2.c`, `xz_dec_bcj.c` | the decoder |
| `xz_crc32.c`, `xz_crc64.c`, `xz_sha256.c` | integrity checks |
| `xz_private.h`, `xz_stream.h`, `xz_lzma2.h`, `xz_config.h` | internal headers |
| `xz-file-format.txt` | The .xz File Format, version 1.2.1 (public domain) |
| `COPYING`, `AUTHORS` | XZ Embedded's licence and authors |
| `Makefile`, `README.md` | this directory's (0BSD) |

## Provenance

XZ Embedded, https://github.com/tukaani-project/xz-embedded, commit
`52f2742ffcc8e19ad8fed94c03b8b16337b28bd0` (2026-11-20). The files are
unmodified, only gathered into one directory: `xz.h` from
`linux/include/linux/`, the decoder from `linux/lib/xz/`, and
`xz_config.h` and `xzminidec.c` from `userspace/`. The kernel glue,
test programs and build files of the upstream tree are left out.

`xz-file-format.txt` is from XZ Utils, https://github.com/tukaani-project/xz,
tag `v5.8.5`, `doc/xz-file-format.txt`.

    sha256sum *.c *.h xz-file-format.txt

    e6373b6d1aa11535260e153d8d7c62485ce82fbcb1d9dd66e6d984025771eec6  xz_crc32.c
    cc6d80bc48c3d0ae963c5b61ac85f21a26efc733bc2ae61cbb8f39f09f5e85f6  xz_crc64.c
    8b45fdbd9c03ef62c116a041dbdee93bed23a02cc08bd2d4cdffe91f3d595980  xz_dec_bcj.c
    61a13cd019cbf443b7d485f43f67cc97b0fe4ef0b90053e6e967dc7713ae83a5  xz_dec_lzma2.c
    d665fa0e94b4d53e7e8e57f3794e3100bf97baf0d6088cbf2bf306bdcf1fd36c  xz_dec_stream.c
    f8ed3318e56a2dbe2bd95d35e874f9c813bdd2e20212faad6b2bc1197731de59  xz_sha256.c
    9bfe7ac92aa8036585bc163fba616cc4cfb7e0aaa90730c1262073122628eff6  xzminidec.c
    59196b9c8296815f6a029f26d202bcd404078e27fc6e9bc4077db5f6865664c7  xz.h
    f3bbdf80d71e3c072e955c68d87b497470aac10e43d37102ca698c042b6685fa  xz_config.h
    c9b113b42fd756818f3f611dbcd73f603d76fb373d3e92d179aa1a5355d203c4  xz_lzma2.h
    9d8d116354cca408ef17a10cd544a955ea5d26e8f9f50885e99adab9135917d5  xz_private.h
    89e80af27003ad39f3122ad447861ec574fa235a0c6339c26bb48a53c3d9e12b  xz_stream.h
    acc324b995261e6d9d5793c6a504639a6dfe97f2ccaf3cf8667f20a2486fc85b  xz-file-format.txt

## License

XZ Embedded is under the BSD Zero Clause License (0BSD), see `COPYING`.
The .xz file format specification has been put into the public domain
by its authors. The `Makefile` and this `README.md` are also 0BSD.
