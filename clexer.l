%{
#include <stdio.h>
%}

%%

"int" {
	printf("KEYWORD: %s\n", yytext);
}

"float" {
	printf("KEYWORD: %s\n", yytext);
}

"return" {
	printf("KEYWORD: %s\n", yytext);
}

[a-zA-Z_][a-zA-Z0-9_]* {
	printf("IDENTIFIER: %s\n", yytext);
}

[0-9]+ {
	printf("NUMBER: %s\n", yytext);
}

"=" {
	printf("ASSIGN\n");
}

"+" {
	printf("PLUS\n");
}

"-" {
	printf("MINUS\n");
}

";" {
	printf("SEMICOLON\n");
}

"(" {
	printf("LPAREN\n");
}

")" {
	printf("RPAREN\n");
}

"{" {
	printf("LBRACE\n");
}

"}" {
	printf("RBRACE\n");
}

[ \t]+ {
	/* ignore whitespace */
}

\n {
	/* ignore newline */
}

. {
	printf("UNKNOWN: %s\n", yytext);
}

%%

int yywrap(void)
{
	return 1;
}

int main(void)
{
	yylex();
	return 0;
}
