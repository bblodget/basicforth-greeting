#!/bin/sh
set -eu
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

mkdir -p "$HOME/.basicforth/lib" "$HOME/.basicforth/docs/Packages" "$HOME/.local/bin"
mkdir -p "$HOME/.basicforth/docs/Tutorials"

ln -sfn "$here/src"                           "$HOME/.basicforth/lib/greeting"
ln -sfn "$here/docs/Packages/lang-ref.md"     "$HOME/.basicforth/docs/Packages/greeting::lang-ref.md"
ln -sfn "$here/docs/Tutorials/tutorial.md"    "$HOME/.basicforth/docs/Tutorials/greeting::tutorial.md"

case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) echo "note: $HOME/.local/bin is not on your PATH — log out and back in, or add it" ;;
esac
