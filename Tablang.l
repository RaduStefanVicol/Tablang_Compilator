%{
    //cod modificat plecand de la limbaj.l din laborator

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "Tablang.tab.h"
%}
%option noyywrap
%%
"int"|"float"|"string"|"bool" {yylval.string = strdup(yytext);return TYPE;}
"record" {yylval.string = strdup(yytext); return RTYPE;}
"begin_progr" {return BGIN;}
"end_progr" {return END;}
"if" {return IF;}
"else" {return ELSE;}

[a-zA-Z][a-zA-Z0-9]* {yylval.string = strdup(yytext); return ID;}
":=" {return ASSIGN;}
[0-9]+"."[0-9]+ {yylval.fval = atof(yytext); return FNR;}
[0-9]+ {yylval.ival = atoi(yytext); return NR;}
[a-zA-Z]+ {yylval.string = strdup(yytext); return STRING;}

[ \t] ;
\n {yylineno++;}
. {return yytext[0];}



