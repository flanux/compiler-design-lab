%{
#include <stdio.h>
%}

%%

hello { printf("found hello\n"); }
. { /* igonore other characters */ }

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
