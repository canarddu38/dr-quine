#include <stdio.h>
#define PATH		"Grace_kid.c"
#define CODE		"#include <stdio.h>%1$c#define PATH%2$c%2$c%3$c%4$s%3$c%1$c#define CODE%2$c%2$c%3$c%5$s%3$c%1$c#define FT(x)%2$c%2$cint%2$cmain(void){fprintf(fopen(x,%3$cw%3$c), CODE, 10, 9, 34, x, CODE);}%1$c/*%1$c%2$chello world%1$c*/%1$cFT(PATH)%1$c"
#define FT(x)		int	main(void){fprintf(fopen(x,"w"), CODE, 10, 9, 34, x, CODE);}
/*
	hello world
*/
FT(PATH)
