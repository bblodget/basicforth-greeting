# greeting

A tiny BasicForth package, written to show the shape of one.

    require greeting/greeting.fs
    greet
    greet-to Ada
    3 greetings
    wave
    farewell

Version 0.2 added every word after `greet`.

## Layout

    package.info                 identity and layout -- read as data, never run
    src/greeting.fs              the entry file, named by `Entry:` in package.info
    docs/Packages/lang-ref.md    a reference page
    docs/Tutorials/tutorial.md   a lesson
    README.md                    this

`package.info` names the package. Everything else follows from it: `src/` is
linked into `lib/` under that name, and every page under `docs/` installs into
the matching directory with the package name prefixed.

## Installing

By name, from a shell, with BasicForth v0.22.0 or newer:

    chip add-source brandon https://github.com/bblodget/basicforth-packages
    chip install greeting

`chip add-source` asks before it trusts that list, and is needed once.
`chip install` clones this repository at the commit the list pins, shows every
link it is about to make, and asks before making any. `chip remove greeting`
takes it out again.

### From a checkout

To work on the package, install your own checkout of it instead:

    chip install ~/Dev/Greeting

or, from a BasicForth prompt, in v0.18.0 or newer:

    require pkg.fs
    pkg-install ~/Dev/Greeting

Either reads `package.info`, shows the links and asks:

    Installing greeting from /home/you/Dev/Greeting:
      lib     -> /home/you/.basicforth/lib/greeting
      page    -> help greeting::lang-ref
      lesson  -> tutorial greeting::tutorial
    Install? (y/n)

Nothing is copied. Each entry is a symlink into this checkout, so an edit here
is live in the installed package. The links go under `~/.basicforth`, or
wherever `$BASICFORTH_PACKAGES` points, and each is recorded in the file
`installed` there.

**The first package on a machine needs BasicForth restarted afterwards.**
`pkg-install` creates the package directory when it is missing, but that
directory joins the search paths at startup. The install says so when it
applies.

Then, from any directory:

    require greeting/greeting.fs   \ loads it
    greet                          \ runs it
    help greet                     \ its reference entry
    help greeting::lang-ref        \ the page itself
    tutorial greeting::tutorial    \ its lesson

To take it out again, `chip remove greeting` or:

    pkg-remove greeting

That removes the links and the record of them. This checkout is not touched.

`packages` lists what is installed, and `packages greeting` shows this one.
`help pkg-install` covers the words, `help package-root` the package
directory, and `help environment` the variables. `packages` and
`help package-root` need BasicForth v0.19.0.

## Why the names look like that

**One package name, used everywhere.** `package.info` says `greeting`, so the
entry file, the installed `lib/` name and both documentation prefixes are all
`greeting`. The *words* the package defines are unconstrained — this one defines
`greet` — because `help` finds a word by its `## greet ( -- )` heading rather
than by any filename.

**`src/` is linked as one directory, `lib/greeting`.** That is why the name you
type is `greeting/greeting.fs`: the directory is the package's scope, so two
packages can each ship a `util.fs` without either shadowing the other. A
`require` inside a package looks beside the requiring file before anywhere
else, so a package can be several files. This one happens to be one.

**`greeting::lang-ref` is a namespace, spelled into the filename.** Two packages
can both ship a page called `lang-ref` and neither shadows the other, with no
change to how `help` searches: the topic name simply *is* the file name. The
prefix is added when the package is installed, which is why it does not appear
in this repository.

## Licence

GNU General Public License, version 2 only ([LICENSE](LICENSE)), the same as
BasicForth.
