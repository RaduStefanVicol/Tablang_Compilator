#!/bin/bash

set -e

NAME=${1:-limbaj}

echo "compiling $NAME"
rm -f lex.yy.c $NAME.tab.c $NAME.tab.h $NAME
bison -d $NAME.y
flex $NAME.l
g++ -o $NAME lex.yy.c $NAME.tab.c SymTable.cpp Analyzer.cpp
echo "ok: ./$NAME fisier_intrare"
