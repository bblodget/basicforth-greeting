
mkdir -p ~/.basicforth/docs/Packages ~/.basicforth/docs/Tutorials
ln -s "$PWD/src"                         ~/.basicforth/lib/greeting
ln -s "$PWD/docs/Packages/lang-ref.md"    ~/.basicforth/docs/Packages/greeting::lang-ref.md
ln -s "$PWD/docs/Tutorials/tutorial.md"    ~/.basicforth/docs/Tutorials/greeting::tutorial.md
