\ greeting -- say hello, as a worked example of a BasicForth package
\ Copyright (C) 2026 Brandon Blodget
\ SPDX-License-Identifier: GPL-2.0-only
\
\ Name, version and author live in ../package.info, not here: with more than
\ one file under src/ there is no answer to "the header of which one?".

\ No dependencies. A package that needed one would declare it here, before
\ any other executable line:
\
\     require ffi.fs
\     needs-cmd cowsay        install cowsay

: greet ( -- )  ." hello from the greeting package" cr ;
