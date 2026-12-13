/* A Bison parser, made by GNU Bison 3.8.2.  */

/* Bison interface for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2021 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <https://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

/* DO NOT RELY ON FEATURES THAT ARE NOT DOCUMENTED in the manual,
   especially those whose name start with YY_ or yy_.  They are
   private implementation details that can be changed or removed.  */

#ifndef YY_YY_TABLANG_TAB_H_INCLUDED
# define YY_YY_TABLANG_TAB_H_INCLUDED
/* Debug traces.  */
#ifndef YYDEBUG
# define YYDEBUG 0
#endif
#if YYDEBUG
extern int yydebug;
#endif
/* "%code requires" blocks.  */
#line 3 "Tablang.y"

//#include "SymTable.h" nu inca pentru sapt 12 punctul 1
//#include "Analyzer.h"

#line 54 "Tablang.tab.h"

/* Token kinds.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
  enum yytokentype
  {
    YYEMPTY = -2,
    YYEOF = 0,                     /* "end of file"  */
    YYerror = 256,                 /* error  */
    YYUNDEF = 257,                 /* "invalid token"  */
    RUN = 258,                     /* RUN  */
    RECORD = 259,                  /* RECORD  */
    TABLE = 260,                   /* TABLE  */
    IF = 261,                      /* IF  */
    ELSE = 262,                    /* ELSE  */
    FOREACH = 263,                 /* FOREACH  */
    IN = 264,                      /* IN  */
    RETURN = 265,                  /* RETURN  */
    INSERT = 266,                  /* INSERT  */
    INTO = 267,                    /* INTO  */
    VALUES = 268,                  /* VALUES  */
    UPDATE = 269,                  /* UPDATE  */
    SET = 270,                     /* SET  */
    WHERE = 271,                   /* WHERE  */
    DELETE = 272,                  /* DELETE  */
    FROM = 273,                    /* FROM  */
    SELECT = 274,                  /* SELECT  */
    PRINT = 275,                   /* PRINT  */
    SHOW = 276,                    /* SHOW  */
    ASSIGN = 277,                  /* ASSIGN  */
    EQ = 278,                      /* EQ  */
    NEQ = 279,                     /* NEQ  */
    LE = 280,                      /* LE  */
    GE = 281,                      /* GE  */
    AND = 282,                     /* AND  */
    OR = 283,                      /* OR  */
    ID = 284,                      /* ID  */
    TYPE = 285,                    /* TYPE  */
    STR = 286,                     /* STR  */
    NR = 287,                      /* NR  */
    BNR = 288,                     /* BNR  */
    FNR = 289,                     /* FNR  */
    UMINUS = 290                   /* UMINUS  */
  };
  typedef enum yytokentype yytoken_kind_t;
#endif

/* Value type.  */
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
union YYSTYPE
{
#line 31 "Tablang.y"

    char* string;
    int ival;
    float fval;
    // ParamList* params; //nu tb la pct 1 lab 12 + eroare + ne tb mai tarziu maybe

#line 113 "Tablang.tab.h"

};
typedef union YYSTYPE YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif


extern YYSTYPE yylval;


int yyparse (void);


#endif /* !YY_YY_TABLANG_TAB_H_INCLUDED  */
