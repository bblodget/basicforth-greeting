# greeting

A tiny BasicForth package, written to show the shape of one.

    require greeting.fs
    greet

## Layout

    package.info                 identity and layout -- read as data, never run
    src/greeting.fs              the entry file; the only one exposed on install
    docs/Packages/lang-ref.md    a reference page
    docs/Tutorial/tutorial.md    a lesson
    README.md                    this

`package.info` names the package. Everything else follows from it: the entry
file is the one exposed in `lib/`, and every page under `docs/` installs into
the matching directory with the package name prefixed.

## Installing

There is no `install` word yet, so by hand — into `~/.basicforth`, or wherever
`$BASICFORTH_PACKAGES` points.

Nothing creates that directory for you: `make install` deliberately does not,
since it may run as root and this tree is yours. So make it first, or the
symlinks below fail with *No such file or directory*:

    mkdir -p ~/.basicforth/lib ~/.basicforth/docs/Packages ~/.basicforth/docs/Tutorial

Run the rest **from the root of this repository**. The `$PWD` in each line is
what makes the link absolute, and `ln -s` does not check that its target
exists — stand somewhere else and you get three dangling links, an exit status
of 0, and an install that silently does nothing:

    ln -s "$PWD/src/greeting.fs"              ~/.basicforth/lib/greeting.fs
    ln -s "$PWD/docs/Packages/lang-ref.md"    ~/.basicforth/docs/Packages/greeting::lang-ref.md
    ln -s "$PWD/docs/Tutorial/tutorial.md"    ~/.basicforth/docs/Tutorial/greeting::tutorial.md

Check they point at something — `ls -L` follows the link and fails if it does
not resolve, where a plain `ls` shows a broken link as though it were fine:

    ls -L ~/.basicforth/lib/greeting.fs

Then, from any directory:

    require greeting.fs         \ loads it
    greet                       \ runs it
    help greet                  \ its reference entry
    help greeting::lang-ref     \ the page itself
    tutorial greeting::tutorial \ its lesson

`help packages` covers the package directory, `help environment` the variables.

## Why the names look like that

**One package name, used everywhere.** `package.info` says `greeting`, so the
entry file, the installed `lib/` name and both documentation prefixes are all
`greeting`. The *words* the package defines are unconstrained — this one defines
`greet` — because `help` finds a word by its `## greet ( -- )` heading rather
than by any filename.

**One `.fs` file, for now, and that is a limitation rather than a style.** Only
the entry file is exposed in `lib/`, so the intent is that anything else under
`src/` stays private to the package and is found beside the entry file. **That
does not work yet.** BasicForth resolves `require` against the current directory
and then `BASICFORTH_PATH`, with no rule for "beside the file doing the
requiring", so an installed multi-file package fails with `cannot open
util.fs` — and once that rule exists it will also have to read through the
symlink in `lib/` to find the package's own directory. Until then, a package
that is one file works and a package that is several does not.

**`greeting::lang-ref` is a namespace, spelled into the filename.** Two packages
can both ship a page called `lang-ref` and neither shadows the other, with no
change to how `help` searches: the topic name simply *is* the file name. The
prefix is added when the package is installed, which is why it does not appear
in this repository.

## Licence

Not chosen yet — add one before publishing. BasicForth itself is GPL v2.
