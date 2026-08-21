
mkdir -p ~/.basicforth/lib/greeting ~/.basicforth/docs/Packages ~/.basicforth/docs/Tutorial
ln -s "$PWD/src/greeting.fs"              ~/.basicforth/lib/greeting/greeting.fs
ln -s "$PWD/docs/Packages/lang-ref.md"    ~/.basicforth/docs/Packages/greeting::lang-ref.md
ln -s "$PWD/docs/Tutorial/tutorial.md"    ~/.basicforth/docs/Tutorial/greeting::tutorial.md
