#!/usr/bin/env bash
# Build one Ruby version from source into ../rubies/<name>.
# Usage: build-ruby.sh <version>        e.g. 1.8.7-p374, 3.4.13, 4.0.10
#        build-ruby.sh head [<sha>]     latest commit on ruby/ruby master
#
# Every Ruby is built with the same host toolchain and the same malloc (glibc),
# so memory differences come from the interpreter, not the build environment.
# The benchmark needs no extensions, so extensions that do not compile against
# modern system libraries (OpenSSL 3, readline 8, Tk...) are skipped on old Rubies.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VER="$1"
SRC="$ROOT/build/src"
PREFIX="$ROOT/rubies/$VER"
JOBS="${JOBS:-4}"
mkdir -p "$SRC"

if [ -x "$PREFIX/bin/ruby" ]; then echo "already built: $VER"; exit 0; fi

if [ "$VER" = head ]; then
  SHA="${2:-master}"
  DIR="$SRC/ruby-head"
  rm -rf "$DIR"
  git init -q "$DIR"
  git -C "$DIR" fetch -q --depth 1 https://github.com/ruby/ruby.git "$SHA"
  git -C "$DIR" checkout -q FETCH_HEAD
  git -C "$DIR" log -1 --format='%H %cI' > "$ROOT/build/head-commit.txt"
  (cd "$DIR" && ./autogen.sh >/dev/null)
  BASERUBY="${BASERUBY:-$(command -v ruby)}"
  EXTRA=(--with-baseruby="$BASERUBY")
else
  MINOR="$(echo "$VER" | cut -d. -f1-2)"
  TARBALL="ruby-$VER.tar.gz"
  [ -f "$SRC/$TARBALL" ] || curl -fsSL -o "$SRC/$TARBALL" "https://cache.ruby-lang.org/pub/ruby/$MINOR/$TARBALL"
  DIR="$SRC/ruby-$VER"
  rm -rf "$DIR"
  tar -C "$SRC" -xzf "$SRC/$TARBALL"
  EXTRA=()
fi

case "$VER" in
  1.*)
    # 1.8/1.9 trip glibc's _FORTIFY_SOURCE (on by default in Ubuntu's GCC) in
    # miniruby, and 1.8's extmk ignores --with-out-ext, so drop those exts.
    export CC="gcc -std=gnu99 -fpermissive -Wno-error -U_FORTIFY_SOURCE"
    for e in openssl readline tk dbm gdbm win32ole pty; do rm -rf "$DIR/ext/$e"; done
    EXTRA+=(--with-out-ext=openssl,readline,tk,dbm,gdbm,fiddle,dl,win32ole,pty)
    ;;
  2.7.*|3.0.*)
    # rbinstall needs openssl here; openssl 2.x still compiles against OpenSSL 3.
    export CC="gcc -std=gnu99 -fpermissive -Wno-error"
    EXTRA+=(--with-out-ext=readline,tk,dbm,gdbm,fiddle,win32ole,pty)
    ;;
  2.*)
    # Pre-C23-era code: pin the C dialect and let GCC>=14 downgrade the
    # "new" hard errors (implicit decls, int-conversion...) back to warnings.
    export CC="gcc -std=gnu99 -fpermissive -Wno-error"
    EXTRA+=(--with-out-ext=openssl,readline,tk,tk/tkutil,dbm,gdbm,fiddle,dl,win32ole,pty)
    ;;
  3.1.*)
    export CC="gcc -std=gnu11"
    ;;
esac

cd "$DIR"
./configure --prefix="$PREFIX" --disable-install-doc --disable-install-rdoc "${EXTRA[@]}"
make -j"$JOBS"
make install
"$PREFIX/bin/ruby" -v
