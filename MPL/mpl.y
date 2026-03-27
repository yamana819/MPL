%{
#include <stdio.h>
#include <stdlib.h>

void yyerror(char *s);
int yylex();
%}

%token PRG_BEGIN BLK_START BLK_END
%token TYPE_INT TYPE_FLOAT TYPE_CHAR
%token OP_IF OP_ELIF OP_ELSE
%token ARROW LOOP_KW
%token ID NUM_INT NUM_FLOAT LIT_CHAR
%token SEMICOLON ASSIGN LP RP LBRACKET RBRACKET QUOTE

%left LOGIC_OR
%left LOGIC_AND
%left EQ NEQ LT GT
%left PLUS MINUS
%left MULT DIV
%right POWER QUOTE
%nonassoc ROOT_OP

%%

main_prog:
    PRG_BEGIN BLK_START program_lines BLK_END
    { 
        printf("OK\n"); 
        exit(0); 
    }
    ;

program_lines:
    program_lines line
    | 
    ;

line:
    var_decl
    | statement
    ;

var_decl:
    ID LP type_specifier RP SEMICOLON
    | ID ASSIGN expression LP type_specifier RP SEMICOLON
    ;

type_specifier:
    TYPE_INT | TYPE_FLOAT | TYPE_CHAR ;

statement:
    assignment_stmt
    | if_stmt
    | elif_stmt
    | else_stmt
    | loop_stmt
    ;

assignment_stmt:
    ID ASSIGN expression SEMICOLON
    ;

inner_block:
    BLK_START program_lines BLK_END
    ;

if_stmt:
    LP expression RP OP_IF inner_block
    ;

elif_stmt:
    LP expression RP OP_ELIF inner_block
    ;

else_stmt:
    OP_ELSE inner_block
    ;

loop_stmt:
    LP expression RP ARROW LOOP_KW inner_block
    ;

expression:
    expression PLUS expression
    | expression MINUS expression
    | expression MULT expression
    | expression DIV expression
    | expression POWER expression
    | expression LOGIC_AND expression
    | expression LOGIC_OR expression
    | expression EQ expression
    | expression NEQ expression
    | expression LT expression
    | expression GT expression
    | LP expression RP
    | root_expression
    | ID
    | NUM_INT
    | NUM_FLOAT
    | LIT_CHAR
    ;

root_expression:
    LBRACKET expression RBRACKET %prec ROOT_OP
    | expression QUOTE LBRACKET expression RBRACKET %prec ROOT_OP
    ;

%%

void yyerror(char *s) {
    fprintf(stderr, "syntax error\n");
}

#include "lex.yy.c"

int main() {
    return yyparse();
}