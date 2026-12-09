# SPDX-License-Identifier: 0BSD
#
# xzminidec: a small .xz decompressor (XZ Embedded), stdin to stdout.
#
#   make
#   ./xzminidec < file.xz > file
#   tar -xf - < <(./xzminidec < codex.txz)
#
# Any C99 compiler. LZMA2 with CRC32, CRC64 and SHA-256 checks and
# concatenated .xz streams, as `xz -d` reads; the BCJ filters (used
# only for executables) are on too.

CC ?= cc
CPPFLAGS += -DXZ_USE_CRC64 -DXZ_USE_SHA256 -DXZ_DEC_CONCATENATED \
	-DXZ_DEC_X86 -DXZ_DEC_ARM -DXZ_DEC_ARMTHUMB -DXZ_DEC_ARM64 \
	-DXZ_DEC_RISCV -DXZ_DEC_POWERPC -DXZ_DEC_IA64 -DXZ_DEC_SPARC
CFLAGS ?= -O2 -Wall

SRCS = xzminidec.c xz_crc32.c xz_crc64.c xz_sha256.c \
	xz_dec_stream.c xz_dec_lzma2.c xz_dec_bcj.c

xzminidec: $(SRCS) xz.h xz_config.h xz_private.h xz_stream.h xz_lzma2.h
	$(CC) $(CPPFLAGS) $(CFLAGS) -I. -o $@ $(SRCS)

clean:
	rm -f xzminidec

.PHONY: clean
