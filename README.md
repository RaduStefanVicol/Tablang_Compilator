Having no errors is no longer an error! Compile:

lex Tablang.l
bison -d Tablang.y
g++ -std=c++17 Analyzer.cpp SymTable.cpp lex.yy.c Tablang.tab.c -o Tablang
./Tablang test.txt
The program is correct! No errors found.
./Tablang gresit.txt
error:syntax error at line: 2
dmdm<-aici eroarea
