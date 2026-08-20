%{
#include <stdio.h>

int characters = 0;
int words = 0;
int lines = 0;
%}

%%

[a-zA-Z]+ {
	printf("Word MATCH: [%s], length = %d\n", yytext, yyleng);
	words++;
	characters += yyleng; 
}
\n {
	printf("NEWLINE MATCH\n");
	lines++;
	characters++; 
}
. {
	printf("OTHER CHARACTERS: [%s]\n", yytext);
	characters++; 
}

%%

int yywrap(void)
{
	return 1;
}

int main(void)
{
	yylex();

	printf("characters: %d\n", characters);
	printf("words: %d\n", words);
	printf("Lines: %d\n", lines);

	return 0;
}
