#include <stdio.h>
#define PATH		"Grace_kid.c"
#define CODE		"#include <stdio.h>%1$c#define PATH%2$c%2$c%3$c%4$s%3$c%1$c#define CODE%2$c%2$c%3$c%5$s%3$c%1$c#define F()%2$c%2$c%2$cint%2$cmain(void){fprintf(fopen(PATH,%3$cw%3$c), CODE, 10, 9, 34, PATH, CODE);}%1$c// hello world%1$cF()%1$c"
#define F()			int	main(void){fprintf(fopen(PATH,"w"), CODE, 10, 9, 34, PATH, CODE);}
// hello world
F()
