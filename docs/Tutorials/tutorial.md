# Greeting — Your First Installed Package

A three-step tour of a package: load its library, run its one word, and read
its help. About a minute.

Type `next` to begin, `back` to re-read a step, and `end-tutorial` to stop.

## Step 1
This lesson comes from a package, not from BasicForth itself. Load it:

    require greeting/greeting.fs

## Step 2
Now say hello:

    greet

## Step 3
The package documents itself the same way the core does. Try:

    help greet

Everything you just used — the library, this lesson, and that help entry —
came from one directory you can read end to end.
