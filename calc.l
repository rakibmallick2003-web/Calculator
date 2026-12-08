%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "calc.tab.h"          /* token definitions from bison -d */

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif
#ifndef M_E
#define M_E  2.71828182845904523536
#endif

int lineno = 1;                        /* for error messages */
int is_function(const char *name);     /* defined in calc.y  */
%}

%option noyywrap
%option nounput
%option noinput

DIGIT   [0-9]
ID      [A-Za-z_][A-Za-z_0-9]*
NUM     ({DIGIT}+("."{DIGIT}*)?|"."{DIGIT}+)([eE][+-]?{DIGIT}+)?

%%

{NUM}   { yylval.dval = atof(yytext); return NUMBER; }

{ID}    {
            /* copy the lexeme as the semantic value (bounded copy) */
            strncpy(yylval.sval, yytext, NAMELEN - 1);
            yylval.sval[NAMELEN - 1] = '\0';
            if (strlen(yytext) >= NAMELEN)
                fprintf(stderr,
                        "Lexical error (line %d): identifier too long, truncated to '%s'\n",
                        lineno, yylval.sval);

            /* 1) commands */
            if (!strcmp(yytext, "help"))  return HELP;
            if (!strcmp(yytext, "quit") || !strcmp(yytext, "exit")) return QUIT;
            if (!strcmp(yytext, "vars"))  return VARS;
            if (!strcmp(yytext, "clear")) return CLEAR;
            if (!strcmp(yytext, "deg"))   return DEG;
            if (!strcmp(yytext, "rad"))   return RAD;
            if (!strcmp(yytext, "prec"))  return PREC;

            /* 2) constants */
            if (!strcmp(yytext, "pi"))  { yylval.dval = M_PI;       return CONST; }
            if (!strcmp(yytext, "e"))   { yylval.dval = M_E;        return CONST; }
            if (!strcmp(yytext, "tau")) { yylval.dval = 2.0 * M_PI; return CONST; }

            /* 3) known function?  4) otherwise a user variable */
            if (is_function(yytext)) return FUNC;
            return NAME;
        }

[+\-*/%^!(),=]  { return yytext[0]; }   /* operators & punctuation */

\n      { lineno++; return '\n'; }
[ \t]+  { /* skip whitespace */ }
\r      { /* skip CR (Windows line endings) */ }
"#".*   { /* comment: skip to end of line */ }

.       { fprintf(stderr, "Lexical error (line %d): unexpected character '%s'\n",
                  lineno, yytext); }

%%