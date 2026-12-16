
%code requires {
}

%{
#include <iostream>
using namespace std; 
#include <vector>
#include <string>
#include <fstream>
#include <cstring>
#include <cstdlib>

vector<string> sourceLines; 
bool hasErrors = false;

extern FILE* yyin;
extern char* yytext;
extern int yylineno;
extern int yylex();
void yyerror(const char * s);


%}

%union {
    char* string;
    int ival;
    float fval;
}

%token RUN RECORD TABLE
%token IF ELSE FOREACH IN RETURN
%token INSERT INTO VALUES UPDATE SET WHERE DELETE FROM SELECT
%token PRINT SHOW

%token ASSIGN EQ NEQ LE GE AND OR

%token<string> ID TYPE STR
%token<ival> NR BNR
%token<fval> FNR

%type<string> type_spec


%left OR
%left AND
%nonassoc EQ NEQ '<' '>' LE GE
%left '+' '-'
%left '*' '/' '%'
%right '!' UMINUS

%start progr

%%


progr : globals run_block
      ;

globals : 
        | globals global
        ;

global : record_def
       | var_decl
       | func_def
       ;

record_def : RECORD ID '{' field_list '}'
           ;

field_list : field_decl
           | field_list field_decl
           ;

field_decl : type_spec ID ';'
           ;


type_spec : TYPE                  { $$ = $1; }
          | ID                    { $$ = $1; }
          | TABLE '<' ID '>'      {
                                      $$ = (char*)malloc(strlen($3) + 8);
                                      sprintf($$, "table<%s>", $3);
                                  }
          ;

var_decl : type_spec ID ';'

         ;


func_def : type_spec ID '(' params ')' body

         ;

params : 
       | list_param
       ;

list_param : type_spec ID
           | list_param ',' type_spec ID
           ;




run_block : RUN body
          ;

body : '{' decls stmts '}'
     ;

decls : 
      | decls var_decl
      ;

block : '{' stmts '}'
      ;


stmts : 
      | stmt_list
      ;

stmt_list : statement
          | stmt_list statement
          ;


statement : lvalue ASSIGN expr ';'
          | lvalue ASSIGN select_query ';'     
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


query : INSERT INTO ID VALUES expr                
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

where_opt : 
          | WHERE expr
          ;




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


lvalue : ID
       | lvalue '.' ID
       ;

call : ID '(' args ')'
     ;

args : 
     | arg_list
     ;

arg_list : expr
         | arg_list ',' expr
         ;

record_lit : ID '{' field_inits '}'
           ;

field_inits : 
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

    if (argc < 2) {
        cout << "No input file error" << endl;
        return 1;
    }

   
    ifstream file(argv[1]);

    if (!file.is_open()) {
        cout << "Open input file error" << endl;
        return 1;
    }

    string line;
    while (getline(file, line)) {
        sourceLines.push_back(line);
    }

    file.close();

    yyin = fopen(argv[1], "r");

    if (!yyin) {
        cout << "Cannot open input file!" << endl;
        return 1;
    }

    
    
    int result = yyparse();

    fclose(yyin);

    if (!hasErrors && result == 0) {
        cout << "The program is correct! No errors found." << endl;
    }

    return result;
}
