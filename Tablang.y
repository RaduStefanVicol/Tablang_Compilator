//cod modificat plecand de la limbaj.y din laborator

%code requires {
//#include "SymTable.h" nu inca pentru sapt 12 punctul 1
//#include "Analyzer.h"
}

%{
#include <iostream>
using namespace std; //adaugat ca sa fim comozi

#include <vector>
//<string> si <fstream> le-am adaugat pt afisare rand eroare full
#include <string>
#include <fstream>

vector<string> sourceLines; //fisier citire adaugat pt rand eroare

extern FILE* yyin;
extern char* yytext;
extern int yylineno;
extern int yylex();
void yyerror(const char * s);

//class SymTable* current;    //nu tb la pct 1 lab 12 + eroare + ne tb mai tarziu maybe
//class Analyzer* analyzer;   //nu tb la pct 1 lab 12 + eroare + ne tb mai tarziu maybe
%}

%union {
    char* string;
    int ival;
    float fval;
    // ParamList* params; //nu tb la pct 1 lab 12 + eroare + ne tb mai tarziu maybe
}

%token BGIN END ASSIGN
%token<string> ID TYPE
%token<ival> NR
%token<fval> FNR
%token RTYPE IF ELSE STRING //token not used warning ca nu am implementat

//%type<params> list_param //nu tb la pct 1 lab 12 + eroare + ne tb mai tarziu maybe

//astea cu %left le-am luat din EXPR din laborator din expr.y
%left '+' '-'
%left '*' '/'
%start progr

%%

progr : declarations main
      // {if (analyzer->errors() == 0) cout<< "The program is correct!" << endl;}
      ;

declarations : decl
             | declarations decl
             ;

/* in scope-ul global: declaratii de variabile si de functii */
decl : var_decl
     | func_decl
     ;

var_decl : TYPE ID ';'
         // { analyzer->declareVar($1, $2); }
         ;

func_decl : TYPE ID '(' list_param ')' ';'
          // { analyzer->declareFunc($1, $2, $4); }
          ;

list_param : TYPE ID
           | list_param ',' TYPE ID
           ;


/* Intrarea intr-un scope nou: actiunea din mijlocul regulii se executa imediat
   dupa ce parserul a citit begin_progr, adica INAINTE de declaratiile si
   instructiunile blocului; iesirea din scope, la reducerea regulii (dupa end_progr). */

//main : BGIN { analyzer->enterScope("main"); }
//       list END { analyzer->exitScope(); }
//     ;

main : BGIN list END
     ;

list : statement ';'
     | list statement ';'
     | list var_decl
     | var_decl
     ;

statement : ID ASSIGN ID
          | ID ASSIGN NR
          | ID ASSIGN FNR
          | ID '(' call_list ')'
          ;

call_list : NR
          | call_list ',' NR
          ;

%%

void yyerror(const char * s) {
    cout << "error:" << s << " at line: " << yylineno << endl;

    if (yylineno > 0 && yylineno <= sourceLines.size()) {
        cout << sourceLines[yylineno-1] << "<-aici eroarea\n";
    }
}

int main(int argc, char** argv) {

    // ADDED: Check whether an input file was provided
    if (argc < 2) {
        cout << "No input file error" << endl;
        return 1;
    }

    // ADDED: Open the input file to store its lines
    ifstream file(argv[1]);

    // ADDED: Check if the file was opened successfully
    if (!file.is_open()) {
        cout << "Open input file error" << endl;
        return 1;
    }

    // ADDED: Read all lines and store them in sourceLines
    string line;
    while (getline(file, line)) {
        sourceLines.push_back(line);
    }

    // ADDED: Close the file after reading
    file.close();

    // ORIGINAL: Open the file for Flex
    yyin = fopen(argv[1], "r");

    // ADDED: Check if Flex's file opening was successful
    if (!yyin) {
        cout << "Cannot open input file!" << endl;
        return 1;
    }

    // ORIGINAL
    // current = new SymTable("global");
    // analyzer = new Analyzer(current);

    yyparse();

    // ORIGINAL
    // cout << "Variables:" << endl;
    // analyzer->printTables();

    // ORIGINAL
    // delete analyzer;
    // delete current;

    // ADDED: Close the file used by Flex
    fclose(yyin);

    return 0;
}