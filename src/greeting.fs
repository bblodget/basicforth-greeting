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

\ Since 0.2: three more ways to be polite.

: greet-to ( "name" -- )                    \ greet-to Ada
    parse-word  dup 0= if  2drop s" whoever you are"  then
    ." hello, " type cr ;

: greetings ( n -- )  0 ?do  greet  loop ;  \ n of them; none for 0

: wave ( -- )  ." \o/" cr ;

: farewell ( -- )  ." goodbye from the greeting package" cr ;
