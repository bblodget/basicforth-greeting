# Greeting — Your First Installed Package

A short tour of a package: load its library, run its words, and read its
help. About two minutes.

Type `next` to begin, `back` to re-read a step, and `end-tutorial` to stop.

## Step 1
This lesson comes from a package, not from BasicForth itself. Load it:

    require greeting/greeting.fs

## Step 2
Now say hello:

    greet

## Step 3
A word can read what follows it on the line. Greet someone by name:

    greet-to Ada

## Step 4
And a word can take a number from the stack. Say hello three times, then
wave:

    3 greetings
    wave

## Step 5
The package documents itself the same way the core does. Try:

    help greet-to

## Step 6
Say goodbye:

    farewell

Everything you just used — the library, this lesson, and that help entry —
came from one directory you can read end to end.
