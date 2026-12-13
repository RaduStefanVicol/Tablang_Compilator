%{
    //cod modificat plecand de la limbaj.l din laborator

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "Tablang.tab.h"
%}
%option noyywrap
%%
"int"|"float"|"string"|"bool" {yylval.string = strdup(yytext); return TYPE;}
"void"      {return VOID;}
"record"    {return RECORD;}
"table"     {return TABLE;}
"run"       {return RUN;}

"if"        {return IF;}
"else"      {return ELSE;}
"foreach"   {return FOREACH;}
"in"        {return IN;}
"return"    {return RETURN;}

"insert"    {return INSERT;}
"into"      {return INTO;}
"values"    {return VALUES;}
"update"    {return UPDATE;}
"set"       {return SET;}
"where"     {return WHERE;}
"delete"    {return DELETE;}
"from"      {return FROM;}
"select"    {return SELECT;}

"Print"     {return PRINT;}
"Show"      {return SHOW;}

"true"      {yylval.ival = 1; return BNR;}
"false"     {yylval.ival = 0; return BNR;}

[a-zA-Z_][a-zA-Z0-9_]* {yylval.string = strdup(yytext); return ID;}

\"[^\"\n]*\" {
    /* fara ghilimele */
    yylval.string = strdup(yytext + 1);
    yylval.string[strlen(yylval.string) - 1] = '\0';
    return STR;
}

":="        {return ASSIGN;}
"=="        {return EQ;}
"!="        {return NEQ;}
"<="        {return LE;}
">="        {return GE;}
"&&"        {return AND;}
"||"        {return OR;}

[0-9]+"."[0-9]+ {yylval.fval = atof(yytext); return FNR;}
[0-9]+          {yylval.ival = atoi(yytext); return NR;}

[ \t\r]     ;
\n          {yylineno++;}
.           {return yytext[0];}
