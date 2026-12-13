# Greeting

A handful of words, kept deliberately small: the package exists to show the
shape of a BasicForth library rather than to do anything useful.

    require greeting/greeting.fs
    greet
    greet-to Ada
    farewell

## greet ( -- )
Print a greeting. Takes nothing, returns nothing, and leaves the stack alone.

## greet-to ( "name" -- )
Greet someone by name. The name is the next word on the line:

    > greet-to Ada
    hello, Ada

With nothing after it, it greets whoever you are.

## greetings ( n -- )
Print the greeting `n` times. `3 greetings` says hello three times, and
`0 greetings` says nothing.

## wave ( -- )
Print a small figure with both arms up.

## farewell ( -- )
Print a goodbye.
