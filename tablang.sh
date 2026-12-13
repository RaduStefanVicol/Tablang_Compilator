#!/bin/bash
# Utilizare: ./compile.sh limbaj   (sau doar ./compile.sh)
# Se opreste la prima eroare (bison, flex sau g++).
set -e

NAME=${1:-limbaj}

echo "compiling $NAME"
rm -f lex.yy.c $NAME.tab.c $NAME.tab.h $NAME
bison -d $NAME.y
flex $NAME.l
g++ -o $NAME lex.yy.c $NAME.tab.c SymTable.cpp Analyzer.cpp
echo "ok: ./$NAME fisier_intrare"
