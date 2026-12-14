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
#include <cstring>
#include <cstdlib>

vector<string> sourceLines; //fisier citire adaugat pt rand eroare
bool hasErrors = false;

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

/* cuvinte cheie */
%token RUN RECORD TABLE
%token IF ELSE FOREACH IN RETURN
%token INSERT INTO VALUES UPDATE SET WHERE DELETE FROM SELECT
%token PRINT SHOW

/* operatori din mai multe caractere */
%token ASSIGN EQ NEQ LE GE AND OR

/* literali si identificatori */
%token<string> ID TYPE STR
%token<ival> NR BNR
%token<fval> FNR

%type<string> type_spec

//%type<params> list_param //nu tb la pct 1 lab 12 + eroare + ne tb mai tarziu maybe

/* precedenta, de la cea mai mica la cea mai mare
   (%left '+' '-' si '*' '/' erau deja in EXPR din laborator) */
%left OR
%left AND
%nonassoc EQ NEQ '<' '>' LE GE
%left '+' '-'
%left '*' '/' '%'
%right '!' UMINUS

%start progr

%%

/* ---------------- scope-ul global ----------------
   tipuri record, variabile globale si definitii de functii,
   urmate de blocul run { ... } (obligatoriu, la final) */

progr : globals run_block
      // {if (analyzer->errors() == 0) cout<< "The program is correct!" << endl;}
      ;

globals : /* vid */
        | globals global
        ;

global : record_def
       | var_decl
       | func_def
       ;

/* tipurile record se pot defini doar aici, in scope-ul global */
record_def : RECORD ID '{' field_list '}'
           ;

field_list : field_decl
           | field_list field_decl
           ;

field_decl : type_spec ID ';'
           ;

/* tipuri: predefinite (int, float, string, bool), un record (prin nume)
   sau table<NumeRecord> */
type_spec : TYPE                  { $$ = $1; }
          | ID                    { $$ = $1; }
          | TABLE '<' ID '>'      {
                                      $$ = (char*)malloc(strlen($3) + 8);
                                      sprintf($$, "table<%s>", $3);
                                  }
          ;

var_decl : type_spec ID ';'
         // { analyzer->declareVar($1, $2); }
         ;

/* functiile se definesc doar global (nu exista func_def in interiorul unui body) */
func_def : type_spec ID '(' params ')' body
         // { analyzer->declareFunc($1, $2, $4); }
         ;

params : /* vid */
       | list_param
       ;

list_param : type_spec ID
           | list_param ',' type_spec ID
           ;

/* ---------------- blocuri ----------------
   In functii si in run, toate declaratiile sunt grupate la inceput (decls),
   urmate de instructiuni (stmts). Blocurile din if / foreach (block) nu au
   sectiune de declaratii, deci o declaratie in alta parte da syntax error. */

//main : BGIN { analyzer->enterScope("main"); }
//       list END { analyzer->exitScope(); }
//     ;

run_block : RUN body
          ;

body : '{' decls stmts '}'
     ;

decls : /* vid */
      | decls var_decl
      ;

block : '{' stmts '}'
      ;

/* stmts poate fi vid, dar stmt_list nu: asa nu avem conflict intre
   "inca o declaratie" si "incepe lista de instructiuni" */
stmts : /* vid */
      | stmt_list
      ;

stmt_list : statement
          | stmt_list statement
          ;

/* ---------------- instructiuni ---------------- */

statement : lvalue ASSIGN expr ';'
          | lvalue ASSIGN select_query ';'     /* tabel := select ... */
          | call ';'
          | PRINT '(' expr ')' ';'
          | SHOW '(' ID ')' ';'
          | RETURN expr ';'
          | RETURN ';'
          | if_stmt
          | FOREACH '(' ID IN ID ')' block
          | query ';'
          ;

if_stmt : IF '(' expr ')' block
        | IF '(' expr ')' block ELSE block
        ;

/* ---------------- interogari pe tabele ---------------- */

query : INSERT INTO ID VALUES expr                 /* expr: un record */
      | UPDATE ID SET set_list where_opt
      | DELETE FROM ID where_opt
      | select_query
      ;

select_query : SELECT id_list FROM ID where_opt
             ;

id_list : ID
        | id_list ',' ID
        ;

set_list : set_item
         | set_list ',' set_item
         ;

set_item : ID ASSIGN expr
         ;

where_opt : /* vid */
          | WHERE expr
          ;

/* ---------------- expresii ----------------
   aritmetice, booleene si de comparatie; tipurile se verifica semantic */

expr : expr '+' expr
     | expr '-' expr
     | expr '*' expr
     | expr '/' expr
     | expr '%' expr
     | '-' expr %prec UMINUS
     | expr AND expr
     | expr OR expr
     | '!' expr
     | expr EQ expr
     | expr NEQ expr
     | expr '<' expr
     | expr '>' expr
     | expr LE expr
     | expr GE expr
     | '(' expr ')'
     | NR
     | FNR
     | STR
     | BNR
     | lvalue
     | call
     | record_lit
     ;

/* variabila sau acces la camp: s.nume, a.b.c */
lvalue : ID
       | lvalue '.' ID
       ;

call : ID '(' args ')'
     ;

args : /* vid */
     | arg_list
     ;

arg_list : expr
         | arg_list ',' expr
         ;

/* literal de record: Student{ nume: "Ana", varsta: 20 } */
record_lit : ID '{' field_inits '}'
           ;

field_inits : /* vid */
            | field_init_list
            ;

field_init_list : field_init
                | field_init_list ',' field_init
                ;

field_init : ID ':' expr
           ;

%%

void yyerror(const char * s) {
    hasErrors = true;
    cout << "error:" << s << " at line: " << yylineno << endl;

    if (yylineno > 0 && yylineno <= (int)sourceLines.size()) {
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

    //yyparse();

    // ORIGINAL
    // cout << "Variables:" << endl;
    // analyzer->printTables();

    // ORIGINAL
    // delete analyzer;
    // delete current;

    // ADDED: Close the file used by Flex
    //fclose(yyin);

    //return 0;

    //New end for no errors:
    int result = yyparse();

    fclose(yyin);

    if (!hasErrors && result == 0) {
        cout << "The program is correct! No errors found." << endl;
    }

    return result;
}
