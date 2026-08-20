%{
#include <stdio.h>
%}

%%

[a-zA-Z]+ {
	printf("WORD: [ %s ]\n", yytext);
}

[0-9]+ {
	printf("NUMBER: [ %s ]\n", yytext);
}

[ \t]+ {
	/* ignore spaces and tabs */
}

\n {
	printf("NEWLINE \n");
}

. {
	printf("OTHER: [ %s ] \n", yytext);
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
